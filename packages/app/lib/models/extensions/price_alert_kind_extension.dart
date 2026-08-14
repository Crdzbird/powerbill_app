import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// What each alert says, in the reader's language.
///
/// Here rather than in `local_powerbill`, which knows about prices and has no
/// business knowing about words, and shared rather than written twice: the
/// scheduler needs these to book a notification and the Settings switches need
/// them to describe what booking it would be, and the two drifting apart would
/// mean the switch promising one thing and the notification saying another.
extension PriceAlertText on PriceAlertKind {
  /// The notification's title, and the switch's label.
  String title(AppLocalizations l10n) => switch (this) {
    PriceAlertKind.cheapestHour => l10n.alertCheapestHourTitle,
    PriceAlertKind.cheapestWindow => l10n.alertCheapestWindowTitle,
    PriceAlertKind.priceSpike => l10n.alertPriceSpikeTitle,
  };

  /// The notification's body, and the switch's subtitle.
  String body(AppLocalizations l10n) => switch (this) {
    PriceAlertKind.cheapestHour => l10n.alertCheapestHourBody,
    PriceAlertKind.cheapestWindow => l10n.alertCheapestWindowBody,
    PriceAlertKind.priceSpike => l10n.alertPriceSpikeBody,
  };
}
