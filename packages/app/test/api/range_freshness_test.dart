@TestOn('vm')
library;

import 'package:app/presentation/history/cubit/history_cubit.dart';
import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

/// A span holding today is never settled, so History on the current month
/// and the Compare verdict used to fetch everything the server holds on every
/// open. One whole fetch now stands for a few minutes.
void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  const path = '/api/powerbills';
  final now = DateTime(2026, 8, 20, 12);

  int asked() => harness.adapter.requested.where((p) => p == path).length;

  Future<RepositoryHarness> current(
    Map<String, (int, Object?)> responses, [
    SourceSelection? selection,
  ]) async {
    final result = RepositoryHarness(responses, selection);
    await result.seed(
      intervalsFrom(['0.30'], from: now, localDate: '2026-08-20'),
    );
    return result;
  }

  Future<(ApiError?, List<PowerbillEntity>?)> month(DateTime at) => withClock(
    Clock.fixed(at),
    () => harness.repository.fetchRange(
      fromLocalDate: '2026-08-01',
      toLocalDate: '2026-08-31',
    ),
  );

  test('the current month opened twice asks once', () async {
    harness = await current({path: (200, envelope(const <Object?>[]))});

    await month(now);
    final (error, rows) = await month(now.add(const Duration(minutes: 14)));

    expect(asked(), 1, reason: 'every open used to ask again');
    expect(error, isNull);
    expect(rows, hasLength(1));
  });

  test('it asks again once the fetch is a quarter of an hour old', () async {
    harness = await current({path: (200, envelope(const <Object?>[]))});

    await month(now);
    await month(now.add(const Duration(minutes: 16)));

    expect(asked(), 2);
  });

  test('a failed fetch stands in for nothing', () async {
    harness = await current({path: (503, null)});

    final (error, rows) = await month(now);
    await month(now.add(const Duration(minutes: 1)));

    expect(error, isNull, reason: 'the cache still had today');
    expect(rows, hasLength(1));
    expect(asked(), 2);
  });

  test('History and the verdict share one fetch', () async {
    harness = await current({path: (200, envelope(const <Object?>[]))});

    await withClock(Clock.fixed(now), () async {
      await HistoryCubit(harness.repository).load();
      await harness.repository.fetchRange(
        fromLocalDate: '2026-07-21',
        toLocalDate: '2026-08-20',
      );
    });

    expect(asked(), 1);
    expect(
      harness.adapter.requestedUris.single.queryParameters.keys,
      isNot(contains('start')),
      reason: 'the server matches dates exactly, so none are sent',
    );
  });

  test('another series is fetched on its own account', () async {
    final selection = _Switchable('ree_pvpc');
    harness = await current({
      path: (200, envelope(const <Object?>[])),
    }, selection);

    await month(now);
    selection.code = 'ree_pvpc_cym';
    await month(now.add(const Duration(minutes: 1)));

    expect(asked(), 2);
    expect(
      harness.adapter.requestedUris.last.queryParameters['source'],
      'ree_pvpc_cym',
    );
  });
}

final class _Switchable implements SourceSelection {
  _Switchable(this.code);

  @override
  String? code;
}
