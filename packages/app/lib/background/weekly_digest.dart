import 'package:app/background/price_alert_scheduler.dart';
import 'package:app/background/push/alert_channels.dart';
import 'package:app/models/alerts/alert_kind.dart';
import 'package:app/models/alerts/alert_tap.dart';
import 'package:app/models/alerts/quiet_hours_store.dart';
import 'package:app/models/localized_number.dart';
import 'package:app/presentation/best_hours/models/appliance_run.dart';
import 'package:app/presentation/best_hours/models/run_log.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// What the week came to, once on a Sunday evening.
///
/// Built only from runs somebody recorded, which is the one thing in this app
/// that is theirs. A weekly summary of prices would be the same message sent
/// to everyone in Spain, and a message everybody gets is one everybody mutes.
final class WeeklyDigest {
  const WeeklyDigest(this._notifications, this._preferences);

  /// Its own id, clear of the day's alerts and of tomorrow's announcement.
  static const int id = 9102;

  /// The evening hour it goes out at, once the week is over.
  static const int fromHour = 20;

  final LocalNotificationDatasource _notifications;
  final PreferencesDataSource _preferences;

  /// Whether this has been switched on. Off unless asked for.
  bool get isOn =>
      _preferences.read<bool>(PreferencesEnum.alertWeekly.cachedName) ?? false;

  /// Records whether it is wanted.
  Future<void> setOn({required bool enabled}) => _preferences.write<bool>(
    PreferencesEnum.alertWeekly.cachedName,
    value: enabled,
  );

  /// Whether [now] is a Sunday evening this has not already covered, by the
  /// device's own clock rather than the tariff day's.
  bool isDue(DateTime now) {
    if (!isOn) return false;
    if (now.weekday != DateTime.sunday || now.hour < fromHour) return false;
    return _preferences.read<String>(_sentKey) != now.asLocalDate;
  }

  /// Says what the week came to, if there is anything to say.
  ///
  /// [today] is the tariff day, which is what the runs are stamped with. The
  /// window is the seven days ending on it, so a Sunday digest covers the week
  /// just finished rather than a rolling fortnight.
  Future<void> announce({
    required String today,
    required AppLocalizations l10n,
    DateTime? now,
  }) async {
    final week = _preferences.runs.since(today.plusDays(-6));
    // Nothing recorded is nothing to report. A digest saying "0 runs" is an
    // accusation, and it is also the least interesting thing it could say.
    if (week.isEmpty) return;
    if (!await _notifications.ensurePermitted()) return;

    final at = now ?? DateTime.now();
    await _notifications.show(
      id: id,
      title: l10n.digestTitle,
      body: _body(week, today, l10n),
      payload: const AlertTap(AlertKind.weekly).payload,
      notificationDetails: AlertChannels.details(
        AlertKind.weekly,
        l10n,
        quiet: _preferences.quietHours.covers(at),
      ),
    );
    await _preferences.write<String>(_sentKey, value: at.asLocalDate);
  }

  /// The sentence, with the streak on the end when there is one worth naming.
  String _body(List<ApplianceRun> week, String today, AppLocalizations l10n) {
    final line = l10n.digestBody(
      week.length,
      localizedFixed(week.cost, 2, l10n.localeName),
    );
    final streak = week.streakEndingOn(today);
    if (streak < 2) return line;
    final days = localizedWhole(streak, l10n.localeName);
    return '$line ${l10n.digestStreak(days)}';
  }

  static String get _sentKey => PreferencesEnum.weeklyDigestSent.cachedName;
}

/// Reaching the digest from the scheduler, which owns the plumbing.
extension SchedulerDigest on PriceAlertScheduler {
  /// The weekly summary, over the same notifications and preferences.
  WeeklyDigest get weekly => WeeklyDigest(notifications, preferences);
}
