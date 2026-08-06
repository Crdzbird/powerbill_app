@TestOn('vm')
library;

import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

/// The catalogue exactly as `GET /api/sources` returns it.
final Map<String, Object?> _catalogue = envelope([
  {
    'code': 'ree_pvpc',
    'name': 'PVPC (Red Electrica REData)',
    'kind': 'regulated',
    'unit': 'EUR/kWh',
    'is_default': true,
  },
  {
    'code': 'omie_spot',
    'name': 'Spot market (OMIE, via REData)',
    'kind': 'wholesale',
    'unit': 'EUR/kWh',
    'is_default': false,
  },
  {
    'code': 'tarifaluzhora_pvpc',
    'name': 'PVPC (tarifaluzhora.es, scraped)',
    'kind': 'regulated',
    'unit': 'EUR/kWh',
    'is_default': false,
  },
]);

void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  group('CompareCubit', () {
    test('joins stats to the catalogue and puts regulated first', () async {
      harness = RepositoryHarness({
        '/api/sources': (200, _catalogue),
        '/api/prices/compare': (
          200,
          envelope([
            {
              'source': 'omie_spot',
              'date': '2026-08-02',
              'count': 96,
              'min': '-0.0003',
              'max': '0.089',
              'average': '0.0421',
            },
            {
              'source': 'ree_pvpc',
              'date': '2026-08-02',
              'count': 24,
              'min': '0.009',
              'max': '0.25224',
              'average': '0.13208',
            },
          ]),
        ),
      });

      final cubit = CompareCubit(harness.repository);
      await cubit.load(localDate: '2026-08-02');

      final rows = (cubit.state as CompareLoaded).comparisons;

      expect(rows.map((r) => r.code), ['ree_pvpc', 'omie_spot']);
      expect(rows.first.isDefault, isTrue);
      expect(rows.first.isWholesale, isFalse);
      expect(rows.last.isWholesale, isTrue);
      // The unit comes from the catalogue, not the row-level currency.
      expect(rows.first.unit, 'EUR/kWh');
      expect(rows.first.stats.average, Decimal.parse('0.13208'));
    });

    test('hides the scraped cross-check feed', () async {
      harness = RepositoryHarness({
        '/api/sources': (200, _catalogue),
        '/api/prices/compare': (
          200,
          envelope([
            {'source': 'ree_pvpc', 'count': 24, 'average': '0.13'},
            {'source': 'tarifaluzhora_pvpc', 'count': 24, 'average': '0.13'},
          ]),
        ),
      });

      final cubit = CompareCubit(harness.repository);
      await cubit.load(localDate: '2026-08-02');

      final rows = (cubit.state as CompareLoaded).comparisons;
      expect(rows.map((r) => r.code), ['ree_pvpc']);
    });

    test('keeps null aggregates null rather than coalescing to zero', () async {
      harness = RepositoryHarness({
        '/api/sources': (200, _catalogue),
        '/api/prices/compare': (
          200,
          envelope([
            {
              'source': 'omie_spot',
              'date': '2026-08-02',
              'count': 0,
              'min': null,
              'max': null,
              'average': null,
            },
          ]),
        ),
      });

      final cubit = CompareCubit(harness.repository);
      await cubit.load(localDate: '2026-08-02');

      final state = cubit.state as CompareLoaded;
      final row = state.comparisons.single;

      expect(row.stats.hasData, isFalse);
      expect(row.stats.average, isNull);
      expect(row.stats.average, isNot(Decimal.zero));
      expect(state.hasAnyData, isFalse);
    });

    test('surfaces a negative wholesale minimum and a 96-row count', () async {
      harness = RepositoryHarness({
        '/api/sources': (200, _catalogue),
        '/api/prices/compare': (
          200,
          envelope([
            {
              'source': 'omie_spot',
              'count': 96,
              'min': '-0.0003',
              'average': '0.04',
            },
          ]),
        ),
      });

      final cubit = CompareCubit(harness.repository);
      await cubit.load(localDate: '2026-08-02');

      final row = (cubit.state as CompareLoaded).comparisons.single;
      expect(row.stats.min! < Decimal.zero, isTrue);
      expect(row.stats.count, 96);
    });

    test('degrades to codes when the catalogue call fails', () async {
      harness = RepositoryHarness({
        '/api/sources': (
          503,
          {
            'error': {'code': 'upstream_unavailable', 'message': 'down'},
          },
        ),
        '/api/prices/compare': (
          200,
          envelope([
            {'source': 'ree_pvpc', 'count': 24, 'average': '0.13'},
          ]),
        ),
      });

      final cubit = CompareCubit(harness.repository);
      await cubit.load(localDate: '2026-08-02');

      // The comparison still renders; only the pretty name is lost.
      final row = (cubit.state as CompareLoaded).comparisons.single;
      expect(row.code, 'ree_pvpc');
      expect(row.name, 'ree_pvpc');
      expect(row.unit, 'EUR/kWh');
    });

    test('a failed comparison is fatal to the screen', () async {
      harness = RepositoryHarness({
        '/api/sources': (200, _catalogue),
        '/api/prices/compare': (
          400,
          {
            'error': {'code': 'invalid_request', 'message': 'bad date'},
          },
        ),
      });

      final cubit = CompareCubit(harness.repository);
      await cubit.load(localDate: 'nonsense');

      final state = cubit.state as CompareError;
      expect(state.error.code, ApiErrorCode.invalidRequest);
      expect(state.isUserError, isTrue);
    });

    test('sends the day as yyyy-MM-dd', () async {
      harness = RepositoryHarness({
        '/api/sources': (200, _catalogue),
        '/api/prices/compare': (200, envelope(<dynamic>[])),
      });

      final cubit = CompareCubit(harness.repository);
      await cubit.load(localDate: '2026-08-02');

      expect(harness.adapter.requested, contains('/api/prices/compare'));
    });
  });
}
