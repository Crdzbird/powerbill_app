package ni.devotion.powerbill.devicekey

import android.os.Handler
import android.os.Looper
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

/**
 * Answers `ni.devotion.powerbill/device_key` in every Flutter engine the app
 * starts, the background widget refresh included.
 *
 * Keystore work can take hundreds of milliseconds on StrongBox, so every call
 * runs on one shared worker thread and answers on the main thread. One thread
 * for the whole process also keeps a create and a commit from interleaving.
 */
class DeviceKeyPlugin : FlutterPlugin, MethodChannel.MethodCallHandler {
    private var channel: MethodChannel? = null
    private var store: DeviceKeyStore? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        store = DeviceKeyStore(binding.applicationContext)
        channel = MethodChannel(binding.binaryMessenger, CHANNEL).also {
            it.setMethodCallHandler(this)
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel?.setMethodCallHandler(null)
        channel = null
        store = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        val store = store
        if (store == null || call.method !in METHODS) {
            result.notImplemented()
            return
        }
        worker.execute {
            val answer = runCatching { answer(store, call) }.getOrNull()
            main.post { result.success(answer) }
        }
    }

    private fun answer(store: DeviceKeyStore, call: MethodCall): Any? =
        when (call.method) {
            "current" -> store.current()
            "create" -> call.argument<ByteArray>("challenge")?.let(store::create)
            "commit" -> call.argument<Number>("expires_at")?.let { store.commit(it.toLong()) } ?: false
            else -> call.argument<ByteArray>("message")?.let(store::sign)
        }

    private companion object {
        const val CHANNEL = "ni.devotion.powerbill/device_key"
        val METHODS = setOf("current", "create", "commit", "sign")
        val worker = Executors.newSingleThreadExecutor()
        val main = Handler(Looper.getMainLooper())
    }
}
