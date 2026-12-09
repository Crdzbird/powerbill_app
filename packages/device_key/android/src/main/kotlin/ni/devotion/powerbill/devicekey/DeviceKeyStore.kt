package ni.devotion.powerbill.devicekey

import android.content.Context
import android.os.Build
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import java.security.KeyPairGenerator
import java.security.KeyStore
import java.security.PrivateKey
import java.security.Signature
import java.security.spec.ECGenParameterSpec

/**
 * The install's P-256 signing key in the Android Keystore.
 *
 * Two aliases take turns: a registration makes a new key under the alias not
 * in use, and only a commit, after the server has accepted it, makes it the
 * current one and deletes the old. A registration that fails leaves the
 * current key signing as before.
 */
class DeviceKeyStore(context: Context) {
    private val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
    private val keyStore = KeyStore.getInstance(PROVIDER).apply { load(null) }

    /** The current key's DER SPKI and expiry, or null before a commit. */
    fun current(): Map<String, Any>? {
        val alias = prefs.getString(CURRENT, null) ?: return null
        val certificate = keyStore.getCertificate(alias) ?: return null
        return mapOf(
            "public_key" to certificate.publicKey.encoded,
            "expires_at" to prefs.getLong(EXPIRES, 0L),
        )
    }

    /** A new key attested against [challenge], with its certificate chain. */
    fun create(challenge: ByteArray): Map<String, Any>? {
        val alias = if (prefs.getString(CURRENT, null) == ALIAS_A) ALIAS_B else ALIAS_A
        keyStore.deleteEntry(alias)
        generate(alias, challenge)
        val chain = keyStore.getCertificateChain(alias) ?: return null
        prefs.edit().putString(PENDING, alias).apply()
        return mapOf(
            "public_key" to chain[0].publicKey.encoded,
            "attestation_chain" to chain.map { it.encoded },
        )
    }

    /** Makes the pending key current until [expiresAt] (epoch milliseconds). */
    fun commit(expiresAt: Long): Boolean {
        val pending = prefs.getString(PENDING, null) ?: return false
        val previous = prefs.getString(CURRENT, null)
        prefs.edit().putString(CURRENT, pending).putLong(EXPIRES, expiresAt).remove(PENDING).commit()
        if (previous != null && previous != pending) keyStore.deleteEntry(previous)
        return true
    }

    /** The DER ECDSA signature of [message] by the current key. */
    fun sign(message: ByteArray): ByteArray? {
        val alias = prefs.getString(CURRENT, null) ?: return null
        val key = keyStore.getKey(alias, null) as? PrivateKey ?: return null
        return Signature.getInstance("SHA256withECDSA").run {
            initSign(key)
            update(message)
            sign()
        }
    }

    private fun generate(alias: String, challenge: ByteArray) {
        val strongBox = Build.VERSION.SDK_INT >= Build.VERSION_CODES.P
        runCatching { generate(alias, challenge, strongBox) }
            .recoverCatching { if (strongBox) generate(alias, challenge, false) else throw it }
            .getOrThrow()
    }

    private fun generate(alias: String, challenge: ByteArray, strongBox: Boolean) {
        val spec = KeyGenParameterSpec.Builder(alias, KeyProperties.PURPOSE_SIGN)
            .setAlgorithmParameterSpec(ECGenParameterSpec("secp256r1"))
            .setDigests(KeyProperties.DIGEST_SHA256)
            .setAttestationChallenge(challenge)
        if (strongBox && Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) spec.setIsStrongBoxBacked(true)
        KeyPairGenerator.getInstance(KeyProperties.KEY_ALGORITHM_EC, PROVIDER).run {
            initialize(spec.build())
            generateKeyPair()
        }
    }

    private companion object {
        const val PROVIDER = "AndroidKeyStore"
        const val PREFS = "powerbill_device_key"
        const val CURRENT = "current"
        const val PENDING = "pending"
        const val EXPIRES = "expires_at"
        const val ALIAS_A = "powerbill_device_key_a"
        const val ALIAS_B = "powerbill_device_key_b"
    }
}
