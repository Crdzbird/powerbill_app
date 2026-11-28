import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';

part 'fcm_notify.dart';
part 'memory_fcm_notify.dart';

/// What the app needs from a push service that only ever sends to topics.
///
/// No token: a topic subscription is all a broadcast needs, and nothing here
/// sends to a single device.
sealed class FcmNotifyDatasource {
  /// Asks the OS to allow notifications, and says whether it did.
  Future<bool> requestPermission();

  /// Lets iOS show an alert, sound and badge while the app is in front.
  Future<void> presentInForeground();

  /// Starts receiving what is sent to [topic].
  Future<void> subscribe(String topic);

  /// Stops receiving what is sent to [topic].
  Future<void> unsubscribe(String topic);

  /// Messages that arrive while the app is in front.
  Stream<RemoteMessage> get foreground;

  /// Messages whose notification was tapped while the app was running.
  Stream<RemoteMessage> get opened;

  /// The message whose notification launched the app, if one did.
  Future<RemoteMessage?> initialMessage();

  /// Registers [handler] for messages that arrive with the app not in front.
  ///
  /// [handler] must be a top-level function marked
  /// `@pragma('vm:entry-point')`, because it runs in an isolate of its own.
  void onBackground(BackgroundMessageHandler handler);
}
