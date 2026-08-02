package ni.devotion.powerbill

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONObject

/**
 * The home-screen widget: the price for the hour you are in, and how it
 * compares to the rest of the day.
 *
 * Reads the whole tariff day that Dart published and picks the slot covering
 * now, so the price changes on the hour without the app running. Everything it
 * needs is already stored; nothing here fetches.
 */
class PowerbillWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val payload = widgetData.getString(PAYLOAD_KEY, null)
        val now = System.currentTimeMillis()
        val slot = payload?.let { currentSlot(it, now) }

        appWidgetIds.forEach { id ->
            val views = RemoteViews(context.packageName, R.layout.powerbill_widget)
            if (slot == null) {
                views.setTextViewText(R.id.widget_label, context.getString(R.string.widget_no_data))
                views.setTextViewText(R.id.widget_amount, "—")
                views.setTextViewText(R.id.widget_glyph, "")
                views.setTextViewText(R.id.widget_unit, "")
            } else {
                views.setTextViewText(R.id.widget_label, slot.label)
                views.setTextViewText(R.id.widget_amount, slot.amount)
                views.setTextViewText(R.id.widget_unit, slot.unit)
                views.setTextViewText(R.id.widget_glyph, glyphFor(slot.band))
                views.setTextColor(R.id.widget_glyph, context.getColor(colourFor(slot.band)))
                views.setTextColor(R.id.widget_amount, context.getColor(colourFor(slot.band)))
            }
            views.setOnClickPendingIntent(R.id.widget_root, launchApp(context))
            appWidgetManager.updateAppWidget(id, views)
        }

        // The next redraw is scheduled for the moment this slot ends, so the
        // price turns over with the hour rather than whenever Android next
        // feels like running the 30-minute minimum period.
        WidgetRefreshScheduler.scheduleNext(context, slot?.endsAt)
    }

    override fun onDisabled(context: Context) {
        super.onDisabled(context)
        // The last instance is gone: stop waking the device for it.
        WidgetRefreshScheduler.cancel(context)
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
        val unit: String,
        val band: String,
        val endsAt: Long,
    )

    companion object {
        /** Must match `HomeWidgetPublisher.payloadKey`. */
        const val PAYLOAD_KEY = "powerbill_tariff_day"

        /**
         * The slot covering [now], or null when the stored day does not reach
         * it — a rolled-over day, or a day that was never published.
         *
         * A payload written by an older version must read as "nothing to
         * show" rather than crash: a widget that throws here is a permanently
         * blank widget the user cannot fix.
         */
        fun currentSlot(payload: String, now: Long): Slot? = try {
            val root = JSONObject(payload)
            val unit = root.optString("unit", "")
            val slots = root.getJSONArray("slots")
            var found: Slot? = null
            for (i in 0 until slots.length()) {
                val slot = slots.getJSONObject(i)
                val startsAt = slot.getLong("s")
                val endsAt = slot.getLong("e")
                if (now in startsAt until endsAt) {
                    found = Slot(
                        label = slot.optString("l", ""),
                        amount = slot.optString("a", "—"),
                        unit = unit,
                        band = slot.optString("b", "average"),
                        endsAt = endsAt,
                    )
                    break
                }
            }
            found
        } catch (error: Exception) {
            null
        }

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
