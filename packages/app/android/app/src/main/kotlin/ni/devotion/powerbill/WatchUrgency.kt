package ni.devotion.powerbill

import org.json.JSONObject

/**
 * Decides whether a day sent to the watch has to arrive now.
 *
 * An urgent Data Layer item is delivered at once and wakes both radios; a
 * normal one is batched and can wait up to about half an hour. Only a new day
 * is worth the wake-up: the watch would otherwise be showing yesterday. A
 * republish of the same day, with tomorrow added or new words, can wait for
 * the next batch, because what the watch shows meanwhile is still right.
 */
object WatchUrgency {

    /** The `day` field of the widget payload, or null when it has none. */
    fun dayOf(payload: String): String? = try {
        JSONObject(payload).optString("day", "").ifEmpty { null }
    } catch (error: Exception) {
        null
    }

    /**
     * True when [day] differs from [lastSent], the day of the last payload
     * the Data Layer accepted. A payload whose day cannot be read is sent
     * urgently, since there is no telling that the watch already has it.
     */
    fun isUrgent(day: String?, lastSent: String?): Boolean =
        day == null || day != lastSent
}
