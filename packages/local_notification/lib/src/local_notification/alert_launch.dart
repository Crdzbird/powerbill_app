part of 'local_notification_datasource.dart';

/// Start-up, channels and launch details, which every caller shares.
extension AlertLaunch on LocalNotificationDatasource {
  FlutterLocalNotificationsPlugin get _plugin => switch (this) {
    final LocalNotification local => local._flutterLocalNotificationsPlugin,
  };

  /// Hands the plugin its settings and the tap handler, without asking for
  /// permission.
  ///
  /// Call once at start-up so a tap on a notification reaches the handler
  /// even when nothing has been booked yet in this run.
  Future<void> prepare() => switch (this) {
    final LocalNotification local => local._permit.prepare(),
  };

  /// The payload of the notification whose tap launched the app, or null.
  Future<String?> launchPayload() async {
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details == null || !details.didNotificationLaunchApp) return null;
    return details.notificationResponse?.payload;
  }

  /// Creates or renames [channels] on Android. Nothing elsewhere.
  Future<void> createChannels(List<AndroidNotificationChannel> channels) async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android == null) return;
    for (final channel in channels) {
      await android.createNotificationChannel(channel);
    }
  }
}
