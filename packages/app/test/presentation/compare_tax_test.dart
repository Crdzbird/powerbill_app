@TestOn('vm')
library;

import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/repository_harness.dart';

Map<String, Object?> _source(String code, String kind, {bool main = false}) => {
  'code': code,
  'name': code,
  'kind': kind,
  'unit': 'EUR/kWh',
  'is_default': main,
};

Map<String, Object?> _row(String source, String average, {bool taxed = true}) =>
    {
      'source': source,
      'date': '2026-12-04',
      'count': 24,
      'min': '0.17874',
      'max': '0.37789',
      'average': average,
      'min_with_tax': taxed ? '0.21628' : null,
      'max_with_tax': taxed ? '0.45725' : null,
      'average_with_tax': taxed ? '0.31091' : null,
    };

/// Compare prices a tariff the way the bill does, with tax, and says so when
/// two series published the same day rather than leaving two identical cards
/// to look like a mistake.
void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  Future<List<SourceComparison>> load(List<Map<String, Object?>> rows) async {
    harness = RepositoryHarness({
      '/api/sources': (
        200,
        envelope([
          _source('ree_pvpc', 'regulated', main: true),
          _source('ree_pvpc_cym', 'regulated'),
          _source('omie_spot', 'wholesale'),
        ]),
      ),
      '/api/prices/compare': (200, envelope(rows)),
    });
    final cubit = CompareCubit(harness.repository);
    await cubit.load(localDate: '2026-12-04');
    return (cubit.state as CompareLoaded).comparisons;
  }

  test('a tariff shows its taxed figures', () async {
    final rows = await load([_row('ree_pvpc', '0.25695')]);

    expect(rows.single.includesTax, isTrue);
    expect(rows.single.low, Decimal.parse('0.21628'));
    expect(rows.single.average, Decimal.parse('0.31091'));
    expect(rows.single.high, Decimal.parse('0.45725'));
  });

  test('the wholesale market stays before tax', () async {
    final rows = await load([_row('omie_spot', '0.23918', taxed: false)]);

    expect(rows.single.includesTax, isFalse);
    expect(rows.single.average, Decimal.parse('0.23918'));
  });

  test('a series matching the default one says so', () async {
    final rows = await load([
      _row('ree_pvpc', '0.25695'),
      _row('ree_pvpc_cym', '0.25694'),
      _row('omie_spot', '0.23918', taxed: false),
    ]);
    final byCode = {for (final row in rows) row.code: row};

    expect(byCode['ree_pvpc']!.sameAs, isNull);
    expect(byCode['ree_pvpc_cym']!.sameAs, 'ree_pvpc');
    expect(byCode['omie_spot']!.sameAs, isNull);
  });
}
