package ni.devotion.powerbill.wear.day

/**
 * One day of prices as the phone renders it for the home screen widget.
 *
 * Everything arrives already translated and formatted, so the watch never
 * formats a price or names a band itself, and can never disagree with the
 * phone about either. The same payload feeds the Apple Watch.
 */
data class WatchDay(
    val day: String,
    val unit: String,
    val slots: List<Slot>,
    val bandLabels: Map<String, String>,
    val emptyLabel: String,
    val cheapestLabel: String,
) {
    /**
     * One interval: epoch milliseconds, its label, its price and its band.
     *
     * [amount] keeps the point so it can be compared; [shown] is the same
     * digits with the reader's decimal separator, for display.
     */
    data class Slot(
        val startsAt: Long,
        val endsAt: Long,
        val label: String,
        val amount: String,
        val band: String,
        val shown: String = amount,
    ) {
        /** Whether [now] falls inside this interval. */
        fun covers(now: Long): Boolean = now in startsAt until endsAt
    }

    /** The interval covering [now], or null when the day has none. */
    fun slotAt(now: Long): Slot? = slots.firstOrNull { it.covers(now) }

    /** The cheapest interval that has not finished by [now]. */
    fun cheapestAfter(now: Long): Slot? = slots
        .filter { it.endsAt > now }
        .minByOrNull { it.amount.toDoubleOrNull() ?: Double.MAX_VALUE }

    /** The band's name in the phone's language. */
    fun bandLabel(band: String): String = bandLabels[band].orEmpty()

    /** When the interval covering [now] ends, so a surface knows when to redraw. */
    fun nextChange(now: Long): Long? = slotAt(now)?.endsAt
}
