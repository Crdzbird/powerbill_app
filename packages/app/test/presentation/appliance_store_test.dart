@TestOn('vm')
library;

import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:app/presentation/best_hours/models/appliance_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';

void main() {
  late PreferencesDataSource preferences;

  Appliance named(String name, {int watts = 900, int minutes = 90}) =>
      Appliance(
        name: name,
        duration: Duration(minutes: minutes),
        watts: watts,
      );

  setUp(() => preferences = MemoryPreferences());

  test('nothing has been added yet', () {
    expect(preferences.customAppliances, isEmpty);
  });

  test('what goes in comes back out unchanged', () async {
    await preferences.addAppliance(named('Bread maker', watts: 550));

    final stored = preferences.customAppliances.single;
    expect(stored.name, 'Bread maker');
    expect(stored.watts, 550);
    expect(stored.duration, const Duration(minutes: 90));
    expect(stored.isCustom, isTrue);
  });

  test('the same name twice is one appliance', () async {
    await preferences.addAppliance(named('Dryer'));
    await preferences.addAppliance(named('  dryer ', watts: 2000));

    // The second is rejected rather than merged: overwriting the first would
    // silently change a figure somebody set on purpose.
    expect(preferences.customAppliances, hasLength(1));
    expect(preferences.customAppliances.single.watts, 900);
  });

  test('the list stops at the limit', () async {
    for (var i = 0; i <= ApplianceStore.maximum; i++) {
      await preferences.addAppliance(named('Appliance $i'));
    }

    expect(preferences.customAppliances, hasLength(ApplianceStore.maximum));
  });

  test('removing takes out the one named, and only that one', () async {
    await preferences.addAppliance(named('Oven'));
    await preferences.addAppliance(named('Kettle'));

    await preferences.removeAppliance(named('Oven'));

    expect(preferences.customAppliances.map((it) => it.name), ['Kettle']);
  });

  test('an unreadable entry drops itself, not the list', () async {
    await preferences.addAppliance(named('Oven'));
    // What a half-written change or a downgrade could leave behind.
    await preferences.write<List<String>>(
      PreferencesEnum.customAppliances.cachedName,
      value: ['not json at all', named('Kettle').toJson(), '{"name":""}'],
    );

    expect(preferences.customAppliances.map((it) => it.name), ['Kettle']);
  });

  group('Appliance', () {
    test('a preset carries no name of its own', () {
      final preset = Appliance.of(AppliancePreset.tumbleDryer);

      expect(preset.name, isEmpty);
      expect(preset.isCustom, isFalse);
      expect(preset.watts, AppliancePreset.tumbleDryer.watts);
    });

    test('nonsense is not an appliance', () {
      expect(Appliance.parse('{'), isNull);
      expect(Appliance.parse('[]'), isNull);
      expect(Appliance.parse('{"name":"X","watts":0,"minutes":30}'), isNull);
      expect(Appliance.parse('{"name":"X","watts":"900"}'), isNull);
    });
  });
}
