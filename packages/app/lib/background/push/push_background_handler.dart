import 'dart:ui';
import 'package:app/background/isolate_preferences.dart';
import 'package:app/background/push/alert_delivery.dart';
import 'package:app/background/strings_for.dart';
import 'package:app/crash/crash_reporting.dart';
import 'package:app/models/alerts/alert_topics.dart';
import 'package:app/models/alerts/quiet_hours_store.dart';
import 'package:birdy_logger/birdy_logger.dart';
import 'package:fcm_notify/fcm_notify.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_preferences/local_preferences.dart';

/// Shows a push that arrived with the app not in front.
///
/// Runs in an isolate of its own, with nothing of the app's but its stored
/// preferences, so everything is opened here, crash reporting included.
@pragma('vm:entry-point')
Future<void> handlePushInBackground(RemoteMessage message) async {
  DartPluginRegistrant.ensureInitialized();
  await startBackgroundCrashReporting();
  final preferences = await IsolatePreferences.open();
  if (preferences == null) return;
  try {
    await deliverInBackground(
      message.data,
      preferences: preferences,
      notifications: LocalNotification(
        preferences,
        FlutterLocalNotificationsPlugin(),
      ),
      language: await IsolatePreferences.language(),
    );
  } on Object catch (error, stack) {
    'background push failed'.blog(
      tag: 'push',
      level: LogEnum.error,
      error: error,
      stackTrace: stack,
    );
  }
}

/// What [handlePushInBackground] does once it has its dependencies.
///
/// Posts on Android only, where the message carries no notification of its
/// own. On iOS the system has already shown it.
Future<void> deliverInBackground(
  Map<String, dynamic> data, {
  required PreferencesDataSource preferences,
  required LocalNotificationDatasource notifications,
  required String language,
  TargetPlatform? platform,
  DateTime? now,
}) async {
  if ((platform ?? defaultTargetPlatform) != TargetPlatform.android) return;
  await AlertDelivery(notifications).deliver(
    data,
    l10n: await stringsFor(Locale(AlertTopics.languageOf(language))),
    quiet: preferences.quietHours,
    now: now ?? DateTime.now(),
  );
}
