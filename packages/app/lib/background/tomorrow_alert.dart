import 'package:app/background/price_alert_scheduler.dart';
import 'package:app/models/localized_clock.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Tells somebody tomorrow's cheapest hour, the evening it becomes knowable.
///
/// Spain auctions the day ahead and publishes it in the evening. Until then
/// nobody can plan tomorrow, and after it almost nobody looks. This is the one
/// moment in the day when the app knows something the reader does not and
/// cannot find out by opening it, because they would have to think to open it.
///
/// Shown rather than scheduled. The prices have just landed, so the news is
/// now; booking it for a future instant would be inventing a moment.
final class TomorrowAlert {
  const TomorrowAlert(this._notifications, this._preferences);

  /// Its own id, outside the range the day's alerts book under.
  ///
  /// Deliberately not a fifth [PriceAlertKind]. The scheduler reconciles every
  /// id it recognises against the plan for *today*, so a tomorrow alert
  /// wearing one of those ids would be cancelled by the next reschedule.
  static const int id = 9101;

  final LocalNotificationDatasource _notifications;
  final PreferencesDataSource _preferences;

  /// Whether this has been switched on. Off unless asked for.
  bool get isOn =>
      _preferences.read<bool>(PreferencesEnum.alertTomorrow.cachedName) ??
      false;

  /// Records whether it is wanted.
  Future<void> setOn({required bool enabled}) => _preferences.write<bool>(
    PreferencesEnum.alertTomorrow.cachedName,
    value: enabled,
  );

  /// Announces the cheapest hour of [prices], if there is one worth naming.
  ///
  /// Silent on an empty day, which is what a failed fetch looks like, and
  /// silent when switched off. Asks permission only with something to say, so
  /// the prompt never arrives out of nowhere.
  Future<void> announce({
    required List<PowerbillEntity> prices,
    required AppLocalizations l10n,
  }) async {
    if (!isOn || prices.isEmpty) return;
    final cheapest = prices.cheapestWindow(const Duration(hours: 1));
    if (cheapest == null) return;
    if (!await _notifications.ensurePermitted()) return;

    await _notifications.show(
      id: id,
      title: l10n.alertTomorrowTitle,
      // The publisher's own wall clock and its own rendering of the price,
      // both already in the reader's language.
      body: l10n.alertTomorrowBody(
        localizedClock(cheapest.startLabel, l10n.localeName),
        localizedClock(cheapest.endLabel, l10n.localeName),
      ),
    );
  }
}

/// Reaching the announcement from the scheduler, which owns the plumbing.
extension SchedulerTomorrow on PriceAlertScheduler {
  /// Tomorrow's announcement, over the same notifications and preferences.
  TomorrowAlert get tomorrow => TomorrowAlert(notifications, preferences);
}
