@TestOn('vm')
library;

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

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

/// The moment every fixture in this file is written around: inside the first
/// interval `intervalsFrom` seeds. Pinned so the cache checks are decided by
/// the data rather than by when the suite happens to run.
final _fixedNow = DateTime.utc(2026, 8, 2, 10, 30);

void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  group('the dashboard fetches once and then reads the cache', () {
    test('first load fetches, because nothing is stored', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, dayPayload('2026-08-02')),
      });

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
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

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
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

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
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

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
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

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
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

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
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

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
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

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
      await cubit.localPowerbills('2026-08-02');

      expect(harness.adapter.requested, isEmpty);
      expect((cubit.state as PowerbillLoaded).powerbills, hasLength(1));
    });
  });
  /// The home-screen widget renders whatever it was last given and has no way
  /// to notice a new day on its own, so every load has to hand it the day —
  /// including the ones served from cache.
  group('publishing to the home-screen widget', () {
    test('publishes the day it just loaded', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, dayPayload('2026-08-02')),
      });
      final publisher = MemoryWidgetPublisher();

      final cubit = PowerbillCubit(
        harness.repository,
        clock: () => _fixedNow,
        widgetPublisher: publisher,
        localizations: await AppLocalizations.delegate.load(
          const Locale('en'),
        ),
      );
      await cubit.fetchPowerbills(localDate: '2026-08-02');

      expect(publisher.writes, hasLength(1));
      expect(publisher.writes.single.tariffDay, '2026-08-02');
      expect(publisher.writes.single.slots, hasLength(24));
    });

    test('publishes from cache too, not only after a fetch', () async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(['0.10', '0.30'], from: DateTime.utc(2026, 8, 2, 10)),
      );
      final publisher = MemoryWidgetPublisher();

      final cubit = PowerbillCubit(
        harness.repository,
        clock: () => _fixedNow,
        widgetPublisher: publisher,
        localizations: await AppLocalizations.delegate.load(
          const Locale('en'),
        ),
      );
      await cubit.localPowerbills('2026-08-02');

      expect(publisher.writes, hasLength(1));
      expect(publisher.writes.single.slots.first.band, PriceBand.cheap);
      expect(publisher.writes.single.slots.last.band, PriceBand.top);
    });

    test('a publisher that throws does not take the screen down', () async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(['0.10'], from: DateTime.utc(2026, 8, 2, 10)),
      );

      final cubit = PowerbillCubit(
        harness.repository,
        clock: () => _fixedNow,
        widgetPublisher: _BrokenPublisher(),
        localizations: await AppLocalizations.delegate.load(
          const Locale('en'),
        ),
      );
      await cubit.localPowerbills('2026-08-02');

      // A stale widget is a smaller problem than a dashboard that will not
      // open.
      expect(cubit.state, isA<PowerbillLoaded>());
    });

    test('works with no publisher at all', () async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(['0.10'], from: DateTime.utc(2026, 8, 2, 10)),
      );

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
      await cubit.localPowerbills('2026-08-02');

      expect(cubit.state, isA<PowerbillLoaded>());
    });
  });


  /// `currentTariffDay` stores the one interval covering now, so it can answer
  /// "which day is it" without the network next time. That single row used to
  /// satisfy the cache check, so the dashboard read it straight back and showed
  /// a day exactly one hour long — with the rest of the day never fetched.
  group('a partial day is not a cached day', () {
    test('refetches when no stored hour covers now', () async {
      // Straight from a device: four rows, a gap where id 20 should be, and
      // nothing covering the hour the user is actually in. The screen showed
      // no price at all, and a row-count check let it stand.
      harness = RepositoryHarness({
        '/api/powerbills': (200, dayPayload('2026-08-02')),
      });
      await harness.seed(
        // Hours that exist but stop before the moment being displayed.
        intervalsFrom(
          ['0.01463', '0.02118', '0.07551'],
          from: DateTime.utc(2026, 8, 2, 5),
        ),
      );

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
      await cubit.fetchPowerbills(localDate: '2026-08-02');

      expect(
        harness.adapter.requested.where((r) => r == '/api/powerbills'),
        hasLength(1),
        reason: 'stored hours that do not cover now are not a usable cache',
      );
    });

    test('reads the cache when a stored hour does cover now', () async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(
          ['0.10', '0.20', '0.30'],
          from: DateTime.utc(2026, 8, 2, 10),
        ),
      );

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
      await cubit.fetchPowerbills(localDate: '2026-08-02');

      expect(harness.adapter.requested, isEmpty);
      expect((cubit.state as PowerbillLoaded).currentPowerbill, isNotNull);
    });
  });

  group('a day warmed by the tariff-day lookup', () {
    test('still fetches the rest of the day', () async {
      harness = RepositoryHarness({
        '/api/powerbills': (200, dayPayload('2026-08-02')),
      });
      // Exactly what currentTariffDay leaves behind: one interval.
      await harness.seed(
        intervalsFrom(['0.16300'], from: DateTime.utc(2026, 8, 2, 19)),
      );

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
      await cubit.fetchPowerbills(localDate: '2026-08-02');

      expect(
        harness.adapter.requested.where((r) => r == '/api/powerbills'),
        hasLength(1),
        reason: 'one stored interval is not a day',
      );
      expect((cubit.state as PowerbillLoaded).powerbills, hasLength(24));
    });

    test('a genuinely cached day still makes no request', () async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(
          ['0.10', '0.20', '0.30'],
          from: DateTime.utc(2026, 8, 2, 10),
        ),
      );

      final cubit = PowerbillCubit(harness.repository, clock: () => _fixedNow);
      await cubit.fetchPowerbills(localDate: '2026-08-02');

      expect(harness.adapter.requested, isEmpty);
      expect((cubit.state as PowerbillLoaded).powerbills, hasLength(3));
    });
  });

}

final class _BrokenPublisher implements WidgetPublisher {
  @override
  Future<void> publish(WidgetPayload payload) async =>
      throw StateError('no launcher');

  @override
  Future<void> publishGlass({required bool enabled}) async =>
      throw StateError('no launcher');

  @override
  Future<WidgetPayload?> published() async => null;
}
