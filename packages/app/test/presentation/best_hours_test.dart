@TestOn('vm')
library;

import 'package:app/presentation/best_hours/cubit/best_hours_cubit.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

void main() {
  /// Local midnight on the tariff day, mirroring the `DateTime.now()` the
  /// cubit sees in production. Local rather than UTC because `asLocalDate`
  /// reads the value's own calendar fields — the same thing production does.
  final dayStart = DateTime(2026, 8, 2);

  late RepositoryHarness harness;

  tearDown(() => harness.close());

  group('BestHoursCubit', () {
    test('recommends the cheapest window for the selected load', () async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(
          ['0.30', '0.30', '0.05', '0.05', '0.30', '0.30'],
          from: dayStart,
        ),
      );

      final cubit = BestHoursCubit(harness.repository);
      await cubit.load(now: dayStart);

      final state = cubit.state as BestHoursLoaded;
      expect(state.best, isNotNull);
      // The pre-rendered wall clock, straight off the row.
      expect(state.best!.startLabel, '02:00');
      expect(state.best!.endLabel, '04:00');
      expect(state.best!.averagePrice, Decimal.parse('0.05'));
    });

    test('reaches for tomorrow when the evening has published it', () async {
      // The reviewer's install: opened late, cache holding today only, and
      // barely any of today left. Best hours used to answer "not enough
      // published hours left today, check back once tomorrow's prices
      // arrive" over prices the server already had, because it waited for
      // `EveningPrefetchGate` to have swept rather than asking itself.
      final lateEvening = DateTime(2026, 8, 2, 23);
      harness = RepositoryHarness({
        '/api/powerbills': (
          200,
          envelope([
            for (var hour = 0; hour < 6; hour++)
              _row('2026-08-03', hour, '0.04'),
          ]),
        ),
      });
      await harness.seed(
        intervalsFrom(
          ['0.30', '0.30'],
          from: DateTime(2026, 8, 2, 22),
        ),
      );

      final cubit = BestHoursCubit(harness.repository);
      await cubit.load(now: lateEvening);

      final state = cubit.state as BestHoursLoaded;
      expect(
        state.best,
        isNotNull,
        reason: 'tomorrow is published, so there is an answer to give',
      );
      expect(state.best!.startLabel, '00:00');
    });

    test('re-ranks for a longer load without touching the network', () async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(
          ['0.30', '0.10', '0.10', '0.10', '0.05', '0.40'],
          from: dayStart,
        ),
      );

      final cubit = BestHoursCubit(harness.repository);
      await cubit.load(now: dayStart);
      harness.adapter.requested.clear();

      cubit.select(Appliance.of(AppliancePreset.dishwasher)); // 3 h

      final state = cubit.state as BestHoursLoaded;
      expect(state.appliance.preset, AppliancePreset.dishwasher);
      expect(state.best!.span, const Duration(hours: 3));
      // Purely local: nothing left the device to re-rank.
      expect(harness.adapter.requested, isEmpty);
    });

    test('only considers windows that have not started yet', () async {
      harness = RepositoryHarness();
      // Cheapest slot is 00:00-02:00, but it is already 04:00.
      await harness.seed(
        intervalsFrom(
          ['0.01', '0.01', '0.50', '0.50', '0.20', '0.20'],
          from: dayStart,
        ),
      );

      final cubit = BestHoursCubit(harness.repository);
      await cubit.load(now: dayStart.add(const Duration(hours: 4)));

      final state = cubit.state as BestHoursLoaded;
      expect(state.best!.startLabel, '04:00');
      expect(state.best!.averagePrice, Decimal.parse('0.20'));
    });

    test('extends into tomorrow when tomorrow is published', () async {
      // 20:00 on the tariff day; tomorrow's prices are already in.
      final evening = DateTime(2026, 8, 2, 20);
      harness = RepositoryHarness();
      await harness.seed([
        ...intervalsFrom(
          ['0.40', '0.40'],
          from: evening,
          firstLabelMinute: 20 * 60,
        ),
        ...intervalsFrom(
          ['0.02', '0.02'],
          from: evening.add(const Duration(hours: 2)),
          localDate: '2026-08-03',
        ),
      ]);

      final cubit = BestHoursCubit(harness.repository);
      await cubit.load(now: evening);

      final state = cubit.state as BestHoursLoaded;
      expect(state.spansTomorrow, isTrue);
      expect(state.best!.localDate, '2026-08-03');
      expect(state.best!.averagePrice, Decimal.parse('0.02'));
    });

    test('handles a 96-row 15-minute wholesale day', () async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(
          [
            // One cheap hour (rows 40-47) in an otherwise dear day.
            for (var i = 0; i < 96; i++)
              if (i >= 40 && i < 48) '0.01' else '0.30',
          ],
          from: dayStart,
          each: const Duration(minutes: 15),
          sourceCode: 'omie_spot',
        ),
      );

      final cubit = BestHoursCubit(harness.repository);
      await cubit.load(now: dayStart);

      final state = cubit.state as BestHoursLoaded;
      // Nothing assumed a 24-row day or an hourly grid.
      expect(state.intervals, hasLength(96));
      expect(state.best!.startLabel, '10:00');
      expect(state.best!.span, const Duration(hours: 2));
      expect(state.best!.averagePrice, Decimal.parse('0.01'));
    });

    test('reports no window when the day is too short for the load', () async {
      harness = RepositoryHarness();
      await harness.seed(intervalsFrom(['0.10'], from: dayStart));

      final cubit = BestHoursCubit(harness.repository);
      await cubit.load(now: dayStart);

      final state = cubit.state as BestHoursLoaded;
      expect(state.best, isNull);
      // Distinguishable from "no data at all", which drives different copy.
      expect(state.intervals, isNotEmpty);
    });

    test(
      'surfaces an upstream failure by code when nothing is cached',
      () async {
        harness = RepositoryHarness({
          '/api/powerbills': (
            503,
            {
              'error': {
                'code': 'upstream_unavailable',
                'message': 'all sources down',
              },
            },
          ),
        });

        final cubit = BestHoursCubit(harness.repository);
        await cubit.load(now: dayStart);

        final state = cubit.state as BestHoursError;
        expect(state.error.code, ApiErrorCode.upstreamUnavailable);
        // 503 is transient, not the caller's fault.
        expect(state.isUserError, isFalse);
      },
    );

    test('a 400 is reported as a user error, not a crash', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (
          400,
          {
            'error': {'code': 'invalid_request', 'message': 'bad date'},
          },
        ),
      });

      final cubit = BestHoursCubit(harness.repository);
      await cubit.load(now: dayStart);

      expect((cubit.state as BestHoursError).isUserError, isTrue);
    });

    test('saving is never negative on a flat day', () async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(['0.20', '0.20', '0.20', '0.20'], from: dayStart),
      );

      final cubit = BestHoursCubit(harness.repository);
      await cubit.load(now: dayStart);

      expect((cubit.state as BestHoursLoaded).saving, Decimal.zero);
    });

    test('costs the selected load exactly', () async {
      harness = RepositoryHarness();
      await harness.seed(intervalsFrom(['0.20', '0.20'], from: dayStart));

      final cubit = BestHoursCubit(harness.repository);
      await cubit.load(now: dayStart);

      final state = cubit.state as BestHoursLoaded;
      // 2 h at 0.20 EUR/kWh drawing 800 W = 1.6 kWh = 0.32 EUR, and 0.3872
      // once taxed at 21%, which is what the household is billed.
      expect(state.appliance.preset, AppliancePreset.washingMachine);
      expect(state.bestCost, Decimal.parse('0.3872'));
    });

    test('prefers a negative-priced window and flags it', () async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(
          ['0.20', '-0.0003', '-0.0002', '0.20'],
          from: dayStart,
        ),
      );

      final cubit = BestHoursCubit(harness.repository);
      await cubit.load(now: dayStart);

      final state = cubit.state as BestHoursLoaded;
      expect(state.best!.hasNegativePrice, isTrue);
      expect(state.bestCost! < Decimal.zero, isTrue);
    });
  });
}

/// One published hour of [localDate], in the shape the API sends it.
Map<String, Object?> _row(String localDate, int hour, String amount) {
  final start = DateTime(
    2026,
    8,
    int.parse(localDate.split('-').last),
    hour,
  );
  return {
    'id': hour,
    'starts_at': start.toIso8601String(),
    'ends_at': start.add(const Duration(hours: 1)).toIso8601String(),
    'amount': amount,
    'source': 'ree_pvpc',
    'local_date': localDate,
    'local_start_time': '${hour.toString().padLeft(2, '0')}:00',
    'local_end_time': '${(hour + 1).toString().padLeft(2, '0')}:00',
    'hour_label': '',
    'cheapest': false,
  };
}
