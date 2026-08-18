@TestOn('vm')
library;

import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:app/presentation/best_hours/models/appliance_run.dart';
import 'package:app/presentation/best_hours/models/run_log.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';

void main() {
  late PreferencesDataSource preferences;

  ApplianceRun run({
    String day = '2026-08-18',
    String cost = '0.40',
    String saved = '0.15',
    AppliancePreset? preset = AppliancePreset.washingMachine,
    String name = '',
    int hour = 3,
  }) => ApplianceRun(
    name: name,
    preset: preset,
    startsAt: DateTime.utc(2026, 8, 18, hour),
    cost: Decimal.parse(cost),
    saved: Decimal.parse(saved),
    localDate: day,
  );

  setUp(() => preferences = MemoryPreferences());

  test('nothing has been run yet', () {
    expect(preferences.runs, isEmpty);
  });

  test('what goes in comes back out unchanged', () async {
    await preferences.addRun(run());

    final stored = preferences.runs.single;
    expect(stored.preset, AppliancePreset.washingMachine);
    expect(stored.cost, Decimal.parse('0.40'));
    expect(stored.saved, Decimal.parse('0.15'));
    expect(stored.localDate, '2026-08-18');
    expect(stored.startsAt, DateTime.utc(2026, 8, 18, 3));
  });

  test('an appliance somebody named survives the round trip', () async {
    await preferences.addRun(run(preset: null, name: 'Bread maker'));

    final stored = preferences.runs.single;
    expect(stored.preset, isNull);
    expect(stored.name, 'Bread maker');
    expect(stored.appliance.isCustom, isTrue);
  });

  test('newest first', () async {
    await preferences.addRun(run());
    await preferences.addRun(run(hour: 5));

    expect(preferences.runs.first.startsAt.hour, 5);
  });

  test('the oldest fall off rather than the newest being refused', () async {
    for (var i = 0; i < RunLog.maximum + 5; i++) {
      await preferences.addRun(run(cost: '0.0$i', hour: 1));
    }

    expect(preferences.runs, hasLength(RunLog.maximum));
    // The last one written is still there, which is the point of trimming
    // from the far end.
    expect(preferences.runs.first.cost, Decimal.parse('0.0204'));
  });

  test('an unreadable entry drops itself, not the log', () async {
    await preferences.write<List<String>>(
      PreferencesEnum.applianceRuns.cachedName,
      value: ['not json', run().toJson(), '{"c":"0.4"}'],
    );

    expect(preferences.runs, hasLength(1));
  });

  group('totals', () {
    test('only the month asked about', () {
      final runs = [
        run(day: '2026-08-02', saved: '0.10'),
        run(day: '2026-08-30', cost: '0.20', saved: '0.05'),
        run(day: '2026-07-30', cost: '9.00', saved: '9.00'),
      ];

      final august = runs.inMonthOf('2026-08-18');

      expect(august, hasLength(2));
      expect(august.cost, Decimal.parse('0.60'));
      expect(august.saved, Decimal.parse('0.15'));
    });

    test('a day too short to name a month totals nothing', () {
      expect([run()].inMonthOf('2026'), isEmpty);
    });

    test('an empty month is zero, not an error', () {
      expect(<ApplianceRun>[].cost, Decimal.zero);
      expect(<ApplianceRun>[].saved, Decimal.zero);
    });
  });
}
