package ni.devotion.powerbill

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.RectF
import kotlin.math.max

/**
 * Draws the day's shape as a row of bars, with the hour you are in picked out.
 *
 * RemoteViews cannot host a custom view, so the chart is rendered to a bitmap
 * here and handed to an ImageView. The bitmap crosses a process boundary to
 * the launcher, so it is drawn small and once per update rather than large or
 * often — a widget that blows the RemoteViews transaction limit is a widget
 * that silently stops updating.
 *
 * The heights arrive already worked out, 0 to 100, so nothing here parses a
 * price. See `DayRange.heightFor` on the Dart side.
 */
object DayChartRenderer {

    /** Width and height of the drawn chart, in pixels. */
    private const val WIDTH = 320
    private const val HEIGHT = 92

    /** How much a bar that is not the current hour recedes. */
    private const val INACTIVE_ALPHA = 64

    fun render(bars: List<Bar>, currentIndex: Int): Bitmap? {
        if (bars.isEmpty()) return null

        val bitmap = createBitmap(WIDTH, HEIGHT)
        val canvas = Canvas(bitmap)
        val paint = Paint(Paint.ANTI_ALIAS_FLAG)

        // Sub-pixel gaps at ninety-six intervals would eat more width than the
        // bars themselves.
        val gap = if (bars.size > 30) 1f else 3f
        val width = max((WIDTH - gap * (bars.size - 1)) / bars.size, 1f)
        val radius = if (width > 6) 3f else 1f

        bars.forEachIndexed { index, bar ->
            val isNow = index == currentIndex
            paint.color = bar.colour
            paint.alpha = if (isNow) 255 else INACTIVE_ALPHA
            val height = max(HEIGHT * bar.heightPercent / 100f, 2f)
            val left = index * (width + gap)
            canvas.drawRoundRect(
                RectF(left, HEIGHT - height, left + width, HEIGHT.toFloat()),
                radius,
                radius,
                paint,
            )
        }
        return bitmap
    }

    private fun createBitmap(width: Int, height: Int): Bitmap =
        Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888).also {
            it.eraseColor(Color.TRANSPARENT)
        }

    /** One interval's bar. */
    data class Bar(val heightPercent: Int, val colour: Int)
}
