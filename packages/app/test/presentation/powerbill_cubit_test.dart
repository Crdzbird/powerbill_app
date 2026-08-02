@TestOn('vm')
library;

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

/// One day of prices as the API would return them.
Map<String, Object?> dayPayload(String localDate, {String amount = '0.20669'}) {
  final date = localDate.asCalendarDate!;
  return envelope([
    for (var hour = 0; hour < 24; hour++)
      {
        'id': Object.hash(localDate, hour),
        'starts_at': DateTime.utc(date.year, date.month, date.day, hour)
            .toIso8601String(),
        'ends_at': DateTime.utc(date.year, date.month, date.day, hour)
            .add(const Duration(hours: 1))
            .toIso8601String(),
        'amount': amount,
        'source': 'ree_pvpc',
        'local_date': localDate,
        'local_start_time': '${hour.toString().padLeft(2, '0')}:00',
        'local_end_time': '${((hour + 1) % 24).toString().padLeft(2, '0')}:00',
        'hour_label': '',
        'cheapest': false,
      },
  ]);
}

void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  group('the dashboard fetches once and then reads the cache', () {
    test('first load fetches, because nothing is stored', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, dayPayload('2026-08-02')),
      });

      final cubit = PowerbillCubit(harness.repository);
      await cubit.fetchPowerbills(localDate: '2026-08-02');

      expect(cubit.state, isA<PowerbillLoaded>());
      expect(
        harness.adapter.requested.where((r) => r == '/api/powerbills'),
        hasLength(1),
        reason: 'the first load has nothing cached, so it must fetch',
      );
    });

    test('loading the same day again makes no request at all', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, dayPayload('2026-08-02')),
      });

      final cubit = PowerbillCubit(harness.repository);
      await cubit.fetchPowerbills(localDate: '2026-08-02');
      harness.adapter.requested.clear();

      // Re-entering the screen: returning from settings, switching tabs.
      await cubit.fetchPowerbills(localDate: '2026-08-02');
      await cubit.fetchPowerbills(localDate: '2026-08-02');

      expect(harness.adapter.requested, isEmpty);
      expect(cubit.state, isA<PowerbillLoaded>());
    });

    test('a rebuild does not flash the loading state', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, dayPayload('2026-08-02')),
      });

      final cubit = PowerbillCubit(harness.repository);
      await cubit.fetchPowerbills(localDate: '2026-08-02');

      final seen = <PowerbillState>[];
      final sub = cubit.stream.listen(seen.add);
      await cubit.fetchPowerbills(localDate: '2026-08-02');
      await sub.cancel();

      // Nothing emitted at all — the day on screen is already the day asked
      // for, so there is no work and no spinner.
      expect(seen, isEmpty);
    });

    test('a cold start with the day already stored makes no request', () async {
      // Nothing stubbed: any request 404s, so a fetch would fail the load.
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(['0.10', '0.10'], from: DateTime.utc(2026, 8, 2, 10)),
      );

      final cubit = PowerbillCubit(harness.repository);
      await cubit.fetchPowerbills(localDate: '2026-08-02');

      expect(cubit.state, isA<PowerbillLoaded>());
      expect((cubit.state as PowerbillLoaded).powerbills, hasLength(2));
      expect(harness.adapter.requested, isEmpty);
    });
  });

  group('a new day', () {
    test('is read from the cache when its prices are already stored', () async {
      harness = RepositoryHarness();
      // Tomorrow's prices arrived yesterday, as Spanish prices do.
      await harness.seed([
        ...intervalsFrom(
          ['0.10', '0.10'],
          from: DateTime.utc(2026, 8, 1, 10),
          localDate: '2026-08-01',
        ),
        ...intervalsFrom(['0.20', '0.20'], from: DateTime.utc(2026, 8, 2, 10)),
      ]);

      final cubit = PowerbillCubit(harness.repository);
      await cubit.fetchPowerbills(localDate: '2026-08-01');
      harness.adapter.requested.clear();

      // The date rolls over. Having data for the new day is what matters,
      // not the fact that the day changed.
      await cubit.fetchPowerbills(localDate: '2026-08-02');

      expect(harness.adapter.requested, isEmpty);
      final state = cubit.state as PowerbillLoaded;
      expect(state.localDate, '2026-08-02');
    });

    test('is fetched when nothing is stored for it', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, dayPayload('2026-08-03')),
      });
      await harness.seed(
        intervalsFrom(['0.10', '0.10'], from: DateTime.utc(2026, 8, 2, 10)),
      );

      final cubit = PowerbillCubit(harness.repository);
      await cubit.fetchPowerbills(localDate: '2026-08-02');
      harness.adapter.requested.clear();

      await cubit.fetchPowerbills(localDate: '2026-08-03');

      expect(
        harness.adapter.requested.where((r) => r == '/api/powerbills'),
        hasLength(1),
        reason: 'an unseen day is the one case that justifies a request',
      );
      expect((cubit.state as PowerbillLoaded).localDate, '2026-08-03');
    });
  });

  group('refresh', () {
    test('fetches even when the day is already on screen', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, dayPayload('2026-08-02')),
      });

      final cubit = PowerbillCubit(harness.repository);
      await cubit.fetchPowerbills(localDate: '2026-08-02');
      harness.adapter.requested.clear();

      // The deliberate exception: the user asked for fresh data.
      await cubit.fetchPowerbills(localDate: '2026-08-02', refresh: true);

      expect(
        harness.adapter.requested.where((r) => r == '/api/powerbills'),
        hasLength(1),
      );
    });
  });

  group('localPowerbills never touches the network', () {
    test('reads the cache even when a stub is available', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, dayPayload('2026-08-02')),
      });
      await harness.seed(
        intervalsFrom(['0.10'], from: DateTime.utc(2026, 8, 2, 10)),
      );

      final cubit = PowerbillCubit(harness.repository);
      await cubit.localPowerbills('2026-08-02');

      expect(harness.adapter.requested, isEmpty);
      expect((cubit.state as PowerbillLoaded).powerbills, hasLength(1));
    });
  });
}
