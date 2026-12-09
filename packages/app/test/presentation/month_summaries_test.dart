@TestOn('vm')
library;

import 'dart:async';

import 'package:app/presentation/history/cubit/history_cubit.dart';
import 'package:app/presentation/history/cubit/month_summaries.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_isolate/local_isolate.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

/// Runs everything inline, and counts what it was asked to move.
final class _CountingRunner implements IsolateRunner {
  int heavy = 0;

  @override
  Future<R> run<M, R>(
    FutureOr<R> Function(M message) task,
    M message, {
    int cost = 0,
  }) async => await task(message);

  @override
  Future<R> runHeavy<R>(FutureOr<R> Function() task) async {
    heavy++;
    return await task();
  }
}

/// [days] days from August 1, each of [perDay] intervals with varied prices.
List<PowerbillEntity> month(int days, int perDay) => [
  for (var day = 1; day <= days; day++)
    ...intervalsFrom(
      [for (var i = 0; i < perDay; i++) '0.${(day * 7 + i * 3) % 90 + 10}'],
      from: DateTime.utc(2026, 8, day),
      localDate: '2026-08-${day.toString().padLeft(2, '0')}',
      each: Duration(minutes: 24 * 60 ~/ perDay),
    ),
];

List<Object?> fields(List<DailySummary> summaries) => [
  for (final s in summaries)
    [s.localDate, s.intervals, s.average, s.lowest, s.highest],
];

void main() {
  test('an hourly month stays on the calling thread', () async {
    final runner = _CountingRunner();

    await MonthSummaries(runner: runner).of(month(31, 24));

    expect(runner.heavy, 0, reason: 'the hop would cost more than it saves');
  });

  test('a quarter-hourly month moves off it', () async {
    final runner = _CountingRunner();

    await MonthSummaries(runner: runner).of(month(31, 96));

    expect(runner.heavy, 1);
  });

  test('a real isolate gives the same summaries as the UI thread', () async {
    final rows = month(31, 96);

    final moved = await const MonthSummaries(offThreadAbove: 0).of(rows);

    expect(moved, hasLength(31));
    expect(fields(moved), fields(rows.dailySummaries()));
  });

  test('History summarises a big month through the runner', () async {
    final runner = _CountingRunner();
    final harness = RepositoryHarness();
    addTearDown(harness.close);
    await harness.seed(month(20, 96));

    final cubit = HistoryCubit(
      harness.repository,
      summaries: MonthSummaries(runner: runner),
    );
    await cubit.loadMonth(year: 2026, month: 8, today: '2026-09-02');

    final state = cubit.state as HistoryLoaded;
    expect(runner.heavy, 1);
    expect(state.summaries, hasLength(20));
    expect(state.byDate['2026-08-01']!.intervals, 96);
  });
}
