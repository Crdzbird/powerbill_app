import 'package:app/background/price_alert_scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:mocktail/mocktail.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// `LocalNotificationDatasource` is sealed, so the real `LocalNotification` is
/// what runs here and only the plugin underneath it is stood in for. Sealing
/// forbids subtyping, not use.
class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin {}

List<PowerbillEntity> day(List<String> prices) {
  final start = DateTime.utc(2026, 8, 1, 22);
  return [
    for (var i = 0; i < prices.length; i++)
      PowerbillEntity(
        id: i,
        sourceCode: 'ree_pvpc',
        startsAt: start.add(Duration(hours: i)),
        endsAt: start.add(Duration(hours: i + 1)),
        amount: prices[i],
        amountLabel: '',
        localDate: '2026-08-02',
        localStartTime: '00:00',
        localEndTime: '01:00',
        hourLabel: '',
        cheapest: false,
      ),
  ];
}

void main() {
  final before = DateTime.utc(2026, 8, 1, 21);
  late AppLocalizations l10n;
  late _MockPlugin plugin;

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  setUp(() {
    plugin = _MockPlugin();
    registerFallbackValue(const NotificationDetails());
    registerFallbackValue(AndroidScheduleMode.exact);
    tzdata.initializeTimeZones();
    registerFallbackValue(tz.TZDateTime.utc(2026));
    when(() => plugin.cancel(id: any(named: 'id'))).thenAnswer((_) async {});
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

  /// `verify` throws when nothing matched, so absence is asserted separately.
  void expectNothingScheduled() => verifyNever(
    () => plugin.zonedSchedule(
      id: any(named: 'id'),
      title: any(named: 'title'),
      body: any(named: 'body'),
      scheduledDate: any(named: 'scheduledDate'),
      notificationDetails: any(named: 'notificationDetails'),
      payload: any(named: 'payload'),
      androidScheduleMode: any(named: 'androidScheduleMode'),
    ),
  );

  List<int> scheduledIds() => verify(
    () => plugin.zonedSchedule(
      id: captureAny(named: 'id'),
      title: any(named: 'title'),
      body: any(named: 'body'),
      scheduledDate: any(named: 'scheduledDate'),
      notificationDetails: any(named: 'notificationDetails'),
      payload: any(named: 'payload'),
      androidScheduleMode: any(named: 'androidScheduleMode'),
    ),
  ).captured.cast<int>();

  PriceAlertScheduler scheduler({Map<String, Object?>? on}) =>
      PriceAlertScheduler(
        notifications: LocalNotification(MemoryPreferences(), plugin),
        preferences: MemoryPreferences(initial: on),
      );

  test('books nothing until something is switched on', () async {
    final it = scheduler();
    await it.reschedule(prices: day(['0.30', '0.05']), l10n: l10n, now: before);

    expectNothingScheduled();
    // Still cleared, so switching an alert off takes effect on the next fetch
    // rather than leaving a booking nobody can reach.
    verify(() => plugin.cancel(id: any(named: 'id'))).called(3);
  });

  test('books the kinds that are on and no others', () async {
    final it = scheduler(on: {'alertCheapestHour': true});
    await it.reschedule(
      prices: day(['0.30', '0.02', '0.40', '0.10', '0.10', '0.40']),
      l10n: l10n,
      now: before,
    );

    expect(scheduledIds(), [9001]);
  });

  test('cancels before booking, so a refresh replaces', () async {
    final it = scheduler(on: {'alertCheapestHour': true});
    final prices = day(['0.30', '0.05', '0.30']);

    await it.reschedule(prices: prices, l10n: l10n, now: before);
    await it.reschedule(prices: prices, l10n: l10n, now: before);

    // The day is re-fetched on every resume. Fixed ids plus a clear first is
    // what stops the same alert stacking up six deep.
    final ids = scheduledIds();
    expect(ids, hasLength(2));
    expect(ids[0], ids[1]);
    verify(() => plugin.cancel(id: any(named: 'id'))).called(6);
  });

  test('books nothing for a day that is already over', () async {
    final it = scheduler(on: {'alertCheapestHour': true});
    await it.reschedule(
      prices: day(['0.30', '0.05']),
      l10n: l10n,
      now: DateTime.utc(2026, 8, 3),
    );

    expectNothingScheduled();
  });
}
