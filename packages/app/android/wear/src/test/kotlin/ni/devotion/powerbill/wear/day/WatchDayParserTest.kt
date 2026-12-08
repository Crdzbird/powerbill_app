package ni.devotion.powerbill.wear.day

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.json.JSONObject
import org.junit.Test

class WatchDayParserTest {
    private val payload = javaClass.classLoader!!
        .getResource("day_2026_11_28.json")!!
        .readText()

    private val day = WatchDayParser.parse(payload)!!

    @Test
    fun `reads the day the phone actually sends`() {
        assertEquals("2026-11-28", day.day)
        assertEquals("€/kWh", day.unit)
        assertEquals(24, day.slots.size)
        assertEquals(setOf("cheap", "average", "above", "top"), day.bandLabels.keys)
    }

    @Test
    fun `finds the interval covering an instant`() {
        val first = day.slots.first()
        assertEquals(first, day.slotAt(first.startsAt))
        assertEquals(first, day.slotAt(first.endsAt - 1))
        assertNull(day.slotAt(first.startsAt - 1))
    }

    @Test
    fun `names the cheapest interval still to come`() {
        val cheapest = day.cheapestAfter(day.slots.first().startsAt)
        assertEquals("0.15665", cheapest?.amount)
        assertEquals("cheap", cheapest?.band)
    }

    @Test
    fun `ignores intervals that have already ended`() {
        val afterNoon = day.slots.first { it.amount == "0.15665" }.endsAt
        val cheapest = day.cheapestAfter(afterNoon)
        assertNotNull(cheapest)
        assert(cheapest!!.amount != "0.15665")
    }

    @Test
    fun `shows the reader's separator and compares with the point`() {
        val spanish = WatchDayParser.parse(JSONObject(payload).put("dec", ",").toString())!!
        val cheapest = spanish.cheapestAfter(spanish.slots.first().startsAt)!!
        assertEquals("0.15665", cheapest.amount)
        assertEquals("0,15665", cheapest.shown)
    }

    @Test
    fun `shows the point when the phone sent no separator`() {
        val slot = day.slots.first()
        assertEquals(slot.amount, slot.shown)
    }

    @Test
    fun `refuses what is not a day`() {
        assertNull(WatchDayParser.parse(null))
        assertNull(WatchDayParser.parse(""))
        assertNull(WatchDayParser.parse("not json"))
    }

    @Test
    fun `says when the current interval ends`() {
        val first = day.slots.first()
        assertEquals(first.endsAt, day.nextChange(first.startsAt))
        assertNull(day.nextChange(day.slots.last().endsAt))
    }
}
