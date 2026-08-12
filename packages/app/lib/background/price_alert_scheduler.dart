import 'package:local_notification/local_notification.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Books the day's price alerts with the system.
///
/// The alerts are worked out on the device by [PriceAlertPlanner] and handed
/// to the OS, rather than pushed. Of the three topics the server advertises,
/// two have never fired, and none of what they promise needs a server: the
/// prices are already in the cache. Scheduled locally they also survive a bad
/// connection and a phone that never sees a push.
///
/// Call it whenever a fresh day of prices lands. It is safe to call twice.
final class PriceAlertScheduler {
  const PriceAlertScheduler({
    required this._notifications,
    required this._preferences,
  });

  final LocalNotificationDatasource _notifications;
  final PreferencesDataSource _preferences;

  /// Fixed ids, one per kind, so rescheduling replaces rather than stacks.
  ///
  /// A day is re-fetched on every resume and every pull to refresh. With
  /// generated ids each pass would book another copy of the same alert and the
  /// user would be told six times that the cheapest hour had started.
  static const Map<PriceAlertKind, int> _ids = {
    PriceAlertKind.cheapestHour: 9001,
    PriceAlertKind.cheapestWindow: 9002,
    PriceAlertKind.priceSpike: 9003,
  };

  static const Map<PriceAlertKind, PreferencesEnum> _switches = {
    PriceAlertKind.cheapestHour: PreferencesEnum.alertCheapestHour,
    PriceAlertKind.cheapestWindow: PreferencesEnum.alertCheapestWindow,
    PriceAlertKind.priceSpike: PreferencesEnum.alertPriceSpike,
  };

  /// Whether [kind] has been switched on. Off unless asked for.
  bool isOn(PriceAlertKind kind) =>
      _preferences.read<bool>(_switches[kind]!.cachedName) ?? false;

  /// Records whether [kind] is wanted. Does not reschedule on its own.
  Future<void> setOn(PriceAlertKind kind, {required bool enabled}) =>
      _preferences.write<bool>(
        _switches[kind]!.cachedName,
        value: enabled,
      );

  /// Cancels what was booked and books what [prices] now deserve.
  ///
  /// [now] is injected rather than read, so the decision is testable without
  /// waiting for a clock.
  Future<void> reschedule({
    required List<PowerbillEntity> prices,
    required AppLocalizations l10n,
    DateTime? now,
  }) async {
    // Cleared first, every time. A day whose cheapest hour moved earlier would
    // otherwise keep yesterday's booking alongside today's.
    for (final id in _ids.values) {
      await _notifications.cancel(id);
    }

    for (final alert in prices.alertsAfter(now ?? DateTime.now())) {
      if (!isOn(alert.kind)) continue;
      await _notifications.scheduleAt(
        id: _ids[alert.kind]!,
        title: _title(alert.kind, l10n),
        body: _body(alert.kind, l10n),
        when: alert.at,
      );
    }
  }

  String _title(PriceAlertKind kind, AppLocalizations l10n) => switch (kind) {
    PriceAlertKind.cheapestHour => l10n.alertCheapestHourTitle,
    PriceAlertKind.cheapestWindow => l10n.alertCheapestWindowTitle,
    PriceAlertKind.priceSpike => l10n.alertPriceSpikeTitle,
  };

  String _body(PriceAlertKind kind, AppLocalizations l10n) => switch (kind) {
    PriceAlertKind.cheapestHour => l10n.alertCheapestHourBody,
    PriceAlertKind.cheapestWindow => l10n.alertCheapestWindowBody,
    PriceAlertKind.priceSpike => l10n.alertPriceSpikeBody,
  };
}
