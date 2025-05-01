import 'package:local_notification/local_notification.dart';

final class ConstantsNotification {
  static AndroidNotificationDetails androidNotificationDetails(
    String channelId,
    String channelName,
    String channelDescription,
  ) => AndroidNotificationDetails(
    channelId,
    channelName,
    channelDescription: channelDescription,
    importance: Importance.high,
    priority: Priority.high,
    fullScreenIntent: true,
    enableLights: true,
  );

  static DarwinNotificationDetails darwinNotificationDetails({
    String? subtitle,
    InterruptionLevel? interruptionLevel,
  }) => DarwinNotificationDetails(
    presentAlert: true,
    presentBadge: true,
    presentSound: true,
    subtitle: subtitle,
    interruptionLevel: interruptionLevel,
  );
}
