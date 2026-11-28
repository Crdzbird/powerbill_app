@TestOn('vm')
library;

import 'package:app/background/price_alert_scheduler.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:app/presentation/settings/widgets/alerts/price_alerts_tiles.dart';
import 'package:app/presentation/settings/widgets/alerts/threshold_stepper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../helpers/repository_harness.dart';

class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin {}

/// The tariff day the seeded rows declare.
const day = '2026-08-11';

/// Settings is a route pushed *over* the dashboard, so nothing the dashboard
/// provides is above it.
///
/// This is what these tests are for. The switch used to read `PowerbillCubit`
/// for the day's prices, which threw `ProviderNotFoundException` on every tap:
/// the switch had never booked anything, and nothing said so, because the
/// exception was swallowed by the gesture handler. So the tree here has no
/// dashboard in it, deliberately.
void main() {
  late _MockPlugin plugin;
  late RepositoryHarness harness;

  setUp(() {
    plugin = _MockPlugin();
    registerFallbackValue(const NotificationDetails());
    registerFallbackValue(AndroidScheduleMode.exact);
    tzdata.initializeTimeZones();
    registerFallbackValue(tz.TZDateTime.utc(2026));
    registerFallbackValue(const InitializationSettings());
    when(
      () => plugin.initialize(settings: any(named: 'settings')),
    ).thenAnswer((_) async => true);
    when(
      () => plugin.pendingNotificationRequests(),
    ).thenAnswer((_) async => []);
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

  tearDown(() => harness.close());

  /// Taps the threshold switch and lets the database read behind it finish.
  ///
  /// `runAsync` because the read is real: the cubit goes to drift for the day,
  /// and a widget test's fake clock never lets that resolve on its own.
  Future<void> tapAndSettle(
    WidgetTester tester, {
    String label = 'Below your price',
  }) async {
    await tester.tap(find.text(label));
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    // An empty cache sends the day lookup to the network, and Dio arms a timer
    // under the test's own clock. Left unfired, the test ends with it pending
    // and fails on that rather than on what it is checking.
    await tester.pump(const Duration(seconds: 1));
  }

  SwitchListTile switchFor(String label) =>
      find.widgetWithText(SwitchListTile, label).evaluate().single.widget
          as SwitchListTile;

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

  /// Today from this hour on, cheapest an hour out.
  ///
  /// Anchored to the current hour rather than to a fixed date, and starting at
  /// the hour rather than after it: the cubit asks the repository which tariff
  /// day it is, and that is answered by the cached interval covering *now*. A
  /// day that starts an hour from now covers nothing, and the repository falls
  /// through to the network and then to the device's date, which is not this
  /// one.
  List<PowerbillEntity> restOfToday() {
    final now = DateTime.now().toUtc();
    return intervalsFrom(
      ['0.30', '0.05', '0.30'],
      from: DateTime.utc(now.year, now.month, now.day, now.hour),
      localDate: day,
    );
  }

  Future<void> pumpTiles(WidgetTester tester, {bool cached = true}) async {
    late PriceAlertsCubit alerts;
    await tester.runAsync(() async {
      harness = RepositoryHarness();
      if (cached) await harness.seed(restOfToday());
      alerts = PriceAlertsCubit(
        PriceAlertScheduler(
          notifications: LocalNotification(MemoryPreferences(), plugin),
          preferences: MemoryPreferences(),
        ),
        harness.repository,
      );
    });

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: BlocProvider.value(
            value: alerts,
            child: const PriceAlertsTiles(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('switching one on books it, with no dashboard above', (
    tester,
  ) async {
    await pumpTiles(tester);

    await tapAndSettle(tester);

    expect(scheduledIds(), [9004]);
    expect(switchFor('Below your price').value, isTrue);
  });

  testWidgets('a pushed alert books nothing; its topic follows the switch', (
    tester,
  ) async {
    await pumpTiles(tester);

    await tapAndSettle(tester, label: 'Cheapest hour');

    expectNothingScheduled();
    expect(switchFor('Cheapest hour').value, isTrue);
  });

  testWidgets('an empty cache leaves the switch on and books nothing', (
    tester,
  ) async {
    // The day has not been fetched yet. The switch still records what was
    // asked for; the next day to land is what books it.
    await pumpTiles(tester, cached: false);

    await tapAndSettle(tester);

    expectNothingScheduled();
    expect(switchFor('Below your price').value, isTrue);
  });

  testWidgets('the chosen price appears only under its own switch', (
    tester,
  ) async {
    await pumpTiles(tester);

    // Nothing is on, so there is nothing waiting for a price and no reason to
    // show one.
    expect(find.byType(ThresholdStepper), findsNothing);

    await tester.tap(find.text('Below your price'));
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(ThresholdStepper), findsOneWidget);
    // The figure it starts at, tax included, as the dashboard would print it.
    expect(find.textContaining('0.15000'), findsOneWidget);
  });

  testWidgets('a step moves the figure and rebooks the day', (tester) async {
    await pumpTiles(tester);
    await tester.tap(find.text('Below your price'));
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await tester.pump(const Duration(seconds: 1));

    await tester.tap(find.byTooltip('Raise the price'));
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await tester.pump(const Duration(seconds: 1));

    expect(find.textContaining('0.16000'), findsOneWidget);
    // The seeded day has a 0.05 hour ahead, which is under 0.16 taxed either
    // way, so the alert is booked and the step is what rebooked it.
    expect(scheduledIds(), contains(9004));
  });
}
