@TestOn('vm')
library;

import 'package:app/background/price_alert_gate.dart';
import 'package:app/background/price_alert_scheduler.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:mocktail/mocktail.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../helpers/repository_harness.dart';

class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin {}

/// The tariff day the seeded rows declare.
///
/// Independent of the instants they carry, exactly as the API sends them: the
/// rows below are anchored to the real clock so the planner has a future to
/// find, while the day they belong to is just a label to query them back by.
const day = '2026-08-11';

void main() {
  late _MockPlugin plugin;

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

  /// Prices for the rest of today, cheapest two hours out.
  ///
  /// Anchored to the real clock rather than a fixed date because the gate
  /// books through the scheduler's own `DateTime.now()`, and a day in 2026
  /// would be entirely in the past by the time anything ran.
  List<PowerbillEntity> restOfToday() {
    final now = DateTime.now().toUtc();
    final hour = DateTime.utc(now.year, now.month, now.day, now.hour);
    return intervalsFrom(
      ['0.30', '0.05', '0.30'],
      from: hour.add(const Duration(hours: 1)),
      localDate: day,
    );
  }

  Widget tree(
    RepositoryHarness harness,
    PowerbillCubit powerbills, {
    required bool on,
  }) {
    final scheduler = PriceAlertScheduler(
      notifications: LocalNotification(MemoryPreferences(), plugin),
      preferences: MemoryPreferences(
        initial: on ? {'alertCheapestHour': true} : null,
      ),
    );
    return MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: MultiBlocProvider(
        providers: [
          BlocProvider<PowerbillCubit>.value(value: powerbills),
          BlocProvider(
            create: (_) => PriceAlertsCubit(scheduler, harness.repository),
          ),
        ],
        child: const PriceAlertGate(child: SizedBox.shrink()),
      ),
    );
  }

  testWidgets('books the day the dashboard just loaded', (tester) async {
    late RepositoryHarness harness;
    late PowerbillCubit powerbills;
    await tester.runAsync(() async {
      harness = RepositoryHarness();
      await harness.seed(restOfToday());
      powerbills = PowerbillCubit(harness.repository);
    });
    addTearDown(() => tester.runAsync(harness.close));

    await tester.pumpWidget(tree(harness, powerbills, on: true));
    await tester.pump();

    // Nothing has landed yet, so nothing is booked. This is the case the
    // Settings switches hit while the dashboard is still loading.
    verifyNever(() => plugin.pendingNotificationRequests());

    await tester.runAsync(() => powerbills.localPowerbills(day));
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));

    // The cheapest hour, an hour out. Nothing in Settings was touched: the
    // day landing is what booked it, which is the difference between an alert
    // that works once and one that works every day.
    expect(scheduledIds(), [9001]);
  });

  testWidgets('books a day that was already loaded when it was built', (
    tester,
  ) async {
    late RepositoryHarness harness;
    late PowerbillCubit powerbills;
    await tester.runAsync(() async {
      harness = RepositoryHarness();
      await harness.seed(restOfToday());
      powerbills = PowerbillCubit(harness.repository);
      // Loaded before the gate exists, so the listener never sees the change.
      // A cached day emits fast enough for this to be the ordinary case.
      await powerbills.localPowerbills(day);
    });
    addTearDown(() => tester.runAsync(harness.close));

    await tester.pumpWidget(tree(harness, powerbills, on: true));
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));

    expect(scheduledIds(), [9001]);
  });

  testWidgets('does not go back to the OS when only the hour moved on', (
    tester,
  ) async {
    late RepositoryHarness harness;
    late PowerbillCubit powerbills;
    await tester.runAsync(() async {
      harness = RepositoryHarness();
      await harness.seed(restOfToday());
      powerbills = PowerbillCubit(harness.repository);
      await powerbills.localPowerbills(day);
    });
    addTearDown(() => tester.runAsync(harness.close));

    await tester.pumpWidget(tree(harness, powerbills, on: true));
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    clearInteractions(plugin);

    // The dashboard re-emits the same day on every tick to move the "now"
    // marker. Reconciling once a minute to conclude nothing changed is work
    // for nothing.
    await tester.runAsync(
      () => powerbills.checkCurrentTariff(
        DateTime.now().toUtc().add(const Duration(hours: 1, minutes: 30)),
      ),
    );
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));

    verifyNever(() => plugin.pendingNotificationRequests());
  });

  testWidgets('books nothing when no alert is switched on', (tester) async {
    late RepositoryHarness harness;
    late PowerbillCubit powerbills;
    await tester.runAsync(() async {
      harness = RepositoryHarness();
      await harness.seed(restOfToday());
      powerbills = PowerbillCubit(harness.repository);
      await powerbills.localPowerbills(day);
    });
    addTearDown(() => tester.runAsync(harness.close));

    await tester.pumpWidget(tree(harness, powerbills, on: false));
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));

    verifyNever(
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
  });
}
