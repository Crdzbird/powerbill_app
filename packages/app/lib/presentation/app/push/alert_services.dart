import 'package:app/background/push/push_background_handler.dart';
import 'package:app/background/push/topic_sync.dart';
import 'package:app/models/alerts/alert_destination.dart';
import 'package:app/presentation/app/push/alert_links.dart';
import 'package:app/presentation/router/constants_router.dart';
import 'package:fcm_notify/fcm_notify.dart';
import 'package:go_router/go_router.dart';
import 'package:local_crashlytics/local_crashlytics.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_preferences/local_preferences.dart';

/// Everything alerts need, built once for the life of the app.
///
/// One notifications instance for the whole app, because the plugin keeps
/// only the tap handler it was last initialised with: a second instance
/// initialising without one would silently stop taps from navigating.
final class AlertServices {
  /// Alerts over the stored preferences, and the real push service and
  /// notifications plugin unless others are given.
  factory AlertServices(
    PreferencesDataSource preferences, {
    FcmNotifyDatasource? fcm,
    FlutterLocalNotificationsPlugin? plugin,
  }) = AlertServices._;

  AlertServices._(
    this.preferences, {
    FcmNotifyDatasource? fcm,
    FlutterLocalNotificationsPlugin? plugin,
  }) : fcm = fcm ?? FcmNotify(),
       _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  /// Where the switches and quiet hours are kept.
  final PreferencesDataSource preferences;

  /// The push service the broadcast alerts arrive through.
  final FcmNotifyDatasource fcm;

  final FlutterLocalNotificationsPlugin _plugin;

  /// Where taps on alerts are sent.
  late final AlertLinks links = AlertLinks(_go);

  /// Posts and books local notifications, and hears their taps.
  late final LocalNotificationDatasource notifications = LocalNotification(
    preferences,
    _plugin,
    onDidReceiveNotificationResponse: links.onResponse,
  );

  /// Keeps the topic subscriptions in line with the switches.
  late final TopicSync topics = TopicSync(fcm, preferences);

  /// Registers the handlers and picks up a tap that launched the app.
  ///
  /// Call before `runApp`, so a push that arrives during start-up already
  /// has a background handler.
  Future<void> start() async {
    fcm.onBackground(handlePushInBackground);
    await fcm.presentInForeground();
    await notifications.prepare();
    await links.listen(fcm, notifications);
  }

  /// [start], with a failure reported to [crash] rather than thrown.
  ///
  /// Called before `runApp`, so a throw here left the app on its splash for
  /// good: alert setup failed on a clean install once and nothing else ran.
  /// Alerts are worth losing for a session; the app is not.
  Future<void> startReporting(CrashlyticsDatasource crash) =>
      start().catchError(
        (Object error, StackTrace stack) =>
            crash.recordError(error, stack, reason: 'alert setup at startup'),
      );

  static void _go(AlertDestination destination) => ConstantsRouter
      .rootNavigatorKey
      .currentContext
      ?.go(destination.location, extra: destination.extra);
}
