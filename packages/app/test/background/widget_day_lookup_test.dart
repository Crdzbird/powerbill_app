@TestOn('vm')
library;

import 'package:app/background/widget_day_lookup.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/repository_harness.dart';
import '../presentation/powerbill_cubit_test.dart' show dayPayload;

/// Inside the second of the hours seeded below, whatever the machine's zone.
final _now = DateTime.utc(2026, 8, 2, 10, 30);

void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  test('a stored day covering now is published without a request', () async {
    harness = RepositoryHarness({
      '/api/powerbills': (200, dayPayload('2026-08-02')),
    });
    await harness.seed(
      intervalsFrom([
        '0.10',
        '0.20',
        '0.30',
      ], from: DateTime.utc(2026, 8, 2, 9)),
    );

    final found = await widgetDayAt(harness.repository, now: _now);

    expect(found?.$1, '2026-08-02');
    expect(found?.$2, hasLength(3));
    expect(harness.adapter.requested, isEmpty);
  });

  test('a single stored interval is not a day, so it fetches', () async {
    harness = RepositoryHarness({
      '/api/powerbills': (200, dayPayload('2026-08-02')),
    });
    await harness.seed(
      intervalsFrom(['0.10'], from: DateTime.utc(2026, 8, 2, 10)),
    );

    final found = await widgetDayAt(harness.repository, now: _now);

    expect(found?.$2, hasLength(24));
    expect(harness.adapter.requested, isNotEmpty);
  });

  test('nothing stored and nothing served publishes nothing', () async {
    harness = RepositoryHarness();

    final found = await widgetDayAt(harness.repository, now: _now);

    expect(found, isNull);
  });
}
