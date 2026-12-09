@TestOn('vm')
library;

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/repository_harness.dart';

final _dayStart = DateTime.utc(2026, 8, 2);
final _midMorning = DateTime.utc(2026, 8, 2, 10, 30);

void main() {
  late RepositoryHarness harness;

  setUp(() async {
    harness = RepositoryHarness();
    await harness.seed(
      intervalsFrom(List.filled(24, '0.20000'), from: _dayStart),
    );
  });

  tearDown(() => harness.close());

  Future<PowerbillCubit> loadedDay() async {
    final cubit = PowerbillCubit(harness.repository, clock: () => _midMorning);
    await cubit.fetchPowerbills(localDate: '2026-08-02');
    harness.adapter.requested.clear();
    return cubit;
  }

  test('a tick inside the day stays on the cached day', () async {
    final cubit = await loadedDay();

    await cubit.checkCurrentTariff(_midMorning.add(const Duration(hours: 1)));

    expect(cubit.state, isA<PowerbillLoaded>());
    expect(harness.adapter.requested, isEmpty);
  });

  test('a tick after the day ended goes for the next day', () async {
    final cubit = await loadedDay();

    await cubit.checkCurrentTariff(DateTime.utc(2026, 8, 3, 0, 30));

    expect(
      harness.adapter.requested,
      isNotEmpty,
      reason: 'past midnight the dashboard must load the new day',
    );
  });
}
