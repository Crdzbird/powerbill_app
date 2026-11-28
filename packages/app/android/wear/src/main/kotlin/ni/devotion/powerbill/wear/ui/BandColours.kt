package ni.devotion.powerbill.wear.ui

/**
 * The band colours, as ARGB.
 *
 * The phone widget's night palette, because a watch face is always dark:
 * light enough to read on black, and the same four the phone shows at night.
 * Plain ints so the Compose screen, the tile and the complication share them.
 */
object BandColours {
    private const val CHEAP = 0xFF6FD79B.toInt()
    private const val AVERAGE = 0xFFC7CEDA.toInt()
    private const val ABOVE = 0xFFF0B071.toInt()
    private const val TOP = 0xFFFF8A8F.toInt()

    /** The colour of [band], with average for anything unknown. */
    fun of(band: String): Int = when (band) {
        "cheap" -> CHEAP
        "above" -> ABOVE
        "top" -> TOP
        else -> AVERAGE
    }

    /** The glyph that says the band without colour, as the phone widget does. */
    fun glyph(band: String): String = when (band) {
        "cheap" -> "▼"
        "above" -> "▲"
        "top" -> "▲▲"
        else -> "●"
    }
}
