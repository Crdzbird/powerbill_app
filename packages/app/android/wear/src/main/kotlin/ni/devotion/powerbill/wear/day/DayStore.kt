package ni.devotion.powerbill.wear.day

import android.content.Context
import androidx.core.content.edit
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

/**
 * The watch's own copy of the latest day.
 *
 * Kept on the watch because the tile and the complication render in their
 * own time, often with the phone out of reach. The raw payload is stored
 * rather than the parsed day, so a parser fix applies to what is already
 * here without waiting for the phone to send it again.
 */
class DayStore private constructor(context: Context) {
    private val preferences = context.getSharedPreferences(FILE, Context.MODE_PRIVATE)
    private val latest = MutableStateFlow(WatchDayParser.parse(preferences.getString(KEY, null)))

    /** The latest day, updated whenever the phone sends a new one. */
    val day: StateFlow<WatchDay?> = latest.asStateFlow()

    /** Keeps [payload] if it parses, and says whether it did. */
    fun save(payload: String): Boolean {
        val parsed = WatchDayParser.parse(payload) ?: return false
        preferences.edit { putString(KEY, payload) }
        latest.value = parsed
        return true
    }

    companion object {
        private const val FILE = "powerbill_watch"
        private const val KEY = "powerbill_watch_day"

        @Volatile
        private var instance: DayStore? = null

        /** The one store for this process, shared by the app, tile and complication. */
        fun get(context: Context): DayStore = instance ?: synchronized(this) {
            instance ?: DayStore(context.applicationContext).also { instance = it }
        }
    }
}
