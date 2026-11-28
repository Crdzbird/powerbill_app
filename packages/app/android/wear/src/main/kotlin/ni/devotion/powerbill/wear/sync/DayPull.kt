package ni.devotion.powerbill.wear.sync

import android.content.Context
import android.net.Uri
import com.google.android.gms.wearable.DataClient
import com.google.android.gms.wearable.DataMapItem
import com.google.android.gms.wearable.Wearable
import kotlinx.coroutines.tasks.await
import ni.devotion.powerbill.wear.day.DayStore

/**
 * Reads the newest day already on the Data Layer.
 *
 * The listener covers changes. This covers a fresh install and a watch that
 * was reset: the phone's last item is still on the Data Layer, it just never
 * changed while this app was there to hear it.
 */
object DayPull {
    /** Stores the newest day on the Data Layer, and says whether there was one. */
    suspend fun pull(context: Context): Boolean {
        val uri = Uri.Builder().scheme("wear").authority("*").path(DayPath.PATH).build()
        val items = Wearable.getDataClient(context)
            .getDataItems(uri, DataClient.FILTER_LITERAL)
            .await()
        val payload = try {
            items.lastOrNull()
                ?.let { DataMapItem.fromDataItem(it).dataMap.getString(DayPath.PAYLOAD) }
        } finally {
            items.release()
        }
        val saved = payload != null && DayStore.get(context).save(payload)
        if (saved) Surfaces.refresh(context)
        return saved
    }
}
