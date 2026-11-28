import 'package:app/models/alerts/alert_kind.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Everything about an alert that is not arithmetic.
///
/// Here rather than in `local_powerbill`, which knows about prices and has no
/// business knowing about words, notification ids or where a preference is
/// kept. Shared rather than written twice: the scheduler needs these to book a
/// notification and the Settings switches need them to describe what booking
/// it would be, and the two drifting apart would mean the switch promising one
/// thing and the notification saying another.
extension PriceAlertText on PriceAlertKind {
  /// The notification's title, and the switch's label.
  String title(AppLocalizations l10n) => switch (this) {
    PriceAlertKind.cheapestHour => l10n.alertCheapestHourTitle,
    PriceAlertKind.cheapestWindow => l10n.alertCheapestWindowTitle,
    PriceAlertKind.priceSpike => l10n.alertPriceSpikeTitle,
    PriceAlertKind.belowThreshold => l10n.alertBelowThresholdTitle,
  };

  /// The notification's body, and the switch's subtitle.
  String body(AppLocalizations l10n) => switch (this) {
    PriceAlertKind.cheapestHour => l10n.alertCheapestHourBody,
    PriceAlertKind.cheapestWindow => l10n.alertCheapestWindowBody,
    PriceAlertKind.priceSpike => l10n.alertPriceSpikeBody,
    PriceAlertKind.belowThreshold => l10n.alertBelowThresholdBody,
  };

  /// The fixed id this kind is booked under.
  ///
  /// Fixed, one per kind, so rescheduling replaces rather than stacks. A day
  /// is re-fetched on every resume and every pull to refresh; generated ids
  /// would book another copy each pass and tell somebody six times over that
  /// the cheapest hour had started.
  int get notificationId => switch (this) {
    PriceAlertKind.cheapestHour => 9001,
    PriceAlertKind.cheapestWindow => 9002,
    PriceAlertKind.priceSpike => 9003,
    PriceAlertKind.belowThreshold => 9004,
  };

  /// Where the answer to this switch is kept.
  PreferencesEnum get preference => switch (this) {
    PriceAlertKind.cheapestHour => PreferencesEnum.alertCheapestHour,
    PriceAlertKind.cheapestWindow => PreferencesEnum.alertCheapestWindow,
    PriceAlertKind.priceSpike => PreferencesEnum.alertPriceSpike,
    PriceAlertKind.belowThreshold => PreferencesEnum.alertBelowThreshold,
  };

  /// The same alert by the name the server and the notification channels
  /// use. Only the threshold one is still booked on the phone.
  AlertKind get alertKind => switch (this) {
    PriceAlertKind.cheapestHour => AlertKind.cheapestHour,
    PriceAlertKind.cheapestWindow => AlertKind.cheapestWindow,
    PriceAlertKind.priceSpike => AlertKind.priceSpike,
    PriceAlertKind.belowThreshold => AlertKind.belowPrice,
  };

  /// Whether this alert watches for a number the person chose, and so needs
  /// that number shown and editable beside its switch.
  bool get isThreshold => this == PriceAlertKind.belowThreshold;

  /// Whether [id] belongs to one of these alerts.
  ///
  /// The scheduler reconciles against everything the OS holds pending, and
  /// anything booked under another id belongs to another feature. Asked here
  /// because this is where the ids are decided.
  static bool books(int id) =>
      PriceAlertKind.values.any((kind) => kind.notificationId == id);
}
