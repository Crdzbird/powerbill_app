@TestOn('vm')
library;

import 'package:app/models/price_series.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';

import '../helpers/repository_harness.dart';

/// Switching series has to refetch, and the guard that normally stops a
/// refetch is exactly what gets in the way.
///
/// `fetchPowerbills` is a no-op while the same tariff day is already on
/// screen, which is right for re-entering the screen and wrong here: the day
/// has not changed, only the prices have. Caught on a simulator, where picking
/// Ceuta y Melilla left the peninsular price on the dashboard.
void main() {
  late RepositoryHarness harness;
  final dayStart = DateTime.utc(2026, 8, 1, 22);

  tearDown(() => harness.close());

  test('a plain fetch will not replace a day already shown', () async {
    harness = RepositoryHarness();
    await harness.seed(intervalsFrom(['0.10', '0.20'], from: dayStart));
    final cubit = PowerbillCubit(harness.repository);
    await cubit.fetchPowerbills(localDate: '2026-08-02');
    expect(cubit.state, isA<PowerbillLoaded>());

    // The database is emptied under it. A plain call still returns the state
    // it is holding, because the day is the same.
    await harness.database.powerbillDao.deleteAllPowerbills();
    await cubit.fetchPowerbills(localDate: '2026-08-02');

    expect((cubit.state as PowerbillLoaded).powerbills, isNotEmpty);
  });

  test(
    'refresh goes back to the source, which is what a switch needs',
    () async {
      harness = RepositoryHarness();
      await harness.seed(intervalsFrom(['0.10', '0.20'], from: dayStart));
      final cubit = PowerbillCubit(harness.repository);
      await cubit.fetchPowerbills(localDate: '2026-08-02');

      await harness.database.powerbillDao.deleteAllPowerbills();
      await cubit.fetchPowerbills(localDate: '2026-08-02', refresh: true);

      // No stub for the fetch, so it fails rather than quietly keeping the old
      // day. Either way it did not sit on prices from the other series.
      expect(cubit.state, isNot(isA<PowerbillLoaded>()));
    },
  );

  test('the two series really are read apart', () async {
    // The reason the reload matters at all.
    final preferences = MemoryPreferences(
      initial: {'priceSeries': PriceSeries.ceutaMelilla.name},
    );

    expect(StoredSourceSelection(preferences).code, 'ree_pvpc_cym');
    expect(
      StoredSourceSelection(MemoryPreferences()).code,
      isNot('ree_pvpc_cym'),
    );
  });
}
