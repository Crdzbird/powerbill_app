part of 'fcm_notify_datasource.dart';

/// [FcmNotifyDatasource] over the real Firebase Cloud Messaging plugin.
final class FcmNotify extends FcmNotifyDatasource {
  /// Wraps [messaging], or the default instance when none is given.
  FcmNotify({FirebaseMessaging? messaging})
    : _messaging = messaging ?? FirebaseMessaging.instance;

  final FirebaseMessaging _messaging;

  @override
  Future<bool> requestPermission() async {
    final settings = await _messaging.requestPermission();
    return switch (settings.authorizationStatus) {
      AuthorizationStatus.authorized || AuthorizationStatus.provisional => true,
      AuthorizationStatus.denied ||
      AuthorizationStatus.deniedPermanently ||
      AuthorizationStatus.notDetermined => false,
    };
  }

  @override
  Future<void> presentInForeground() =>
      _messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

  @override
  Future<void> subscribe(String topic) => _messaging.subscribeToTopic(topic);

  @override
  Future<void> unsubscribe(String topic) =>
      _messaging.unsubscribeFromTopic(topic);

  @override
  Stream<RemoteMessage> get foreground => FirebaseMessaging.onMessage;

  @override
  Stream<RemoteMessage> get opened => FirebaseMessaging.onMessageOpenedApp;

  @override
  Future<RemoteMessage?> initialMessage() => _messaging.getInitialMessage();

  @override
  void onBackground(BackgroundMessageHandler handler) =>
      FirebaseMessaging.onBackgroundMessage(handler);
}
