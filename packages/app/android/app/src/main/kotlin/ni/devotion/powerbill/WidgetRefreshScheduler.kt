package ni.devotion.powerbill

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.net.Uri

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
 * idle device, which is when nobody is looking at the widget anyway.
 *
 * ## Why no `updatePeriodMillis`
 *
 * The framework's period is a wake-up alarm, so as a backstop it woke the
 * device every thirty minutes to redraw what this alarm had already drawn.
 * The cases it covered are covered without it: the framework sends the
 * provider an update after a reboot and after the app is updated, which is
 * when an alarm is lost, and every update reschedules this one.
 */
object WidgetRefreshScheduler {

    private const val REQUEST_CODE = 0x9EB1
    private const val WINDOW_MILLIS = 60_000L

    /**
     * Schedules the next redraw for [endsAt], the moment the current slot
     * stops applying, and forgets any attempts made while the widget was
     * empty: a day is showing, so the next empty spell starts afresh.
     */
    fun scheduleNext(context: Context, endsAt: Long) {
        resetBackoff(context)
        wakeAt(context, maxOf(endsAt, System.currentTimeMillis()))
    }

    /**
     * Nothing covers now: no data, or the day and its tomorrow have both run
     * out. Asks Dart for a day when [RefreshBackoff] allows an attempt, and
     * wakes again for the next attempt or the next Madrid day. The widget
     * cannot fetch for itself and must not give up for good, but it must not
     * start an engine every few minutes while there is nothing to be had.
     */
    fun retry(context: Context) {
        val preferences = preferences(context)
        val stored = preferences.getString(BACKOFF_DAY, null)?.let { day ->
            RefreshBackoff.State(
                day,
                preferences.getInt(BACKOFF_ATTEMPTS, 0),
                preferences.getLong(BACKOFF_NEXT_AT, 0L),
            )
        }
        val plan = RefreshBackoff.plan(stored, System.currentTimeMillis())
        preferences.edit()
            .putString(BACKOFF_DAY, plan.state.day)
            .putInt(BACKOFF_ATTEMPTS, plan.state.attempts)
            .putLong(BACKOFF_NEXT_AT, plan.state.nextAt)
            .apply()
        if (plan.fetch) requestFetch(context)
        wakeAt(context, plan.wakeAt)
    }

    /** Clears the attempt count, so an empty widget may ask again at once. */
    fun resetBackoff(context: Context) {
        preferences(context).edit().clear().apply()
    }

    private fun wakeAt(context: Context, target: Long) {
        val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarms.setWindow(
            AlarmManager.RTC,
            target,
            WINDOW_MILLIS,
            pendingIntent(context),
        )
    }

    private fun preferences(context: Context) =
        context.getSharedPreferences(BACKOFF_PREFERENCES, Context.MODE_PRIVATE)

    /**
     * Asks Dart to fetch the day, in a background isolate, with no app
     * running.
     *
     * The widget cannot fetch for itself: it renders in the launcher's
     * process from RemoteViews, with no engine and no network policy of its
     * own. This broadcast reaches the home_widget plugin's receiver, which
     * enqueues a WorkManager job that starts an isolate and calls the Dart
     * entrypoint — so the existing API client, database and publisher are
     * reused rather than reimplemented in Kotlin.
     *
     * Only sent when the published day and its tomorrow have actually run
     * out, and then as often as [retry] allows. Waking an isolate on every
     * redraw would be a battery complaint, and the widget already has
     * everything it needs for the other twenty-three hours.
     */
    private fun requestFetch(context: Context) {
        // The package is read at runtime, not hardcoded: the development and
        // staging flavours carry `.dev` and `.stg` suffixes, and a fixed
        // component name would quietly resolve to nothing on both.
        val intent = Intent().apply {
            component = ComponentName(context.packageName, BACKGROUND_RECEIVER)
            data = Uri.parse("powerbill://$REFRESH_HOST")
        }
        try {
            context.sendBroadcast(intent)
        } catch (error: Exception) {
            // The widget keeps its empty state and the retry alarm stands.
        }
    }

    /** Stops the scheduled redraw and forgets the attempt count. */
    fun cancel(context: Context) {
        val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarms.cancel(pendingIntent(context))
        resetBackoff(context)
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

    private const val BACKOFF_PREFERENCES = "powerbill_widget_refresh"
    private const val BACKOFF_DAY = "day"
    private const val BACKOFF_ATTEMPTS = "attempts"
    private const val BACKOFF_NEXT_AT = "next_at"

    /** Must match `widgetRefreshHost` on the Dart side. */
    private const val REFRESH_HOST = "refresh-tariff-day"

    private const val BACKGROUND_RECEIVER =
        "es.antonborri.home_widget.HomeWidgetBackgroundReceiver"
}
