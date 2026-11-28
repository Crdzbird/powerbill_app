package ni.devotion.powerbill.wear.ui

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.runtime.getValue
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.lifecycleScope
import androidx.wear.compose.material3.AppScaffold
import androidx.wear.compose.material3.MaterialTheme
import androidx.wear.compose.material3.ScreenScaffold
import androidx.wear.compose.material3.TimeText
import kotlinx.coroutines.launch
import ni.devotion.powerbill.wear.day.DayStore
import ni.devotion.powerbill.wear.sync.DayPull

/**
 * The watch app: one screen, the price now.
 *
 * Shows the stored day straight away and pulls the newest one from the Data
 * Layer behind it, so opening the app is instant and still current.
 */
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val store = DayStore.get(this)
        lifecycleScope.launch { runCatching { DayPull.pull(this@MainActivity) } }
        setContent {
            val day by store.day.collectAsStateWithLifecycle()
            MaterialTheme {
                AppScaffold(timeText = { TimeText() }) {
                    ScreenScaffold {
                        PriceScreen(day = day, now = System.currentTimeMillis())
                    }
                }
            }
        }
    }
}
