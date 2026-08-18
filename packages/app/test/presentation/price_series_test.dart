@TestOn('vm')
library;

import 'package:app/models/price_series.dart';
import 'package:app/presentation/settings/cubit/series/price_series_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

void main() {
  final dayStart = DateTime.utc(2026, 8, 1, 22);

  /// A day of the peninsular series and a day of the other, same date.
  List<PowerbillEntity> both() => [
    ...intervalsFrom(['0.10', '0.20'], from: dayStart),
    ...intervalsFrom(
      ['0.30', '0.40'],
      from: dayStart,
      sourceCode: 'ree_pvpc_cym',
    ),
  ];

  group('the stored choice', () {
    test('is the peninsular series until somebody says otherwise', () {
      final preferences = MemoryPreferences();

      expect(preferences.priceSeries, PriceSeries.mainland);
      // Named rather than null. Null would mean "no filter", which returns
      // both series once both are cached.
      expect(preferences.priceSeries.code, 'ree_pvpc');
      expect(StoredSourceSelection(preferences).code, 'ree_pvpc');
    });

    test('survives storage and answers the repository', () async {
      final preferences = MemoryPreferences();

      await PriceSeriesCubit(preferences).change(PriceSeries.ceutaMelilla);

      expect(preferences.priceSeries, PriceSeries.ceutaMelilla);
      expect(StoredSourceSelection(preferences).code, 'ree_pvpc_cym');
    });

    test('nonsense in the store reads as the default', () async {
      final preferences = MemoryPreferences(
        initial: {'priceSeries': 'atlantis'},
      );

      expect(preferences.priceSeries, PriceSeries.mainland);
    });
  });

  group('reading with two series cached', () {
    late RepositoryHarness harness;

    tearDown(() => harness.close());

    Future<List<PowerbillEntity>> readWith(PriceSeries series) async {
      harness = RepositoryHarness(const {}, _Fixed(series.code));
      await harness.seed(both());
      return harness.repository.getPowerbillByDate('2026-08-02');
    }

    test('the peninsular reader sees only its own rows', () async {
      final rows = await readWith(PriceSeries.mainland);

      // Unfiltered this would be four rows for a day the screen expects to
      // have two, with two prices for every hour.
      expect(rows, hasLength(2));
      expect(rows.map((r) => r.amount), ['0.10', '0.20']);
    });

    test('the Ceuta reader sees only its own rows', () async {
      final rows = await readWith(PriceSeries.ceutaMelilla);

      expect(rows, hasLength(2));
      expect(rows.map((r) => r.amount), ['0.30', '0.40']);
    });

    test(
      'a series with nothing cached looks empty, and so refetches',
      () async {
        harness = RepositoryHarness(const {}, const _Fixed('ree_pvpc_cym'));
        await harness.seed(intervalsFrom(['0.10'], from: dayStart));

        // Not an error and not somebody else's prices: the screens read this as
        // "nothing here yet" and go to the network, which is how switching
        // heals itself.
        expect(await harness.repository.recordsExist('2026-08-02'), isFalse);
      },
    );
  });
}

/// A selection that does not move, standing in for the stored one.
final class _Fixed implements SourceSelection {
  const _Fixed(this.code);

  @override
  final String? code;
}
