package ni.devotion.powerbill.wear.ui

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.wear.compose.material3.MaterialTheme
import androidx.wear.compose.material3.Text
import ni.devotion.powerbill.wear.R
import ni.devotion.powerbill.wear.day.WatchDay

/** The price right now, its band, and the cheapest interval still to come. */
@Composable
fun PriceScreen(day: WatchDay?, now: Long) {
    val current = day?.slotAt(now)
    Column(
        modifier = Modifier.fillMaxSize().padding(horizontal = 20.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(4.dp, Alignment.CenterVertically),
    ) {
        if (day == null || current == null) {
            Text(
                text = day?.emptyLabel?.ifBlank { null } ?: stringResource(R.string.no_prices),
                textAlign = TextAlign.Center,
                style = MaterialTheme.typography.bodyMedium,
            )
            return@Column
        }
        Current(day, current)
        Cheapest(day, day.cheapestAfter(now))
    }
}

@Composable
private fun Current(day: WatchDay, slot: WatchDay.Slot) {
    val colour = Color(BandColours.of(slot.band))
    Text(text = slot.label, style = MaterialTheme.typography.labelSmall)
    Text(
        text = "${BandColours.glyph(slot.band)} ${day.bandLabel(slot.band)}",
        color = colour,
        style = MaterialTheme.typography.titleSmall,
    )
    Text(
        text = slot.amount,
        color = colour,
        style = MaterialTheme.typography.displaySmall,
        modifier = Modifier.semantics(mergeDescendants = true) {},
    )
    Text(text = day.unit, style = MaterialTheme.typography.labelSmall)
}

@Composable
private fun Cheapest(day: WatchDay, slot: WatchDay.Slot?) {
    if (slot == null) return
    Text(
        text = day.cheapestLabel.ifBlank { stringResource(R.string.cheapest_today) },
        style = MaterialTheme.typography.labelSmall,
        color = MaterialTheme.colorScheme.onSurfaceVariant,
    )
    Text(
        text = "${slot.label}  ${slot.amount}",
        style = MaterialTheme.typography.bodyMedium,
        color = Color(BandColours.of(slot.band)),
    )
}
