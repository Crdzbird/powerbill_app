package ni.devotion.powerbill.wear.sync

import android.content.ComponentName
import android.content.Context
import androidx.wear.tiles.TileService
import androidx.wear.watchface.complications.datasource.ComplicationDataSourceUpdateRequester
import ni.devotion.powerbill.wear.complication.PriceComplicationService
import ni.devotion.powerbill.wear.tile.PriceTileService

/** Asks the tile and the complication to redraw from the stored day. */
object Surfaces {
    /** Requests a redraw of every surface outside the app. */
    fun refresh(context: Context) {
        TileService.getUpdater(context).requestUpdate(PriceTileService::class.java)
        ComplicationDataSourceUpdateRequester
            .create(context, ComponentName(context, PriceComplicationService::class.java))
            .requestUpdateAll()
    }
}
