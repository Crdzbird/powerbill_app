package ni.devotion.powerbill.wear.tile

import androidx.concurrent.futures.CallbackToFutureAdapter
import androidx.wear.protolayout.ResourceBuilders
import androidx.wear.protolayout.TimelineBuilders
import androidx.wear.tiles.RequestBuilders
import androidx.wear.tiles.TileBuilders
import androidx.wear.tiles.TileService
import com.google.common.util.concurrent.ListenableFuture
import ni.devotion.powerbill.wear.day.DayStore

/**
 * The price tile.
 *
 * Built from the stored day, so it renders with the phone out of reach. It
 * asks to be rebuilt when the current interval ends, because that is when
 * the price on it stops being true; a new day from the phone redraws it too.
 */
class PriceTileService : TileService() {
    override fun onTileRequest(
        requestParams: RequestBuilders.TileRequest,
    ): ListenableFuture<TileBuilders.Tile> = done {
        val now = System.currentTimeMillis()
        val day = DayStore.get(this).day.value
        val layout = PriceTileLayout.build(this, day, now)
        TileBuilders.Tile.Builder()
            .setResourcesVersion(RESOURCES_VERSION)
            .setFreshnessIntervalMillis(freshness(day?.nextChange(now), now))
            .setTileTimeline(TimelineBuilders.Timeline.fromLayoutElement(layout))
            .build()
    }

    override fun onTileResourcesRequest(
        requestParams: RequestBuilders.ResourcesRequest,
    ): ListenableFuture<ResourceBuilders.Resources> = done {
        ResourceBuilders.Resources.Builder().setVersion(RESOURCES_VERSION).build()
    }

    private fun freshness(nextChange: Long?, now: Long): Long =
        ((nextChange ?: (now + FALLBACK_MS)) - now).coerceIn(MIN_MS, FALLBACK_MS)

    private fun <T : Any> done(value: () -> T): ListenableFuture<T> =
        CallbackToFutureAdapter.getFuture { completer -> completer.set(value()) }

    private companion object {
        const val RESOURCES_VERSION = "1"
        const val MIN_MS = 60_000L
        const val FALLBACK_MS = 60 * 60_000L
    }
}
