package ni.devotion.powerbill.wear.day

import org.json.JSONException
import org.json.JSONObject

/**
 * Reads the widget payload the phone sends.
 *
 * Short keys inside each slot (`s`, `e`, `l`, `a`, `b`) are the widget's own
 * wire format, shared with the iOS widget and the Apple Watch.
 */
object WatchDayParser {
    /** The day in [payload], or null when it is empty or not the expected shape. */
    fun parse(payload: String?): WatchDay? {
        if (payload.isNullOrBlank()) return null
        return try {
            read(JSONObject(payload))
        } catch (_: JSONException) {
            null
        }
    }

    private fun read(json: JSONObject): WatchDay {
        val slots = json.optJSONArray("slots")
        val labels = json.optJSONObject("labels")
        val separator = json.optString("dec", ".")
        return WatchDay(
            day = json.optString("day"),
            unit = json.optString("unit"),
            slots = List(slots?.length() ?: 0) { index -> slot(slots!!.getJSONObject(index), separator) },
            bandLabels = labels?.keys()?.asSequence()
                ?.associateWith { labels.optString(it) }
                .orEmpty(),
            emptyLabel = json.optString("empty"),
            cheapestLabel = json.optString("cheapest"),
        )
    }

    private fun slot(json: JSONObject, separator: String) = WatchDay.Slot(
        startsAt = json.getLong("s"),
        endsAt = json.getLong("e"),
        label = json.optString("l"),
        amount = json.optString("a"),
        shown = json.optString("a").replace(".", separator),
        band = json.optString("b", "average"),
    )
}
