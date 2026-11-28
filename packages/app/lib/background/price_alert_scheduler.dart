import 'package:app/background/price_alert_booking.dart';
import 'package:app/background/price_alert_threshold.dart';
import 'package:app/background/push/alert_channels.dart';
import 'package:app/models/alerts/quiet_hours_store.dart';
import 'package:app/models/extensions/price_alert_kind_extension.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Books the threshold alert with the system.
///
/// The other three day alerts are pushed by the server to topics now, so they
/// arrive with the app closed. The threshold one stays here, because it
/// watches for a price only this install knows. Anything still booked for the
/// other three by an older build is cancelled on the next run. Call it
/// whenever a day lands. It is safe to call twice.
final class PriceAlertScheduler {
  const PriceAlertScheduler({
    required this.notifications,
    required this.preferences,
  });

  /// Public so `tomorrow_alert.dart` can reach them: it shares exactly this
  /// plumbing, and a second object over the same two would be a second place
  /// to keep ids straight.
  final LocalNotificationDatasource notifications;
  final PreferencesDataSource preferences;

  /// Whether [kind] is on. Off unless asked for.
  bool isOn(PriceAlertKind kind) =>
      preferences.read<bool>(kind.preference.cachedName) ?? false;

  /// Records whether [kind] is wanted. Does not reschedule.
  Future<void> setOn(PriceAlertKind kind, {required bool enabled}) =>
      preferences.write<bool>(kind.preference.cachedName, value: enabled);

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

    final planned = prices.alertsAfter(
      now ?? DateTime.now(),
      below: preferences.alertThresholdUntaxed,
    );
    final wanted = <int, PriceAlertBooking>{
      for (final alert in planned)
        if (isOn(alert.kind) && !alert.kind.alertKind.isBroadcast)
          alert.kind.notificationId: PriceAlertBooking.of(alert),
    };

    for (final request in await notifications.pending()) {
      // Only this app's own ids. Anything else booked belongs to another
      // feature and is none of this method's business.
      if (!PriceAlertText.books(request.id)) continue;
      final booked = PriceAlertBooking.parse(request.payload);
      if (booked != null && (wanted[request.id]?.matches(booked) ?? false)) {
        // Already booked for the same moment. Leave it where it is.
        wanted.remove(request.id);
        continue;
      }
      // Moved, unreadable, or no longer wanted.
      await notifications.cancel(request.id);
    }

    // Asked here rather than at start-up, and only with something to book, so
    // the prompt arrives with a reason. Refused, there is nothing to do but
    // stop: iOS drops what it is handed and says nothing.
    if (wanted.isEmpty || !await notifications.ensurePermitted()) return;

    for (final entry in wanted.entries) {
      await notifications.scheduleAt(
        id: entry.key,
        title: entry.value.kind.title(l10n),
        body: entry.value.kind.body(l10n),
        when: entry.value.at,
        payload: entry.value.payload,
        notificationDetails: AlertChannels.details(
          entry.value.kind.alertKind,
          l10n,
          quiet: preferences.quietHours.covers(entry.value.at.toLocal()),
        ),
      );
    }
  }
}
