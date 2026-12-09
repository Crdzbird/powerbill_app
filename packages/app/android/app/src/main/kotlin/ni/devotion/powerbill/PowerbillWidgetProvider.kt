package ni.devotion.powerbill

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONArray
import org.json.JSONObject

/**
 * The home-screen widget: what power costs this hour, and how that compares
 * to the rest of the day.
 *
 * Reads the whole tariff day the app published and picks the interval covering
 * now, so the price turns over on the hour without the app running. Nothing
 * here fetches, parses a price, or translates: the payload arrives with the
 * band already decided, the bar heights already worked out and the words
 * already in the user's language.
 */
class PowerbillWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val stored = Day.parse(widgetData.getString(PAYLOAD_KEY, null))
        val now = System.currentTimeMillis()
        val day = stored?.showingAt(now)
        val index = day?.indexAt(now) ?: -1

        appWidgetIds.forEach { id ->
            val views = RemoteViews(context.packageName, R.layout.powerbill_widget)
            if (day == null || index < 0) {
                renderEmpty(context, views, stored)
            } else {
                render(context, views, day, index)
            }
            views.setOnClickPendingIntent(R.id.widget_root, launchApp(context))
            appWidgetManager.updateAppWidget(id, views)
        }

        val current = if (index >= 0) day?.slots?.get(index) else null
        if (current != null) {
            WidgetRefreshScheduler.scheduleNext(context, current.endsAt)
        } else {
            // Nothing covers now: the day rolled over, or none was ever
            // published. Ask Dart for a new one, and keep the retry alarm in
            // case it cannot be had yet.
            WidgetRefreshScheduler.requestFetch(context)
            WidgetRefreshScheduler.scheduleNext(context, null)
        }
    }

    override fun onDisabled(context: Context) {
        super.onDisabled(context)
        WidgetRefreshScheduler.cancel(context)
    }

    private fun render(context: Context, views: RemoteViews, day: Day, index: Int) {
        val slot = day.slots[index]
        val colour = context.getColor(colourFor(slot.band))

        views.setViewVisibility(R.id.widget_empty, View.GONE)
        views.setViewVisibility(R.id.widget_content, View.VISIBLE)
        views.setTextViewText(R.id.widget_label, slot.label)
        views.setTextViewText(R.id.widget_amount, slot.amount)
        views.setTextViewText(R.id.widget_unit, day.unit)
        views.setTextViewText(R.id.widget_glyph, glyphFor(slot.band))
        views.setTextViewText(R.id.widget_band, day.labels[slot.band] ?: "")
        views.setTextColor(R.id.widget_glyph, colour)
        views.setTextColor(R.id.widget_band, colour)
        views.setTextColor(R.id.widget_amount, colour)

        views.setImageViewBitmap(
            R.id.widget_chart,
            DayChartRenderer.render(
                day.slots.map {
                    DayChartRenderer.Bar(it.height, context.getColor(colourFor(it.band)))
                },
                index,
            ),
        )
    }

    private fun renderEmpty(context: Context, views: RemoteViews, day: Day?) {
        views.setViewVisibility(R.id.widget_content, View.GONE)
        views.setViewVisibility(R.id.widget_empty, View.VISIBLE)
        views.setTextViewText(
            R.id.widget_empty,
            day?.empty?.takeIf { it.isNotEmpty() }
                ?: context.getString(R.string.widget_no_data),
        )
    }

    private fun launchApp(context: Context): PendingIntent {
        val intent = context.packageManager.getLaunchIntentForPackage(context.packageName)
        return PendingIntent.getActivity(
            context,
            0,
            intent ?: Intent(),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    /** One interval, as stored. */
    data class Slot(
        val label: String,
        val amount: String,
        val band: String,
        val height: Int,
        val startsAt: Long,
        val endsAt: Long,
    )

    /** A published tariff day, with the day after it when that is known. */
    data class Day(
        val unit: String,
        val empty: String,
        val labels: Map<String, String>,
        val slots: List<Slot>,
        val tomorrow: List<Slot> = emptyList(),
    ) {
        /** Which interval covers [now], or -1 when the day does not reach it. */
        fun indexAt(now: Long): Int =
            slots.indexOfFirst { now >= it.startsAt && now < it.endsAt }

        /**
         * The day to draw at [now]: this one while it covers [now], otherwise
         * the stored tomorrow once that covers [now], or null when neither
         * does.
         *
         * Past midnight with nothing republished, the day stored as tomorrow
         * is the one that applies, already banded against itself and with its
         * words in the same payload. Drawing it needs no network and no Dart
         * engine, which is what the iOS widget already does.
         */
        fun showingAt(now: Long): Day? = when {
            indexAt(now) >= 0 -> this
            tomorrow.any { now >= it.startsAt && now < it.endsAt } ->
                copy(slots = tomorrow, tomorrow = emptyList())
            else -> null
        }

        companion object {
            /**
             * Reads what the app stored, or null when it is absent or was
             * written by a version this one cannot read. A widget that threw
             * here would be permanently blank with no way for the user to fix
             * it, so nothing about this is allowed to be fatal.
             */
            fun parse(payload: String?): Day? = try {
                payload?.let {
                    val root = JSONObject(it)
                    val labels = root.optJSONObject("labels")
                    val separator = root.optString("dec", ".")
                    Day(
                        unit = root.optString("unit", ""),
                        empty = root.optString("empty", ""),
                        labels = labels?.keys()?.asSequence()
                            ?.associateWith { key -> labels.optString(key, "") }
                            ?: emptyMap(),
                        slots = slotsOf(root.getJSONArray("slots"), separator),
                        tomorrow = root.optJSONArray("tomorrow")
                            ?.let { raw -> slotsOf(raw, separator) }
                            ?: emptyList(),
                    )
                }
            } catch (error: Exception) {
                null
            }

            private fun slotsOf(raw: JSONArray, separator: String): List<Slot> =
                (0 until raw.length()).map { i ->
                    val slot = raw.getJSONObject(i)
                    Slot(
                        label = slot.optString("l", ""),
                        amount = slot.optString("a", "-").replace(".", separator),
                        band = slot.optString("b", "average"),
                        height = slot.optInt("h", 50),
                        startsAt = slot.getLong("s"),
                        endsAt = slot.getLong("e"),
                    )
                }
        }
    }

    companion object {
        /** Must match `HomeWidgetPublisher.payloadKey`. */
        const val PAYLOAD_KEY = "powerbill_tariff_day"

        /**
         * The band's glyph, which carries the meaning on its own so the widget
         * still reads in greyscale and for every kind of colour vision.
         */
        fun glyphFor(band: String): String = when (band) {
            "cheap" -> "▼"
            "above" -> "▲"
            "top" -> "▲▲"
            else -> "●"
        }

        fun colourFor(band: String): Int = when (band) {
            "cheap" -> R.color.widget_band_cheap
            "above" -> R.color.widget_band_above
            "top" -> R.color.widget_band_top
            else -> R.color.widget_band_average
        }
    }
}
