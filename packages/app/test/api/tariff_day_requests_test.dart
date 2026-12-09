@TestOn('vm')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

/// Compare opens three cards that each ask which day it is, and on an empty
/// cache every one of them used to send its own `GET /api/prices/current`.
void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  const current = '/api/prices/current';

  int asked(String path) =>
      harness.adapter.requested.where((p) => p.endsWith(path)).length;

  Map<String, Object?> row(DateTime from, String source) => envelope({
    'id': 1,
    'starts_at': from.toUtc().toIso8601String(),
    'ends_at': from.add(const Duration(hours: 1)).toUtc().toIso8601String(),
    'amount': '0.20669',
    'source': source,
    'local_date': '2019-11-07',
    'local_start_time': '12:00',
    'local_end_time': '13:00',
    'hour_label': '12-13h',
  });

  test('overlapping callers share one request', () async {
    harness = RepositoryHarness({current: (404, null)});

    final days = await Future.wait([
      harness.repository.currentTariffDay(),
      harness.repository.currentTariffDay(),
      harness.repository.currentTariffDay(),
    ]);

    expect(days.toSet(), hasLength(1));
    expect(asked(current), 1, reason: 'three callers used to send three');
  });

  test('a finished lookup is not remembered', () async {
    harness = RepositoryHarness({current: (404, null)});

    await harness.repository.currentTariffDay();
    await harness.repository.currentTariffDay();

    expect(asked(current), 2, reason: 'nothing was cached to answer from');
  });

  test('asks for the series this install reads', () async {
    harness = RepositoryHarness(
      {current: (404, null)},
      const _Fixed('ree_pvpc_cym'),
    );

    await harness.repository.currentTariffDay();

    expect(
      harness.adapter.requestedUris.single.queryParameters['source'],
      'ree_pvpc_cym',
    );
  });

  test('the current price falls back to the selected series', () async {
    final now = DateTime.now().subtract(const Duration(minutes: 30));
    harness = RepositoryHarness(
      {current: (503, null)},
      const _Fixed('ree_pvpc_cym'),
    );
    await harness.seed(intervalsFrom(['0.10'], from: now));
    await harness.seed(
      intervalsFrom(['0.90'], from: now, sourceCode: 'ree_pvpc_cym'),
    );

    final (error, entity) = await harness.repository.currentPrice();

    expect(error, isNull);
    expect(entity!.sourceCode, 'ree_pvpc_cym');
    expect(entity.amount, '0.90');
    expect(
      harness.adapter.requestedUris.single.queryParameters['source'],
      'ree_pvpc_cym',
    );
  });

  test('caches the answer under the series it came from', () async {
    final now = DateTime.now().subtract(const Duration(minutes: 30));
    harness = RepositoryHarness(
      {current: (200, row(now, 'ree_pvpc_cym'))},
      const _Fixed('ree_pvpc_cym'),
    );

    expect(await harness.repository.currentTariffDay(), '2019-11-07');
    expect(await harness.repository.currentTariffDay(), '2019-11-07');

    expect(asked(current), 1);
  });
}

final class _Fixed implements SourceSelection {
  const _Fixed(this.code);

  @override
  final String? code;
}
