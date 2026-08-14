import 'package:flutter_test/flutter_test.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:mocktail/mocktail.dart';
import 'package:timezone/timezone.dart' as tz;

class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin {}

void main() {
  late _MockPlugin plugin;
  late LocalNotification notifications;

  setUp(() {
    plugin = _MockPlugin();
    notifications = LocalNotification(MemoryPreferences(), plugin);
    registerFallbackValue(const NotificationDetails());
    registerFallbackValue(AndroidScheduleMode.exact);
    registerFallbackValue(tz.TZDateTime.utc(2026));
    registerFallbackValue(const InitializationSettings());
    when(
      () => plugin.initialize(settings: any(named: 'settings')),
    ).thenAnswer((_) async => true);
    when(
      () => plugin.zonedSchedule(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        scheduledDate: any(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        payload: any(named: 'payload'),
        androidScheduleMode: any(named: 'androidScheduleMode'),
      ),
    ).thenAnswer((_) async {});
  });

  test('schedules at the moment it was given, in the local zone', () async {
    final when0 = DateTime(2026, 8, 12, 14);
    await notifications.scheduleAt(
      id: 1,
      title: 'Cheapest hour',
      body: 'It has started.',
      when: when0,
    );

    final captured = verify(
      () => plugin.zonedSchedule(
        id: 1,
        title: 'Cheapest hour',
        body: 'It has started.',
        scheduledDate: captureAny(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        payload: any(named: 'payload'),
        androidScheduleMode: captureAny(named: 'androidScheduleMode'),
      ),
    ).captured;

    final scheduled = captured[0] as tz.TZDateTime;
    expect(
      scheduled.millisecondsSinceEpoch,
      when0.millisecondsSinceEpoch,
      reason: 'converting to the local zone must not move the instant',
    );

    // Not `exact`, and not the default. Android is allowed to defer an inexact
    // alarm to save battery, and "the cheapest hour has started" is worth
    // nothing once the hour is under way.
    expect(captured[1], AndroidScheduleMode.exactAllowWhileIdle);
  });

  test('loading the zone database twice is not an error', () async {
    // It is loaded lazily and guarded by a static, so a second call takes the
    // other branch. Nothing observable should change.
    await notifications.scheduleAt(
      id: 2,
      title: 'a',
      body: 'b',
      when: DateTime(2026, 8, 12, 15),
    );
    await notifications.scheduleAt(
      id: 3,
      title: 'a',
      body: 'b',
      when: DateTime(2026, 8, 12, 16),
    );

    verify(
      () => plugin.zonedSchedule(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        scheduledDate: any(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        payload: any(named: 'payload'),
        androidScheduleMode: any(named: 'androidScheduleMode'),
      ),
    ).called(2);
  });
}
