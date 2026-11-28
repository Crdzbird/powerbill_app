package ni.devotion.powerbill.wear.complication

import android.app.PendingIntent
import android.content.Intent
import androidx.wear.watchface.complications.data.ComplicationData
import androidx.wear.watchface.complications.data.ComplicationType
import androidx.wear.watchface.complications.data.PlainComplicationText
import androidx.wear.watchface.complications.data.ShortTextComplicationData
import androidx.wear.watchface.complications.datasource.ComplicationRequest
import androidx.wear.watchface.complications.datasource.SuspendingComplicationDataSourceService
import ni.devotion.powerbill.wear.day.DayStore
import ni.devotion.powerbill.wear.ui.BandColours
import ni.devotion.powerbill.wear.ui.MainActivity

/**
 * The watch face complication: the price now, titled with its band's glyph.
 *
 * Short text only, which every round face can host. The glyph carries the
 * band without colour, since a watch face decides the colour, not the source.
 */
class PriceComplicationService : SuspendingComplicationDataSourceService() {
    override suspend fun onComplicationRequest(request: ComplicationRequest): ComplicationData? {
        if (request.complicationType != ComplicationType.SHORT_TEXT) return null
        val day = DayStore.get(this).day.value
        val slot = day?.slotAt(System.currentTimeMillis())
            ?: return shortText("--", "", day?.emptyLabel.orEmpty())
        return shortText(
            text = slot.amount,
            title = BandColours.glyph(slot.band),
            description = "${slot.amount} ${day.unit}, ${day.bandLabel(slot.band)}",
        )
    }

    override fun getPreviewData(type: ComplicationType): ComplicationData? =
        if (type == ComplicationType.SHORT_TEXT) shortText("0.19", "▼", "0.19") else null

    private fun shortText(text: String, title: String, description: String) =
        ShortTextComplicationData.Builder(
            text = plain(text),
            contentDescription = plain(description.ifBlank { text }),
        )
            .setTitle(title.takeIf { it.isNotBlank() }?.let(::plain))
            .setTapAction(openApp())
            .build()

    private fun plain(value: String) = PlainComplicationText.Builder(value).build()

    private fun openApp(): PendingIntent = PendingIntent.getActivity(
        this,
        0,
        Intent(this, MainActivity::class.java),
        PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
    )
}
