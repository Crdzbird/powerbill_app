import 'package:app/background/price_alert_scheduler.dart';
import 'package:local_preferences/local_preferences.dart';

/// The switch for tomorrow's cheapest hour, kept beside the others.
///
/// Nothing is booked for it on the phone any more. The server sends it to a
/// topic the evening the day ahead is published, and this switch decides
/// whether the device is on that topic.
extension TomorrowSwitch on PriceAlertScheduler {
  /// Whether tomorrow's cheapest hour has been asked for. Off unless it was.
  bool get tomorrowOn =>
      preferences.read<bool>(PreferencesEnum.alertTomorrow.cachedName) ?? false;

  /// Records whether it is wanted.
  Future<void> setTomorrowOn({required bool enabled}) =>
      preferences.write<bool>(
        PreferencesEnum.alertTomorrow.cachedName,
        value: enabled,
      );
}
