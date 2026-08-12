import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

part 'local_notification.dart';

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
