@TestOn('vm')
library;

import 'package:app/presentation/best_hours/cubit/best_hours_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/repository_harness.dart';
import 'powerbill_cubit_test.dart' show dayPayload;

void main() {
  final dayStart = DateTime(2026, 8, 2);
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  test('the one interval the tariff-day lookup keeps is not a day', () async {
    harness = RepositoryHarness({
      '/api/powerbills': (200, dayPayload('2026-08-02')),
    });
    await harness.seed(intervalsFrom(['0.10'], from: dayStart));

    final cubit = BestHoursCubit(harness.repository);
    await cubit.load(now: dayStart);

    expect(harness.adapter.requested, contains('/api/powerbills'));
    final state = cubit.state as BestHoursLoaded;
    expect(state.intervals.length, greaterThan(1));
  });
}
