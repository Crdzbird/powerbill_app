@TestOn('vm')
library;

import 'dart:async';

import 'package:app/background/weekly_digest.dart';
import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:app/presentation/best_hours/models/appliance_run.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:mocktail/mocktail.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin {}

/// 16 August 2026 is a Sunday.
DateTime sunday(int hour) => DateTime(2026, 8, 16, hour);

ApplianceRun run(String day, {String cost = '0.40'}) => ApplianceRun(
  name: '',
  preset: AppliancePreset.washingMachine,
  startsAt: DateTime.utc(2026, 8, 16, 3),
  cost: Decimal.parse(cost),
  saved: Decimal.parse('0.10'),
  localDate: day,
);

void main() {
  late AppLocalizations l10n;
  late _MockPlugin plugin;
  late List<String> shown;

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  setUp(() {
    plugin = _MockPlugin();
    shown = [];
    registerFallbackValue(const NotificationDetails());
    registerFallbackValue(const InitializationSettings());
    tzdata.initializeTimeZones();
    registerFallbackValue(tz.TZDateTime.utc(2026));
    when(
      () => plugin.initialize(settings: any(named: 'settings')),
    ).thenAnswer((_) async => true);
    when(
      () => plugin.show(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        notificationDetails: any(named: 'notificationDetails'),
        payload: any(named: 'payload'),
      ),
    ).thenAnswer((call) async {
      shown.add('${call.namedArguments[#body]}');
    });
  });

  (WeeklyDigest, PreferencesDataSource) digest({
    bool on = true,
    List<ApplianceRun> runs = const [],
  }) {
    final preferences = MemoryPreferences(
      initial: {
        if (on) 'alertWeekly': true,
        // Written directly rather than through addRun, so the fixture needs
        // no await and the digest reads exactly what a real log holds.
        if (runs.isNotEmpty)
          'applianceRuns': [for (final entry in runs) entry.toJson()],
      },
    );
    return (
      WeeklyDigest(LocalNotification(MemoryPreferences(), plugin), preferences),
      preferences,
    );
  }

  group('when it is due', () {
    test('a Sunday evening, once', () {
      final (it, preferences) = digest();

      expect(it.isDue(sunday(20)), isTrue);
      // Recorded after it goes out, so a Sunday spent opening the app does not
      // produce one notification per visit.
      unawaited(
        preferences.write<String>('weeklyDigestSent', value: '2026-08-16'),
      );
      expect(it.isDue(sunday(20)), isFalse);
    });

    test('not on a Sunday afternoon', () {
      expect(digest().$1.isDue(sunday(15)), isFalse);
    });

    test('not on any other day', () {
      // 17 August is the Monday after.
      expect(digest().$1.isDue(DateTime(2026, 8, 17, 21)), isFalse);
    });

    test('never when it is switched off', () {
      expect(digest(on: false).$1.isDue(sunday(21)), isFalse);
    });
  });

  group('what it says', () {
    test('nothing at all when nothing was run', () async {
      // A digest reading "0 runs" is an accusation, and the least interesting
      // thing it could say.
      await digest().$1.announce(today: '2026-08-16', l10n: l10n);

      expect(shown, isEmpty);
    });

    test('the week that just ended, not a rolling fortnight', () async {
      final (it, _) = digest(
        runs: [
          run('2026-08-16'),
          run('2026-08-11'),
          // Eight days back, so outside the window.
          run('2026-08-08', cost: '9.00'),
        ],
      );

      await it.announce(today: '2026-08-16', l10n: l10n);

      expect(shown.single, contains('2 runs'));
      expect(shown.single, contains('0.8'));
    });

    test('a streak is named only when there is one', () async {
      final (one, _) = digest(runs: [run('2026-08-16')]);
      await one.announce(today: '2026-08-16', l10n: l10n);
      expect(shown.single, isNot(contains('in a row')));

      shown.clear();
      final (two, _) = digest(
        runs: [run('2026-08-16'), run('2026-08-15'), run('2026-08-14')],
      );
      await two.announce(today: '2026-08-16', l10n: l10n);
      expect(shown.single, contains('3 days in a row'));
    });
  });

  test('is booked clear of the other alerts', () {
    expect(WeeklyDigest.id, isNot(inInclusiveRange(9001, 9004)));
    expect(WeeklyDigest.id, isNot(9101));
  });
}
