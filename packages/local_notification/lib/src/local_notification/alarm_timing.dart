part of 'local_notification_datasource.dart';

/// How Android should time a booked alert.
///
/// Exact where the OS allows it, since an alert that the cheapest hour has
/// started is worth little once the hour is under way. Android 14 denies
/// exact alarms to a new install until the user grants them, and asking for
/// exact anyway throws instead of booking, so this falls back to inexact,
/// which Android may slide by a few minutes.
abstract final class AlarmTiming {
  /// The schedule mode [plugin] can book with on this device.
  static Future<AndroidScheduleMode> of(
    FlutterLocalNotificationsPlugin plugin,
  ) async {
    final android = plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android == null) return AndroidScheduleMode.exactAllowWhileIdle;
    final exact = await android.canScheduleExactNotifications() ?? false;
    if (exact) return AndroidScheduleMode.exactAllowWhileIdle;
    return AndroidScheduleMode.inexactAllowWhileIdle;
  }
}
