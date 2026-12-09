package ni.devotion.powerbill

import java.time.Instant
import java.time.ZoneId

/**
 * How often an empty widget asks Dart for a day, and when it stops asking.
 *
 * Every attempt starts a Flutter engine in a background isolate, so a widget
 * that retried every fifteen minutes while offline, or while the server had
 * nothing yet, kept waking one all day. Attempts back off to 15, 30, 60 and
 * then 120 minutes, and stop after [MAX_ATTEMPTS] until the next Madrid day
 * begins. A day that does turn up, from an attempt or from the app being
 * opened, reaches the widget as a redraw and clears the count.
 */
object RefreshBackoff {

    /** The zone the tariff day turns over in. */
    val ZONE: ZoneId = ZoneId.of("Europe/Madrid")

    /** Attempts allowed in one day before waiting for the next. */
    const val MAX_ATTEMPTS = 6

    private val DELAYS = longArrayOf(15, 30, 60, 120).map { it * 60_000L }

    /** The attempts made on [day], and the earliest moment for the next. */
    data class State(val day: String, val attempts: Int, val nextAt: Long)

    /** Whether to fetch now, when to wake next, and the state to keep. */
    data class Plan(val fetch: Boolean, val wakeAt: Long, val state: State)

    /** The wait after attempt number [attempt], counted from one. */
    fun delayAfter(attempt: Int): Long = DELAYS[(attempt - 1).coerceIn(0, DELAYS.size - 1)]

    /**
     * What to do at [now] when nothing covers it, given [state] from the last
     * time. A state from an earlier day is dropped. Woken before the next
     * attempt is due, by the framework or a widget being added, it waits.
     */
    fun plan(state: State?, now: Long): Plan {
        val today = dayOf(now)
        val boundary = nextDayStart(now)
        val current = state?.takeIf { it.day == today } ?: State(today, 0, 0L)
        if (current.attempts >= MAX_ATTEMPTS) return Plan(false, boundary, current)
        if (now < current.nextAt) return Plan(false, minOf(current.nextAt, boundary), current)
        val attempts = current.attempts + 1
        val nextAt = if (attempts >= MAX_ATTEMPTS) boundary else now + delayAfter(attempts)
        return Plan(true, minOf(nextAt, boundary), State(today, attempts, nextAt))
    }

    /** The Madrid calendar day [now] falls on. */
    fun dayOf(now: Long): String =
        Instant.ofEpochMilli(now).atZone(ZONE).toLocalDate().toString()

    /** The instant the Madrid day after the one [now] falls on begins. */
    fun nextDayStart(now: Long): Long =
        Instant.ofEpochMilli(now).atZone(ZONE).toLocalDate().plusDays(1)
            .atStartOfDay(ZONE).toInstant().toEpochMilli()
}
