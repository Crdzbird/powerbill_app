package ni.devotion.powerbill.wear.ui

import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import kotlinx.coroutines.delay

/**
 * The current time, re-read every [periodMs] while the screen is shown.
 *
 * Read once, the screen kept the price of the minute it opened: it never
 * moved to the next interval, and a watch whose clock was wrong when the day
 * arrived, which is any watch that has just reconnected to its phone, went
 * on saying there was no price for now after its clock had been corrected.
 * Thirty seconds keeps an interval change prompt without keeping the watch
 * awake; the effect stops with the screen.
 */
@Composable
fun rememberNow(periodMs: Long = 30_000L): Long {
    var now by remember { mutableLongStateOf(System.currentTimeMillis()) }
    LaunchedEffect(periodMs) {
        while (true) {
            delay(periodMs)
            now = System.currentTimeMillis()
        }
    }
    return now
}
