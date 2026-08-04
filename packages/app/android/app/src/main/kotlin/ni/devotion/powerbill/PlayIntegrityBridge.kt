package ni.devotion.powerbill

import com.google.android.play.core.integrity.IntegrityManagerFactory
import com.google.android.play.core.integrity.IntegrityTokenRequest
import io.flutter.plugin.common.MethodChannel
import android.content.Context
import android.util.Base64
import java.security.MessageDigest

/**
 * Play Integrity, behind the same method channel shape as iOS.
 *
 * Simpler than App Attest: one call, one token, no key to register or keep.
 * The nonce binds the token to this attestation attempt, and the server checks
 * it — which is why it is derived from the challenge bytes and not from the
 * challenge id, a value that proves nothing about who is asking.
 */
object PlayIntegrityBridge {
    private const val CHANNEL = "ni.devotion.powerbill/attest"

    fun handle(context: Context, method: String, challenge: ByteArray?, result: MethodChannel.Result) {
        when (method) {
            // Nothing to probe: the request itself reports whether the device
            // and the Play install can answer. Saying yes here and failing
            // later is the same outcome as saying no, minus a round trip.
            "isSupported" -> result.success(true)
            "proof" -> {
                if (challenge == null) {
                    result.error("bad_args", "challenge missing", null)
                    return
                }
                proof(context, challenge, result)
            }
            else -> result.notImplemented()
        }
    }

    private fun proof(context: Context, challenge: ByteArray, result: MethodChannel.Result) {
        val cloudProjectNumber = BuildConfig.PLAY_INTEGRITY_PROJECT_NUMBER
        if (cloudProjectNumber == 0L) {
            // Not configured for this build. The app works unattested, so this
            // is an ordinary "cannot prove", not a failure to report.
            result.success(null)
            return
        }

        // URL-safe, unpadded, as Play Integrity requires of a nonce.
        val nonce = Base64.encodeToString(
            MessageDigest.getInstance("SHA-256").digest(challenge),
            Base64.URL_SAFE or Base64.NO_WRAP or Base64.NO_PADDING,
        )

        IntegrityManagerFactory.create(context)
            .requestIntegrityToken(
                IntegrityTokenRequest.builder()
                    .setNonce(nonce)
                    .setCloudProjectNumber(cloudProjectNumber)
                    .build(),
            )
            .addOnSuccessListener { response ->
                result.success(
                    mapOf(
                        "platform" to "android",
                        "integrity_token" to response.token(),
                    ),
                )
            }
            // An emulator, a sideloaded build, no Play Services, no network.
            // All ordinary reasons a device cannot prove itself.
            .addOnFailureListener { result.success(null) }
    }

    fun channelName(): String = CHANNEL
}
