import 'package:app/background/push/push_background_handler.dart';
import 'package:flutter/foundation.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:mocktail/mocktail.dart';

class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin {}

/// Runs the background handler's delivery against a mocked plugin, and says
/// what it showed.
final class PushHarness {
  /// A harness whose plugin accepts every `show`.
  PushHarness() {
    registerFallbackValue(const NotificationDetails());
    when(_show).thenAnswer((_) async {});
  }

  final _MockPlugin _plugin = _MockPlugin();

  Future<void> _show() => _plugin.show(
    id: any(named: 'id'),
    title: any(named: 'title'),
    body: any(named: 'body'),
    notificationDetails: any(named: 'notificationDetails'),
    payload: any(named: 'payload'),
  );

  /// Delivers [data] with [stored] preferences, on [platform], at [now].
  Future<void> deliver(
    Map<String, dynamic> data, {
    Map<String, Object> stored = const {},
    TargetPlatform platform = TargetPlatform.android,
    DateTime? now,
  }) {
    final preferences = MemoryPreferences(initial: stored);
    return deliverInBackground(
      data,
      preferences: preferences,
      notifications: LocalNotification(preferences, _plugin),
      language: 'en',
      platform: platform,
      now: now ?? DateTime(2026, 11, 28, 14),
    );
  }

  /// The channel of the one notification shown.
  String channel() => (_captured(details: true).single! as NotificationDetails)
      .android!
      .channelId;

  /// The title of the one notification shown.
  Object? title() => _captured(title: true).single;

  /// Fails if anything was shown.
  void expectNothingShown() => verifyNever(_show);

  List<Object?> _captured({bool title = false, bool details = false}) => verify(
    () => _plugin.show(
      id: any(named: 'id'),
      title: title ? captureAny(named: 'title') : any(named: 'title'),
      body: any(named: 'body'),
      notificationDetails: details
          ? captureAny(named: 'notificationDetails')
          : any(named: 'notificationDetails'),
      payload: any(named: 'payload'),
    ),
  ).captured;
}
