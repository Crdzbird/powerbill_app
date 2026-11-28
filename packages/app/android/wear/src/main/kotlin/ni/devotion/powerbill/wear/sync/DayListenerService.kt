package ni.devotion.powerbill.wear.sync

import com.google.android.gms.wearable.DataEvent
import com.google.android.gms.wearable.DataEventBuffer
import com.google.android.gms.wearable.DataMapItem
import com.google.android.gms.wearable.WearableListenerService
import ni.devotion.powerbill.wear.day.DayStore

/**
 * Receives each day the phone sends, even with the watch app closed.
 *
 * Play services starts this service for a matching data item, so nothing of
 * the app has to be running. It stores the day and asks the tile and the
 * complication to redraw from it.
 */
class DayListenerService : WearableListenerService() {
    override fun onDataChanged(dataEvents: DataEventBuffer) {
        val payload = dataEvents
            .filter { it.type == DataEvent.TYPE_CHANGED && it.dataItem.uri.path == DayPath.PATH }
            .lastOrNull()
            ?.let { DataMapItem.fromDataItem(it.dataItem).dataMap.getString(DayPath.PAYLOAD) }
            ?: return
        if (DayStore.get(this).save(payload)) Surfaces.refresh(this)
    }
}
