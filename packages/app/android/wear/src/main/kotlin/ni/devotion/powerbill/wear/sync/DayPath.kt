package ni.devotion.powerbill.wear.sync

/**
 * Where the phone puts the day on the Wearable Data Layer.
 *
 * The phone's `WatchBridge` writes the same path and key. A data item rather
 * than a message: the latest one wins and the Data Layer delivers it when
 * the watch comes back in range, so a watch that was off gets today, not a
 * queue of stale days.
 */
object DayPath {
    /** The data item path. */
    const val PATH = "/powerbill/day"

    /** The data map key holding the widget payload. */
    const val PAYLOAD = "payload"
}
