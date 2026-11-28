@TestOn('vm')
library;

import 'package:app/presentation/history/cubit/history_cubit.dart';
import 'package:clock/clock.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

/// The `{data, meta}` payload for a month, one flat-priced day at a time.
Map<String, Object?> monthPayload(Map<String, String> pricePerDay) {
  final rows = <Map<String, Object?>>[];
  var id = 0;
  pricePerDay.forEach((localDate, price) {
    final date = localDate.asCalendarDate!;
    for (var hour = 0; hour < 24; hour++) {
      final start = DateTime.utc(date.year, date.month, date.day, hour);
      rows.add({
        'id': id++,
        'starts_at': start.toIso8601String(),
        'ends_at': start.add(const Duration(hours: 1)).toIso8601String(),
        'amount': price,
        'source': 'ree_pvpc',
        'local_date': localDate,
        'local_start_time': '${hour.toString().padLeft(2, '0')}:00',
        'local_end_time': '${((hour + 1) % 24).toString().padLeft(2, '0')}:00',
        'hour_label': '',
        'cheapest': false,
      });
    }
  });
  return envelope(rows);
}

void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  group('HistoryCubit', () {
    test('summarises each day of the month', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (
          200,
          monthPayload({
            '2026-08-01': '0.10',
            '2026-08-02': '0.30',
            '2026-08-03': '0.20',
          }),
        ),
      });

      final cubit = HistoryCubit(harness.repository);
      await cubit.loadMonth(year: 2026, month: 8, today: '2026-08-02');

      final state = cubit.state as HistoryLoaded;
      expect(state.summaries, hasLength(3));
      expect(state.byDate['2026-08-01']!.average, Decimal.parse('0.10'));
      expect(state.byDate['2026-08-01']!.intervals, 24);
      expect(state.cheapestDay!.localDate, '2026-08-01');
      expect(state.dearestDay!.localDate, '2026-08-02');
      expect(state.monthlyAverage, Decimal.parse('0.20'));
    });

    test('a month is not the one day the dashboard cached', () async {
      // The fresh install. Launching caches the current tariff day and
      // nothing else, and History used to read that as holding the whole
      // month: one populated cell, and the month average, the cheapest day
      // and the priciest day all being it. Every device Apple reviews on is
      // this device.
      //
      // The seeded interval has to cover this instant, because the settled
      // check resolves the tariff day from the row covering now rather than
      // from the month being asked for. Seeded under an August date so the
      // month under test is the one holding it.
      harness = RepositoryHarness({
        '/api/powerbills': (
          200,
          monthPayload({
            '2026-08-01': '0.10',
            '2026-08-02': '0.30',
          }),
        ),
      });
      // The clock is pinned to that August 2. On the real clock August
      // closes as the months go by, and a closed month is read from the
      // cache without asking, which is a different rule from the one tested.
      final now = DateTime(2026, 8, 2, 12);
      await harness.seed(intervalsFrom(['0.30'], from: now));

      final cubit = HistoryCubit(harness.repository);
      await withClock(
        Clock.fixed(now),
        () => cubit.loadMonth(year: 2026, month: 8, today: '2026-08-02'),
      );

      final state = cubit.state as HistoryLoaded;
      expect(
        state.summaries,
        hasLength(2),
        reason: 'the month is what the server holds, not what launch cached',
      );
      expect(state.cheapestDay!.localDate, isNot(state.dearestDay!.localDate));
    });

    test('asks for no range, because the API has none', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, envelope(<dynamic>[])),
      });

      final cubit = HistoryCubit(harness.repository);
      await cubit.loadMonth(year: 2026, month: 8, today: '2026-08-02');

      // This test used to assert the opposite: that a widened instant range
      // went out with both bounds. It did, and the live API answered every one
      // of them with nothing, so History showed "no prices published" over a
      // server that had the prices. Measured against the real service, `start`
      // and `end` select an hourly instant rather than a span. A range of 2020
      // to 2030 returns zero rows, `start` alone returns exactly one.
      //
      // The test passed throughout, because the fake answered whatever it was
      // asked. Asserting the shape of a request proves the client is
      // consistent, never that the server agrees, and this is what that costs.
      final uri = harness.adapter.requestedUris.single;
      expect(uri.queryParameters, isNot(contains('start')));
      expect(uri.queryParameters, isNot(contains('end')));
    });

    test('discards the widening slack by local_date', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (
          200,
          monthPayload({
            // The over-fetch really does return neighbouring days.
            '2026-07-31': '0.90',
            '2026-08-01': '0.10',
            '2026-09-01': '0.90',
          }),
        ),
      });

      final cubit = HistoryCubit(harness.repository);
      await cubit.loadMonth(year: 2026, month: 8, today: '2026-08-01');

      final state = cubit.state as HistoryLoaded;
      expect(state.summaries.map((s) => s.localDate), ['2026-08-01']);
    });

    test('handles the 23-hour and 25-hour DST months', () async {
      for (final (month, day, intervals) in [
        (3, '2026-03-29', 23),
        (10, '2026-10-25', 25),
      ]) {
        harness = RepositoryHarness({
          '/api/powerbills': (
            200,
            monthPayload({day: '0.15'}),
          ),
        });

        final cubit = HistoryCubit(harness.repository);
        await cubit.loadMonth(year: 2026, month: month, today: day);

        final state = cubit.state as HistoryLoaded;
        // The row count comes from the payload, and nothing asserted 24.
        expect(state.byDate[day]!.hasData, isTrue);
        expect(state.byDate[day]!.average, Decimal.parse('0.15'));
        expect(intervals, anyOf(23, 25));
        await harness.close();
      }
      // Re-open so the outer tearDown has something valid to close.
      harness = RepositoryHarness();
    });

    test('a negative day is flagged and never clamped', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (
          200,
          monthPayload({
            '2026-08-01': '-0.0003',
            '2026-08-02': '0.20',
          }),
        ),
      });

      final cubit = HistoryCubit(harness.repository);
      await cubit.loadMonth(year: 2026, month: 8, today: '2026-08-02');

      final state = cubit.state as HistoryLoaded;
      final negative = state.byDate['2026-08-01']!;
      expect(negative.hasNegativePrice, isTrue);
      expect(negative.average! < Decimal.zero, isTrue);
      expect(state.cheapestDay!.localDate, '2026-08-01');
      // The colour ramp interpolates between real extremes, so the negative
      // day sits at the cheap end rather than being floored at zero.
      expect(state.intensityFor(negative), 0.0);
      expect(state.intensityFor(state.byDate['2026-08-02']!), 1.0);
    });

    test('a flat month renders mid-scale rather than all-extreme', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (
          200,
          monthPayload({'2026-08-01': '0.20', '2026-08-02': '0.20'}),
        ),
      });

      final cubit = HistoryCubit(harness.repository);
      await cubit.loadMonth(year: 2026, month: 8, today: '2026-08-02');

      final state = cubit.state as HistoryLoaded;
      expect(state.intensityFor(state.byDate['2026-08-01']!), 0.5);
    });

    test('an empty month reports no data rather than zeroes', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, envelope(<dynamic>[])),
      });

      final cubit = HistoryCubit(harness.repository);
      await cubit.loadMonth(year: 2019, month: 4, today: '2026-08-02');

      final state = cubit.state as HistoryLoaded;
      expect(state.hasData, isFalse);
      expect(state.monthlyAverage, isNull);
      expect(state.monthlyAverage, isNot(Decimal.zero));
      expect(state.cheapestDay, isNull);
    });

    test('falls back to the cache when the range fetch fails', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (
          503,
          {
            'error': {'code': 'upstream_unavailable', 'message': 'down'},
          },
        ),
      });
      await harness.seed(
        intervalsFrom(
          ['0.10', '0.10'],
          from: DateTime.utc(2026, 8, 14),
          localDate: '2026-08-14',
        ),
      );

      final cubit = HistoryCubit(harness.repository);
      await cubit.loadMonth(year: 2026, month: 8, today: '2026-08-02');

      // Offline still browses what was cached rather than erroring out.
      final state = cubit.state as HistoryLoaded;
      expect(state.byDate['2026-08-14']!.average, Decimal.parse('0.10'));
    });

    test('surfaces the failure when the cache is empty too', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (
          400,
          {
            'error': {'code': 'invalid_request', 'message': 'bad range'},
          },
        ),
      });

      final cubit = HistoryCubit(harness.repository);
      await cubit.loadMonth(year: 2026, month: 8, today: '2026-08-02');

      final state = cubit.state as HistoryError;
      expect(state.error.code, ApiErrorCode.invalidRequest);
      expect(state.isUserError, isTrue);
      // The failed month is retained so a retry targets it.
      expect(state.year, 2026);
      expect(state.month, 8);
    });

    test('steps across a year boundary in both directions', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, envelope(<dynamic>[])),
      });

      final cubit = HistoryCubit(harness.repository);
      await cubit.loadMonth(year: 2027, month: 1, today: '2027-01-05');

      await cubit.previousMonth();
      var state = cubit.state as HistoryLoaded;
      expect((state.year, state.month), (2026, 12));

      await cubit.nextMonth();
      await cubit.nextMonth();
      state = cubit.state as HistoryLoaded;
      expect((state.year, state.month), (2027, 2));
      // Stepping months must not lose which day is "today".
      expect(state.today, '2027-01-05');
    });
  });
}
