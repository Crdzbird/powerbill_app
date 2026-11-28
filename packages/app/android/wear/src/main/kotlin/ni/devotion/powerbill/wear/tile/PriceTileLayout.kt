package ni.devotion.powerbill.wear.tile

import android.content.Context
import androidx.wear.protolayout.ActionBuilders
import androidx.wear.protolayout.ColorBuilders.argb
import androidx.wear.protolayout.DimensionBuilders.expand
import androidx.wear.protolayout.DimensionBuilders.sp
import androidx.wear.protolayout.LayoutElementBuilders
import androidx.wear.protolayout.LayoutElementBuilders.LayoutElement
import androidx.wear.protolayout.ModifiersBuilders
import ni.devotion.powerbill.wear.R
import ni.devotion.powerbill.wear.day.WatchDay
import ni.devotion.powerbill.wear.ui.BandColours
import ni.devotion.powerbill.wear.ui.MainActivity

/** The tile's layout: the price now, its band, and the cheapest to come. */
object PriceTileLayout {
    private const val MUTED = 0xFFB0B7C3.toInt()
    private const val PLAIN = 0xFFFFFFFF.toInt()

    /** Lays out [day] at [now]; the whole tile opens the app. */
    fun build(context: Context, day: WatchDay?, now: Long): LayoutElement {
        val current = day?.slotAt(now)
        val column = LayoutElementBuilders.Column.Builder()
            .setHorizontalAlignment(LayoutElementBuilders.HORIZONTAL_ALIGN_CENTER)
        if (day == null || current == null) {
            val empty = day?.emptyLabel?.ifBlank { null } ?: context.getString(R.string.no_prices)
            column.addContent(text(empty, 14f, PLAIN, lines = 3))
        } else {
            val colour = BandColours.of(current.band)
            column.addContent(text(current.label, 12f, MUTED))
                .addContent(text("${BandColours.glyph(current.band)} ${day.bandLabel(current.band)}", 14f, colour))
                .addContent(text(current.amount, 32f, colour))
                .addContent(text(day.unit, 11f, MUTED))
            day.cheapestAfter(now)?.let { cheapest ->
                val title = day.cheapestLabel.ifBlank { context.getString(R.string.cheapest_today) }
                column.addContent(text(title, 11f, MUTED))
                    .addContent(text("${cheapest.label}  ${cheapest.amount}", 13f, BandColours.of(cheapest.band)))
            }
        }
        return LayoutElementBuilders.Box.Builder()
            .setWidth(expand())
            .setHeight(expand())
            .setModifiers(openApp(context))
            .addContent(column.build())
            .build()
    }

    private fun text(value: String, size: Float, colour: Int, lines: Int = 1) =
        LayoutElementBuilders.Text.Builder()
            .setText(value)
            .setMaxLines(lines)
            .setFontStyle(
                LayoutElementBuilders.FontStyle.Builder()
                    .setSize(sp(size))
                    .setColor(argb(colour))
                    .build(),
            )
            .build()

    private fun openApp(context: Context) = ModifiersBuilders.Modifiers.Builder()
        .setClickable(
            ModifiersBuilders.Clickable.Builder()
                .setId("open")
                .setOnClick(
                    ActionBuilders.LaunchAction.Builder()
                        .setAndroidActivity(
                            ActionBuilders.AndroidActivity.Builder()
                                .setPackageName(context.packageName)
                                .setClassName(MainActivity::class.java.name)
                                .build(),
                        )
                        .build(),
                )
                .build(),
        )
        .build()
}
