import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:local_preferences/local_preferences.dart';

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
