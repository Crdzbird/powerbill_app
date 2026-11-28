import 'package:app/models/alerts/alert_kind.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The words for an alert kind, in the reader's language.
extension AlertKindText on AlertKind {
  /// The short name, used for its notification channel.
  String label(AppLocalizations l10n) => switch (this) {
    AlertKind.cheapestHour => l10n.alertCheapestHourTitle,
    AlertKind.cheapestWindow => l10n.alertCheapestWindowTitle,
    AlertKind.priceSpike => l10n.alertPriceSpikeTitle,
    AlertKind.tomorrowCheapest => l10n.alertTomorrowSwitch,
    AlertKind.belowPrice => l10n.alertBelowThresholdTitle,
    AlertKind.weekly => l10n.digestSwitch,
  };
}
