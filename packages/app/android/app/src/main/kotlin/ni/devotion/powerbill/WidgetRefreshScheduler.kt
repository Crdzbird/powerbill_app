package ni.devotion.powerbill

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent

/**
 * Wakes the widget when the price it is showing stops being the current one.
 *
 * ## Why an alarm rather than `updatePeriodMillis`
 *
 * The app widget framework's own period has a thirty-minute floor and no
 * alignment, so a widget relying on it shows the previous hour's price for up
 * to half an hour after the hour turns. For a widget whose entire job is to
 * say what power costs *now*, that is the failure case rather than an edge.
 *
 * ## Why inexact
 *
 * `setExactAndAllowWhileIdle` needs `SCHEDULE_EXACT_ALARM` on Android 12 and
 * up, which Play grants only to alarms and timers — a price display is
 * neither, and asking would be refused. `setWindow` with a short window keeps
 * the drift to a minute or two in practice, and Doze may stretch it on an
 * idle device. The manifest keeps `updatePeriodMillis` as the backstop for
 * exactly that case.
 */
object WidgetRefreshScheduler {

    private const val REQUEST_CODE = 0x9EB1
    private const val WINDOW_MILLIS = 60_000L

    /**
     * Schedules the next redraw for [endsAt], the moment the current slot
     * stops applying.
     *
     * A null [endsAt] means nothing is showing — no data, or a day that has
     * rolled over. It retries shortly rather than never, because the widget
     * cannot fetch and has to wait for the app to publish a new day, and a
     * widget that gave up would stay blank until something else happened to
     * open the app.
     */
    fun scheduleNext(context: Context, endsAt: Long?) {
        val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val now = System.currentTimeMillis()
        val target = when {
            endsAt == null -> now + RETRY_WHEN_EMPTY
            endsAt <= now -> now + RETRY_WHEN_EMPTY
            else -> endsAt
        }
        alarms.setWindow(
            AlarmManager.RTC,
            target,
            WINDOW_MILLIS,
            pendingIntent(context),
        )
    }

    /** Stops the scheduled redraw. */
    fun cancel(context: Context) {
        val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarms.cancel(pendingIntent(context))
    }

    private fun pendingIntent(context: Context): PendingIntent {
        val intent = Intent(context, PowerbillWidgetProvider::class.java).apply {
            action = AppWidgetManager.ACTION_APPWIDGET_UPDATE
            val ids = AppWidgetManager.getInstance(context).getAppWidgetIds(
                android.content.ComponentName(context, PowerbillWidgetProvider::class.java),
            )
            putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, ids)
        }
        return PendingIntent.getBroadcast(
            context,
            REQUEST_CODE,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    private const val RETRY_WHEN_EMPTY = 15 * 60_000L
}
