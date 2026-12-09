package ni.devotion.powerbill

import java.time.Instant
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class RefreshBackoffTest {
    private val minute = 60_000L
    private val morning = Instant.parse("2026-12-09T07:00:00Z").toEpochMilli()
    private val midnight = Instant.parse("2026-12-09T23:00:00Z").toEpochMilli()

    @Test
    fun `backs off from fifteen minutes to two hours`() {
        var now = morning
        var state: RefreshBackoff.State? = null
        val waits = mutableListOf<Long>()
        repeat(5) {
            val plan = RefreshBackoff.plan(state, now)
            assertTrue(plan.fetch)
            waits += (plan.wakeAt - now) / minute
            state = plan.state
            now = plan.wakeAt
        }
        assertEquals(listOf(15L, 30L, 60L, 120L, 120L), waits)
    }

    @Test
    fun `stops after the last attempt until the next Madrid day`() {
        var now = morning
        var state: RefreshBackoff.State? = null
        repeat(RefreshBackoff.MAX_ATTEMPTS) {
            val plan = RefreshBackoff.plan(state, now)
            assertTrue(plan.fetch)
            state = plan.state
            now = plan.wakeAt
        }
        assertEquals(midnight, now)

        val tooMany = RefreshBackoff.plan(state, midnight - 1)
        assertFalse(tooMany.fetch)
        assertEquals(midnight, tooMany.wakeAt)

        val nextDay = RefreshBackoff.plan(state, midnight)
        assertTrue(nextDay.fetch)
        assertEquals(1, nextDay.state.attempts)
    }

    @Test
    fun `an early wake-up waits for the attempt that is due`() {
        val first = RefreshBackoff.plan(null, morning)
        val early = RefreshBackoff.plan(first.state, morning + 5 * minute)

        assertFalse(early.fetch)
        assertEquals(first.wakeAt, early.wakeAt)
        assertEquals(first.state, early.state)
    }

    @Test
    fun `never waits past the day boundary`() {
        val late = RefreshBackoff.plan(null, midnight - 5 * minute)

        assertTrue(late.fetch)
        assertEquals(midnight, late.wakeAt)
    }

    @Test
    fun `finds the day boundary on a twenty-five hour day`() {
        val noon = Instant.parse("2026-10-25T11:00:00Z").toEpochMilli()

        assertEquals("2026-10-25", RefreshBackoff.dayOf(noon))
        assertEquals(
            Instant.parse("2026-10-25T23:00:00Z").toEpochMilli(),
            RefreshBackoff.nextDayStart(noon),
        )
    }
}
