import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// One thing the app can do, as the tour describes it.
///
/// The names are the app's existing strings rather than new ones — the tour
/// has to call a feature what the tab calls it, or it teaches a vocabulary the
/// rest of the app does not use. Only the explanations are new.
enum DiscoverEntry {
  now(Icons.bolt),
  forecast(Icons.show_chart),
  bestHours(Icons.schedule),
  compare(Icons.bar_chart),
  history(Icons.calendar_month),
  notifications(Icons.notifications_active),
  widget(Icons.widgets),
  colourVision(Icons.visibility),
  haptics(Icons.vibration),
  glass(Icons.blur_on);

  const DiscoverEntry(this.icon);

  /// The glyph shown beside the name.
  final IconData icon;

  /// What the feature is called, in the app's own words.
  String title(BuildContext context) => switch (this) {
    DiscoverEntry.now => context.l10n.nowLabel,
    DiscoverEntry.forecast => context.l10n.energyConsumptionForecast,
    DiscoverEntry.bestHours => context.l10n.bestHours,
    DiscoverEntry.compare => context.l10n.compareSources,
    DiscoverEntry.history => context.l10n.history,
    DiscoverEntry.notifications => context.l10n.sectionNotifications,
    DiscoverEntry.widget => context.l10n.addWidget,
    DiscoverEntry.colourVision => context.l10n.colorBlindness,
    DiscoverEntry.haptics => context.l10n.bandHapticTitle,
    DiscoverEntry.glass => context.l10n.liquidGlass,
  };

  /// What it is for.
  String detail(BuildContext context) => switch (this) {
    DiscoverEntry.now => context.l10n.discoverNowDetail,
    DiscoverEntry.forecast => context.l10n.discoverForecastDetail,
    DiscoverEntry.bestHours => context.l10n.discoverBestHoursDetail,
    DiscoverEntry.compare => context.l10n.discoverCompareDetail,
    DiscoverEntry.history => context.l10n.discoverHistoryDetail,
    DiscoverEntry.notifications => context.l10n.discoverNotificationsDetail,
    DiscoverEntry.widget => context.l10n.discoverWidgetDetail,
    DiscoverEntry.colourVision => context.l10n.discoverColorVisionDetail,
    DiscoverEntry.haptics => context.l10n.discoverHapticsDetail,
    DiscoverEntry.glass => context.l10n.discoverGlassDetail,
  };
}
