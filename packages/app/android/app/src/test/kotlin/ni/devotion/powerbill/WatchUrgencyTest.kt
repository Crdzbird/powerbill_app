package ni.devotion.powerbill

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class WatchUrgencyTest {

    @Test
    fun `reads the day the payload belongs to`() {
        assertEquals("2026-12-09", WatchUrgency.dayOf("""{"day":"2026-12-09","slots":[]}"""))
    }

    @Test
    fun `has no day for a payload it cannot read`() {
        assertNull(WatchUrgency.dayOf("not json"))
        assertNull(WatchUrgency.dayOf("""{"slots":[]}"""))
    }

    @Test
    fun `a new day is urgent`() {
        assertTrue(WatchUrgency.isUrgent("2026-12-10", "2026-12-09"))
        assertTrue(WatchUrgency.isUrgent("2026-12-10", null))
    }

    @Test
    fun `the same day again is not`() {
        assertFalse(WatchUrgency.isUrgent("2026-12-09", "2026-12-09"))
    }

    @Test
    fun `an unreadable day is urgent`() {
        assertTrue(WatchUrgency.isUrgent(null, "2026-12-09"))
    }
}
