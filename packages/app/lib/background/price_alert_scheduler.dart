import 'package:app/background/price_alert_booking.dart';
import 'package:app/models/extensions/price_alert_kind_extension.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Books the day's price alerts with the system.
///
/// The alerts are worked out on the device by [PriceAlertPlanner] and handed
/// to the OS, rather than pushed. Two of the server's three topics have never
/// fired, and none of what they promise needs a server: the prices are already
/// in the cache. Locally they also survive a phone that never sees a push.
/// Call it whenever a fresh day lands. It is safe to call twice.
final class PriceAlertScheduler {
  const PriceAlertScheduler({
    required this._notifications,
    required this._preferences,
  });

  final LocalNotificationDatasource _notifications;
  final PreferencesDataSource _preferences;

  /// Fixed ids, one per kind, so rescheduling replaces rather than stacks.
  ///
  /// A day is re-fetched on every resume and every pull to refresh. Generated
  /// ids would book another copy each pass, and tell someone six times over
  /// that the cheapest hour had started.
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
      _preferences.write<bool>(_switches[kind]!.cachedName, value: enabled);

  /// Brings what the OS has booked into line with what [prices] deserve.
  ///
  /// Reconciled rather than cleared and rebooked, because cancelling first is
  /// destructive whenever the new plan is empty, and it is empty whenever
  /// prices are not loaded: turning on the spike alert while the dashboard is
  /// still loading would otherwise lose the cheapest-hour alert set an hour
  /// earlier, silently, with the switch still reading as on. So an empty
  /// [prices] changes nothing. It is not a decision to have no alerts, it is
  /// not knowing. [now] is injected rather than read, so the decision is
  /// testable without waiting for a clock.
  Future<void> reschedule({
    required List<PowerbillEntity> prices,
    required AppLocalizations l10n,
    DateTime? now,
  }) async {
    if (prices.isEmpty) return;

    final wanted = <int, PriceAlertBooking>{
      for (final alert in prices.alertsAfter(now ?? DateTime.now()))
        if (isOn(alert.kind)) _ids[alert.kind]!: PriceAlertBooking.of(alert),
    };

    for (final request in await _notifications.pending()) {
      // Only this app's three ids. Anything else booked belongs to another
      // feature and is none of this method's business.
      if (!_ids.containsValue(request.id)) continue;
      final booked = PriceAlertBooking.parse(request.payload);
      if (booked != null && (wanted[request.id]?.matches(booked) ?? false)) {
        // Already booked for the same moment. Leave it where it is.
        wanted.remove(request.id);
        continue;
      }
      // Moved, unreadable, or no longer wanted.
      await _notifications.cancel(request.id);
    }

    // Asked here rather than at start-up, and only with something to book, so
    // the prompt arrives with a reason. Refused, there is nothing to do but
    // stop: iOS drops what it is handed and says nothing.
    if (wanted.isEmpty || !await _notifications.ensurePermitted()) return;

    for (final entry in wanted.entries) {
      await _notifications.scheduleAt(
        id: entry.key,
        title: entry.value.kind.title(l10n),
        body: entry.value.kind.body(l10n),
        when: entry.value.at,
        payload: entry.value.payload,
      );
    }
  }
}
