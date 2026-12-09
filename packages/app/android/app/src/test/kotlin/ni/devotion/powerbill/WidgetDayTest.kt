package ni.devotion.powerbill

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test

class WidgetDayTest {
    private val hour = 3_600_000L
    private val midnight = 1_765_234_800_000L

    private fun slots(from: Long, amounts: List<String>): String =
        amounts.mapIndexed { i, amount ->
            """{"s":${from + i * hour},"e":${from + (i + 1) * hour},"l":"$i","a":"$amount","b":"cheap","h":40}"""
        }.joinToString(",", "[", "]")

    private val withTomorrow = PowerbillWidgetProvider.Day.parse(
        """{"day":"2026-12-08","unit":"EUR/kWh","dec":",",""" +
            """"slots":${slots(midnight - 2 * hour, listOf("0.10", "0.20"))},""" +
            """"tomorrow":${slots(midnight, listOf("0.30", "0.40"))}}""",
    )!!

    @Test
    fun `draws today while today covers now`() {
        assertSame(withTomorrow, withTomorrow.showingAt(midnight - hour))
    }

    @Test
    fun `draws the stored tomorrow as today once today has ended`() {
        val shown = withTomorrow.showingAt(midnight + hour + 1)

        assertNotNull(shown)
        assertEquals(listOf("0,30", "0,40"), shown!!.slots.map { it.amount })
        assertEquals(1, shown.indexAt(midnight + hour + 1))
        assertTrue(shown.tomorrow.isEmpty())
        assertEquals("EUR/kWh", shown.unit)
    }

    @Test
    fun `draws nothing once tomorrow has ended too`() {
        assertNull(withTomorrow.showingAt(midnight + 2 * hour))
    }

    @Test
    fun `draws nothing past the end of a day with no tomorrow`() {
        val alone = PowerbillWidgetProvider.Day.parse(
            """{"unit":"","slots":${slots(midnight - hour, listOf("0.10"))}}""",
        )!!

        assertTrue(alone.tomorrow.isEmpty())
        assertNull(alone.showingAt(midnight))
    }
}
