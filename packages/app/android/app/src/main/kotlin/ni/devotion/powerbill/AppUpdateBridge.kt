package ni.devotion.powerbill

import android.app.Activity
import com.google.android.play.core.appupdate.AppUpdateManagerFactory
import com.google.android.play.core.appupdate.AppUpdateOptions
import com.google.android.play.core.install.model.AppUpdateType
import com.google.android.play.core.install.model.UpdateAvailability
import io.flutter.plugin.common.MethodChannel

/**
 * Play's update check, behind the same method channel shape as the App Store.
 *
 * A bridge rather than a plugin, which is how this app already reaches Play
 * Integrity: one line of Gradle against a dependency that would otherwise own
 * the version of Play Core the whole app builds against.
 *
 * Play identifies a release by version code and will not say what it is
 * called, so the Dart side gets an integer and the sheet leaves the version
 * line out on Android rather than inventing a name for it.
 *
 * The immediate flow, not the flexible one. The app has already asked on its
 * own sheet, so the answer is yes and Play should get on with it; a flexible
 * download would hand back a second consent and a progress bar nobody is
 * watching, and needs the app to stay alive to finish.
 */
object AppUpdateBridge {
    private const val CHANNEL = "ni.devotion.powerbill/app_update"

    fun handle(activity: Activity, method: String, result: MethodChannel.Result) {
        when (method) {
            "availableVersionCode" -> availableVersionCode(activity, result)
            "start" -> start(activity, result)
            else -> result.notImplemented()
        }
    }

    /**
     * The version code Play is offering, or null when there is nothing to offer.
     *
     * An emulator, a sideloaded build, a device without Play Services, a debug
     * build Play has never heard of: every one of them fails here, and every
     * one of them means the same thing to the caller.
     */
    private fun availableVersionCode(activity: Activity, result: MethodChannel.Result) {
        AppUpdateManagerFactory.create(activity).appUpdateInfo
            .addOnSuccessListener { info ->
                val offered = info.updateAvailability() == UpdateAvailability.UPDATE_AVAILABLE &&
                    info.isUpdateTypeAllowed(AppUpdateType.IMMEDIATE)
                result.success(if (offered) info.availableVersionCode() else null)
            }
            .addOnFailureListener { result.success(null) }
    }

    /**
     * Hands over to Play's own full-screen update.
     *
     * Asked for fresh rather than held from the check: the info is a one-shot
     * token, a sheet can sit open for as long as somebody reads it, and a
     * stale one fails the flow.
     */
    private fun start(activity: Activity, result: MethodChannel.Result) {
        val manager = AppUpdateManagerFactory.create(activity)
        manager.appUpdateInfo
            .addOnSuccessListener { info ->
                if (info.updateAvailability() == UpdateAvailability.UPDATE_AVAILABLE) {
                    manager.startUpdateFlow(
                        info,
                        activity,
                        AppUpdateOptions.newBuilder(AppUpdateType.IMMEDIATE).build(),
                    )
                }
                result.success(null)
            }
            .addOnFailureListener { result.success(null) }
    }

    fun channelName(): String = CHANNEL
}
