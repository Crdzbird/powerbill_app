import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

part 'alarm_timing.dart';
part 'alert_launch.dart';
part 'local_notification.dart';
part 'notification_permit.dart';

sealed class LocalNotificationDatasource {
  Future<bool?> init();
  Future<void> show({
    required int id,
    required String title,
    required String body,
    String? payload,
    NotificationDetails? notificationDetails,
  });

  /// Schedules one notification for [when], in the device's own zone.
  ///
  /// Distinct from [periodic], which repeats on an interval and cannot be told
  /// a moment. The prices this app schedules against move every day, so what
  /// is needed is "at 14:00 today", not "every day".
  Future<void> scheduleAt({
    required int id,
    required String title,
    required String body,
    required DateTime when,
    String? payload,
    NotificationDetails? notificationDetails,
  });

  /// Whether the OS will deliver what is booked, asking if it has not asked.
  ///
  /// Nothing scheduled arrives on iOS until this has been answered, and
  /// [scheduleAt] reports no error when it has not been. So anything about to
  /// book has to ask first, or it books into silence.
  Future<bool> ensurePermitted();

  /// Everything booked and not yet fired.
  ///
  /// The OS is the only honest record of what is scheduled: a second copy in
  /// preferences is free to drift from it after an eviction, a failed cancel
  /// or a reinstall. What comes back carries id, title, body and payload but
  /// not the fire time, so anything that needs the time has to have put it in
  /// the payload when booking.
  Future<List<PendingNotificationRequest>> pending();

  Future<void> cancel(int id);
  Future<void> cancelAll();
  Future<void> periodic({
    required int id,
    required String title,
    required String body,
    required RepeatInterval repeatInterval,
    String? payload,
    NotificationDetails? notificationDetails,
  });
  Future<void> enableNotification();
  Future<void> disableNotification();
  bool get isNotificationEnabled;
  Stream<bool> get streamNotificationEnabled;
}
