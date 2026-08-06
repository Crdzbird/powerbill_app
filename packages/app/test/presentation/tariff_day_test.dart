@TestOn('vm')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  /// A day deliberately unlike whatever date this machine thinks it is, so a
  /// passing assertion can only mean the device clock was not consulted.
  const publishedDay = '2019-11-07';

  group('currentTariffDay', () {
    test(
      'takes the day from the interval covering now, not the device',
      () async {
        harness = RepositoryHarness();
        final now = DateTime.now();
        await harness.seed(
          intervalsFrom(
            ['0.10', '0.10'],
            // Straddles this instant, but declares a completely different
            // tariff day — exactly the shape of the bug being fixed.
            from: now.subtract(const Duration(minutes: 30)),
            localDate: publishedDay,
          ),
        );

        final day = await harness.repository.currentTariffDay(now: now);

        expect(day, publishedDay);
        expect(day, isNot(now.asLocalDate));
        // Answered from the cache; nothing left the device.
        expect(harness.adapter.requested, isEmpty);
      },
    );

    test('asks the API when no cached interval covers now', () async {
      harness = RepositoryHarness({
        '/api/prices/current': (
          200,
          envelope({
            'id': 1,
            'starts_at': '2019-11-07T12:00:00+01:00',
            'ends_at': '2019-11-07T13:00:00+01:00',
            'amount': '0.20669',
            'source': 'ree_pvpc',
            'local_date': publishedDay,
            'local_start_time': '12:00',
            'local_end_time': '13:00',
            'hour_label': '12-13h',
          }),
        ),
      });

      final day = await harness.repository.currentTariffDay();

      expect(day, publishedDay);
      expect(harness.adapter.requested, contains('/api/prices/current'));
    });

    test(
      'caches what the API returned, so the next call needs no network',
      () async {
        final coveringNow = DateTime.now().subtract(
          const Duration(minutes: 30),
        );
        harness = RepositoryHarness({
          '/api/prices/current': (
            200,
            envelope({
              'id': 1,
              'starts_at': coveringNow.toUtc().toIso8601String(),
              'ends_at': coveringNow
                  .add(const Duration(hours: 1))
                  .toUtc()
                  .toIso8601String(),
              'amount': '0.20669',
              'source': 'ree_pvpc',
              'local_date': publishedDay,
              'local_start_time': '12:00',
              'local_end_time': '13:00',
              'hour_label': '12-13h',
            }),
          ),
        });

        expect(await harness.repository.currentTariffDay(), publishedDay);
        harness.adapter.requested.clear();

        // Second call is served by the row the first one cached.
        expect(await harness.repository.currentTariffDay(), publishedDay);
        expect(harness.adapter.requested, isEmpty);
      },
    );

    test('falls back to the device date only when nothing is known', () async {
      // Empty cache, and /api/prices/current answers 404 — nothing ingested.
      harness = RepositoryHarness({
        '/api/prices/current': (
          404,
          {
            'error': {
              'code': 'not_found',
              'message': 'no interval covers now',
            },
          },
        ),
      });
      final now = DateTime(2026, 8, 2, 13);

      final day = await harness.repository.currentTariffDay(now: now);

      // Documented floor: right for users in Spain, and what the app did
      // before this method existed.
      expect(day, '2026-08-02');
    });

    test('survives an offline API without throwing', () async {
      harness = RepositoryHarness();
      final now = DateTime(2026, 8, 2, 13);

      expect(await harness.repository.currentTariffDay(now: now), '2026-08-02');
    });

    test('an interval that ended is not treated as covering now', () async {
      harness = RepositoryHarness();
      final now = DateTime.now();
      await harness.seed(
        intervalsFrom(
          ['0.10'],
          // Finished two hours ago.
          from: now.subtract(const Duration(hours: 3)),
          localDate: publishedDay,
        ),
      );

      // No covering row, no API stub, so it degrades to the device date
      // rather than reporting a stale day as current.
      expect(
        await harness.repository.currentTariffDay(now: now),
        now.asLocalDate,
      );
    });
  });
}
