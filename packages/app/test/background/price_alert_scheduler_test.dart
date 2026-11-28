import 'package:app/background/price_alert_booking.dart';
import 'package:app/background/price_alert_scheduler.dart';
import 'package:app/background/price_alert_threshold.dart';
import 'package:decimal/decimal.dart';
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

/// Stands in for the platform side, which is where a refusal comes from.
class _MockAndroid extends Mock
    implements AndroidFlutterLocalNotificationsPlugin {}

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
        amountWithTax: '',
        amountWithTaxLabel: '',
        localDate: '2026-08-02',
        localStartTime: '00:00',
        localEndTime: '01:00',
        hourLabel: '',
        periodLabel: '',
        labelLanguage: '',
        cheapest: false,
      ),
  ];
}

void main() {
  final before = DateTime.utc(2026, 8, 1, 21);
  late AppLocalizations l10n;
  late _MockPlugin plugin;

  /// What the OS has booked, as `pendingNotificationRequests` would report it.
  ///
  /// Booking adds to this and cancelling removes from it, so a second
  /// reschedule sees what the first one left behind. A mock that always
  /// reported an empty list would make every reconciliation test vacuous.
  late List<PendingNotificationRequest> booked;

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  setUp(() {
    plugin = _MockPlugin();
    booked = [];
    registerFallbackValue(const NotificationDetails());
    registerFallbackValue(AndroidScheduleMode.exact);
    tzdata.initializeTimeZones();
    registerFallbackValue(tz.TZDateTime.utc(2026));
    registerFallbackValue(const InitializationSettings());
    // The real `LocalNotification` initialises the plugin and asks the OS
    // before it books anything, which on iOS is the difference between an
    // alert arriving and one being dropped without an error.
    when(
      () => plugin.initialize(settings: any(named: 'settings')),
    ).thenAnswer((_) async => true);
    when(
      () => plugin.pendingNotificationRequests(),
    ).thenAnswer((_) async => [...booked]);
    when(() => plugin.cancel(id: any(named: 'id'))).thenAnswer((call) async {
      booked.removeWhere((it) => it.id == call.namedArguments[#id]);
    });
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
    ).thenAnswer((call) async {
      booked.add(
        PendingNotificationRequest(
          call.namedArguments[#id] as int,
          call.namedArguments[#title] as String?,
          call.namedArguments[#body] as String?,
          call.namedArguments[#payload] as String?,
        ),
      );
    });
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

  List<Object?> scheduled(Symbol argument) => verify(
    () => plugin.zonedSchedule(
      id: argument == #id ? captureAny(named: 'id') : any(named: 'id'),
      title: any(named: 'title'),
      body: any(named: 'body'),
      scheduledDate: any(named: 'scheduledDate'),
      notificationDetails: any(named: 'notificationDetails'),
      payload: argument == #payload
          ? captureAny(named: 'payload')
          : any(named: 'payload'),
      androidScheduleMode: any(named: 'androidScheduleMode'),
    ),
  ).captured;

  List<int> scheduledIds() => scheduled(#id).cast<int>();

  PriceAlertScheduler scheduler({PreferencesDataSource? preferences}) =>
      PriceAlertScheduler(
        notifications: LocalNotification(MemoryPreferences(), plugin),
        preferences: preferences ?? MemoryPreferences(),
      );

  PriceAlertScheduler schedulerWith(Map<String, Object?> on) =>
      scheduler(preferences: MemoryPreferences(initial: on));

  test('books nothing until something is switched on', () async {
    final it = scheduler();
    await it.reschedule(prices: day(['0.30', '0.05']), l10n: l10n, now: before);

    expectNothingScheduled();
    verifyNever(() => plugin.cancel(id: any(named: 'id')));
  });

  test('books only the threshold kind, since the rest are pushed', () async {
    final it = schedulerWith({
      'alertCheapestHour': true,
      'alertCheapestWindow': true,
      'alertPriceSpike': true,
      'alertBelowThreshold': true,
    });
    await it.reschedule(
      prices: day(['0.30', '0.02', '0.40', '0.10', '0.10', '0.40']),
      l10n: l10n,
      now: before,
    );

    expect(scheduledIds(), [9004]);
  });

  test('cancels what an older build booked for a pushed kind', () async {
    booked.add(
      const PendingNotificationRequest(
        9001,
        'a',
        'b',
        'cheapestHour|2026-08-01T23:00:00.000Z|2026-08-02',
      ),
    );
    final it = schedulerWith({'alertCheapestHour': true});

    await it.reschedule(
      prices: day(['0.30', '0.05', '0.30']),
      l10n: l10n,
      now: before,
    );

    verify(() => plugin.cancel(id: 9001)).called(1);
    expectNothingScheduled();
  });

  test('posts on its own channel, or the quiet one in quiet hours', () async {
    final local = DateTime.utc(2026, 8, 1, 23).toLocal();
    final start = local.hour * 60 + local.minute;
    for (final (quiet, channel) in [
      (false, 'alerts_below_price'),
      (true, 'alerts_quiet'),
    ]) {
      booked.clear();
      clearInteractions(plugin);
      await schedulerWith({
        'alertBelowThreshold': true,
        'quiet_hours_enabled': quiet,
        'quiet_hours_start': start,
        'quiet_hours_end': (start + 60) % (24 * 60),
      }).reschedule(
        prices: day(['0.30', '0.05', '0.30']),
        l10n: l10n,
        now: before,
      );
      final details =
          verify(
                () => plugin.zonedSchedule(
                  id: any(named: 'id'),
                  title: any(named: 'title'),
                  body: any(named: 'body'),
                  scheduledDate: any(named: 'scheduledDate'),
                  notificationDetails: captureAny(named: 'notificationDetails'),
                  payload: any(named: 'payload'),
                  androidScheduleMode: any(named: 'androidScheduleMode'),
                ),
              ).captured.single
              as NotificationDetails;
      expect(details.android?.channelId, channel);
      expect(details.iOS?.categoryIdentifier, 'alerts_below_price');
    }
  });

  test('writes the kind, the instant and the day it planned from', () async {
    final it = schedulerWith({'alertBelowThreshold': true});
    await it.reschedule(
      prices: day(['0.30', '0.05', '0.30']),
      l10n: l10n,
      now: before,
    );

    final payload = scheduled(#payload).single as String?;
    final parsed = PriceAlertBooking.parse(payload);
    expect(parsed?.kind, PriceAlertKind.belowThreshold);
    expect(parsed?.at, DateTime.utc(2026, 8, 1, 23));
    expect(parsed?.localDate, '2026-08-02');
  });

  test('leaves a booking that has not moved where it is', () async {
    final it = schedulerWith({'alertBelowThreshold': true});
    final prices = day(['0.30', '0.05', '0.30']);

    await it.reschedule(prices: prices, l10n: l10n, now: before);
    await it.reschedule(prices: prices, l10n: l10n, now: before);

    // The day is re-fetched on every resume and every pull to refresh.
    // Cancelling and rebooking an identical notification each time is churn
    // that can only lose one.
    expect(scheduledIds(), [9004]);
    verifyNever(() => plugin.cancel(id: any(named: 'id')));
  });

  test('cancels and rebooks the one that moved', () async {
    final it = schedulerWith({'alertBelowThreshold': true});

    await it.reschedule(
      prices: day(['0.30', '0.05', '0.30']),
      l10n: l10n,
      now: before,
    );
    await it.reschedule(
      prices: day(['0.30', '0.40', '0.05']),
      l10n: l10n,
      now: before,
    );

    expect(scheduledIds(), [9004, 9004]);
    verify(() => plugin.cancel(id: 9004)).called(1);
  });

  test('an empty day changes nothing', () async {
    final it = schedulerWith({'alertBelowThreshold': true});
    await it.reschedule(
      prices: day(['0.30', '0.05', '0.30']),
      l10n: l10n,
      now: before,
    );
    clearInteractions(plugin);

    // What the Settings switches pass while the dashboard is loading or
    // errored. Not knowing is not a decision to have no alerts, and the
    // booking made a minute ago is still the right one.
    await it.reschedule(prices: const [], l10n: l10n, now: before);

    expectNothingScheduled();
    verifyNever(() => plugin.cancel(id: any(named: 'id')));
    expect(booked.map((it) => it.id), [9004]);
  });

  test('switching a kind off cancels what it had booked', () async {
    final preferences = MemoryPreferences(
      initial: {'alertBelowThreshold': true},
    );
    final it = scheduler(preferences: preferences);
    final prices = day(['0.30', '0.05', '0.30']);

    await it.reschedule(prices: prices, l10n: l10n, now: before);
    await it.setOn(PriceAlertKind.belowThreshold, enabled: false);
    await it.reschedule(prices: prices, l10n: l10n, now: before);

    verify(() => plugin.cancel(id: 9004)).called(1);
    expect(booked, isEmpty);
  });

  test('replaces a booking it cannot read', () async {
    // No payload, so nothing says when it fires. An earlier build wrote these,
    // and trusting one would mean keeping a notification that may be for
    // yesterday's cheapest hour.
    booked.add(const PendingNotificationRequest(9004, 'a', 'b', null));
    final it = schedulerWith({'alertBelowThreshold': true});

    await it.reschedule(
      prices: day(['0.30', '0.05', '0.30']),
      l10n: l10n,
      now: before,
    );

    verify(() => plugin.cancel(id: 9004)).called(1);
    expect(scheduledIds(), [9004]);
  });

  test('leaves notifications that are not price alerts alone', () async {
    booked.add(const PendingNotificationRequest(42, 'a', 'b', null));
    final it = schedulerWith({'alertBelowThreshold': true});

    await it.reschedule(
      prices: day(['0.30', '0.05', '0.30']),
      l10n: l10n,
      now: before,
    );

    verifyNever(() => plugin.cancel(id: 42));
    expect(booked.map((it) => it.id), containsAll([42, 9004]));
  });

  test('books nothing the OS has refused to deliver', () async {
    final android = _MockAndroid();
    when(android.requestNotificationsPermission).thenAnswer((_) async => false);
    when(
      plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >,
    ).thenReturn(android);
    final it = schedulerWith({'alertBelowThreshold': true});

    await it.reschedule(
      prices: day(['0.30', '0.05', '0.30']),
      l10n: l10n,
      now: before,
    );

    // Booking into a refusal is not harmless: iOS drops it and reports
    // nothing, so the switch would read as on for an alert that can never
    // arrive.
    expectNothingScheduled();
  });

  test(
    'asks before booking, and only when there is something to book',
    () async {
      final it = schedulerWith({'alertBelowThreshold': true});

      // Nothing to book, so nothing to ask about. Prompting on a day whose
      // alerts are all past would be an interruption with nothing behind it.
      await it.reschedule(
        prices: day(['0.30', '0.05']),
        l10n: l10n,
        now: DateTime.utc(2026, 8, 3),
      );
      verifyNever(() => plugin.initialize(settings: any(named: 'settings')));

      await it.reschedule(
        prices: day(['0.30', '0.05', '0.30']),
        l10n: l10n,
        now: before,
      );
      verify(
        () => plugin.initialize(settings: any(named: 'settings')),
      ).called(1);
    },
  );

  test('books nothing for a day that is already over', () async {
    final it = schedulerWith({'alertBelowThreshold': true});
    await it.reschedule(
      prices: day(['0.30', '0.05']),
      l10n: l10n,
      now: DateTime.utc(2026, 8, 3),
    );

    expectNothingScheduled();
  });

  test('cancels yesterday when today has nothing to book', () async {
    final it = schedulerWith({'alertBelowThreshold': true});
    await it.reschedule(prices: day(['0.30', '0.05']), l10n: l10n, now: before);
    clearInteractions(plugin);

    // The prices are there, so this is a decision rather than an absence: the
    // day is over and its alert has to go, or it fires again tomorrow.
    await it.reschedule(
      prices: day(['0.30', '0.05']),
      l10n: l10n,
      now: DateTime.utc(2026, 8, 3),
    );

    verify(() => plugin.cancel(id: 9004)).called(1);
    expectNothingScheduled();
  });

  group('the price somebody chose', () {
    test('books under its own id, leaving the other three alone', () async {
      // 0.10 is under the 0.15 the threshold starts at, once tax comes off.
      final it = schedulerWith({'alertBelowThreshold': true});
      await it.reschedule(
        prices: day(['0.30', '0.10', '0.30']),
        l10n: l10n,
        now: before,
      );

      expect(scheduledIds(), [9004]);
    });

    test('the figure is read as taxed, not as published', () async {
      // 0.242 with tax is exactly 0.20 without it, so a 0.20 hour is at the
      // limit and counts. Read as though it were untaxed, 0.20 would be well
      // over 0.242 and nothing would ever be booked.
      final it = schedulerWith({
        'alertBelowThreshold': true,
        'alertThresholdPrice': '0.242',
      });
      await it.reschedule(
        prices: day(['0.30', '0.20', '0.30']),
        l10n: l10n,
        now: before,
      );

      expect(scheduledIds(), [9004]);
    });

    test('a day that never reaches it books nothing', () async {
      final it = schedulerWith({
        'alertBelowThreshold': true,
        'alertThresholdPrice': '0.10',
      });
      await it.reschedule(
        prices: day(['0.30', '0.20', '0.30']),
        l10n: l10n,
        now: before,
      );

      expectNothingScheduled();
    });

    test('switched off, a pushed kind books nothing either', () async {
      final it = schedulerWith({'alertCheapestHour': true});
      await it.reschedule(
        prices: day(['0.30', '0.01', '0.30']),
        l10n: l10n,
        now: before,
      );

      // 0.01 is under any threshold, so this proves the switch decides rather
      // than the price.
      expectNothingScheduled();
    });

    test('moving the figure rebooks rather than stacks', () async {
      final it = schedulerWith({
        'alertBelowThreshold': true,
        'alertThresholdPrice': '0.242',
      });
      final prices = day(['0.30', '0.20', '0.12', '0.30']);
      await it.reschedule(prices: prices, l10n: l10n, now: before);
      clearInteractions(plugin);

      // Tightened to 0.121 with tax, which is 0.10 without it. The 0.20 hour
      // no longer qualifies, so the alert moves to the 0.12 one.
      await it.setThreshold(Decimal.parse('0.1452'));
      await it.reschedule(prices: prices, l10n: l10n, now: before);

      verify(() => plugin.cancel(id: 9004)).called(1);
      // The payload rather than the id: `verify` consumes the calls it
      // matches, so the same booking cannot be asked about twice, and the
      // payload carries the kind as well as the moment.
      final booking = PriceAlertBooking.parse(
        scheduled(#payload).single as String?,
      );
      expect(booking?.kind, PriceAlertKind.belowThreshold);
      expect(booking?.at, prices[2].startsAt);
    });

    test('the figure is clamped to what the stepper offers', () async {
      final it = scheduler();

      await it.setThreshold(Decimal.parse('9.99'));

      expect(it.threshold, Decimal.parse('0.50'));
    });
  });
}
