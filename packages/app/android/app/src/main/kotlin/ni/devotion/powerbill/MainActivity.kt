package ni.devotion.powerbill

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        WidgetRefreshScheduler.resetBackoff(applicationContext)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            PlayIntegrityBridge.channelName(),
        ).setMethodCallHandler { call, result ->
            PlayIntegrityBridge.handle(
                applicationContext,
                call.method,
                call.argument<ByteArray>("challenge"),
                result,
            )
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            AppUpdateBridge.channelName(),
        ).setMethodCallHandler { call, result ->
            AppUpdateBridge.handle(this, call.method, result)
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            WatchBridge.channelName(),
        ).setMethodCallHandler { call, result ->
            WatchBridge.handle(applicationContext, call.method, call.argument<String>("payload"), result)
        }
    }
}
