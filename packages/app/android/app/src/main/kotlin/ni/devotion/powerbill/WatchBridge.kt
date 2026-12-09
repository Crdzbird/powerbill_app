package ni.devotion.powerbill

import android.content.Context
import com.google.android.gms.wearable.PutDataMapRequest
import com.google.android.gms.wearable.Wearable
import io.flutter.plugin.common.MethodChannel

/**
 * Sends the day to a paired Wear OS watch.
 *
 * The Android half of the channel the Apple Watch already answers on iOS. The
 * payload is the home screen widget's, already translated, put on the
 * Wearable Data Layer as one data item. Latest wins, and the Data Layer
 * delivers it when the watch comes back in range.
 *
 * The watch app reads the same path and key in its `DayPath`.
 *
 * Marked urgent only when the day changes, see [WatchUrgency]. The day last
 * accepted is kept in the app's own preferences, so the rule holds across
 * process restarts and background isolates.
 */
object WatchBridge {
    private const val PATH = "/powerbill/day"
    private const val PAYLOAD = "payload"
    private const val PREFERENCES = "powerbill_watch_bridge"
    private const val LAST_DAY = "last_sent_day"

    /** The channel the Dart `WatchLink` speaks on. */
    fun channelName(): String = "ni.devotion.powerbill/watch"

    /**
     * Answers `publish` with whether the Data Layer took the payload.
     *
     * False rather than an error when it did not: no Play services, no watch
     * ever paired. The price screen must not care whether somebody owns one.
     */
    fun handle(context: Context, method: String, payload: String?, result: MethodChannel.Result) {
        if (method != "publish") return result.notImplemented()
        if (payload.isNullOrEmpty()) return result.success(false)
        val preferences = context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)
        val day = WatchUrgency.dayOf(payload)
        val urgent = WatchUrgency.isUrgent(day, preferences.getString(LAST_DAY, null))
        val request = PutDataMapRequest.create(PATH)
            .apply { dataMap.putString(PAYLOAD, payload) }
            .asPutDataRequest()
            .apply { if (urgent) setUrgent() }
        Wearable.getDataClient(context).putDataItem(request)
            .addOnSuccessListener {
                preferences.edit().putString(LAST_DAY, day).apply()
                result.success(true)
            }
            .addOnFailureListener { result.success(false) }
    }
}
