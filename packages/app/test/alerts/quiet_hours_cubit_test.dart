import 'package:app/models/alerts/quiet_hours.dart';
import 'package:app/presentation/settings/cubit/quiet/quiet_hours_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:local_preferences/local_preferences.dart';

void main() {
  late MemoryPreferences preferences;
  late MemoryAppGroupSettings appGroup;
  late QuietHoursCubit cubit;

  setUp(() {
    preferences = MemoryPreferences();
    appGroup = MemoryAppGroupSettings();
    cubit = QuietHoursCubit(preferences, appGroup);
  });

  tearDown(() => cubit.close());

  test('writes to preferences and to the App Group alike', () async {
    await cubit.changeEnabled(enabled: true);
    await cubit.changeStart(23 * 60);
    await cubit.changeEnd(6 * 60 + 30);

    const expected = {
      'quiet_hours_enabled': true,
      'quiet_hours_start': 23 * 60,
      'quiet_hours_end': 6 * 60 + 30,
    };
    expect(appGroup.values, expected);
    for (final MapEntry(:key, :value) in expected.entries) {
      expect(preferences.read<Object>(key), value, reason: key);
    }
    expect(
      cubit.state,
      const QuietHours(enabled: true, start: 23 * 60, end: 6 * 60 + 30),
    );
  });

  test('starts from what was stored', () {
    final stored = QuietHoursCubit(
      MemoryPreferences(
        initial: {'quiet_hours_enabled': true, 'quiet_hours_start': 60},
      ),
      appGroup,
    );
    addTearDown(stored.close);
    expect(stored.state.enabled, isTrue);
    expect(stored.state.start, 60);
    expect(stored.state.end, QuietHours.defaultEnd);
  });

  test('an unchanged value writes nothing', () async {
    await cubit.changeEnabled(enabled: false);
    expect(appGroup.values, isEmpty);
  });
}
