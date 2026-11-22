import 'package:app/models/localized_clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(initializeDateFormatting);

  group('localizedClock', () {
    test('writes a published time the way the language does', () {
      expect(localizedClock('14:00', 'es'), '14:00');
      expect(localizedClock('14:00', 'en'), '2:00 PM');
      expect(localizedClock('09:30', 'de'), '09:30');
    });

    test('leaves a label that is not a time alone', () {
      expect(localizedClock('00:00-00:15', 'en'), '00:00-00:15');
      expect(localizedClock('12-13h', 'en'), '12-13h');
    });
  });

  test(
    'hourTick counts in twelve or twenty-four hours as the language does',
    () {
      final four = DateTime(2026, 11, 4, 16);
      expect(hourTick(four, 'en'), '4 PM');
      expect(hourTick(four, 'es'), '16:00');
      expect(hourTick(four, 'zh-CN'), '16:00');
    },
  );
}
