import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

void main() {
  group('nextDay', () {
    test('advances an ordinary day', () {
      expect('2026-08-02'.nextDay, '2026-08-03');
    });

    test('rolls over a month boundary', () {
      expect('2026-08-31'.nextDay, '2026-09-01');
    });

    test('rolls over a year boundary', () {
      expect('2026-12-31'.nextDay, '2027-01-01');
    });

    test('handles a leap day', () {
      expect('2028-02-28'.nextDay, '2028-02-29');
      expect('2028-02-29'.nextDay, '2028-03-01');
      // 2026 is not a leap year.
      expect('2026-02-28'.nextDay, '2026-03-01');
    });

    test('crosses the Spanish DST days correctly', () {
      // Adding a 24-hour Duration across these boundaries is what goes wrong;
      // constructing from normalised UTC fields does not.
      expect('2026-03-28'.nextDay, '2026-03-29'); // 23-hour day follows
      expect('2026-03-29'.nextDay, '2026-03-30');
      expect('2026-10-24'.nextDay, '2026-10-25'); // 25-hour day follows
      expect('2026-10-25'.nextDay, '2026-10-26');
    });

    test('leaves a non-date untouched rather than guessing', () {
      expect('nonsense'.nextDay, 'nonsense');
      expect(''.nextDay, '');
    });
  });

  group('calendar round-trip', () {
    test('survives without shifting the day', () {
      for (final raw in ['2026-08-02', '2026-03-29', '2026-10-25']) {
        expect(raw.asCalendarDate!.asLocalDate, raw);
      }
    });

    test('pads single-digit months and days', () {
      expect(DateTime(2026, 3, 7).asLocalDate, '2026-03-07');
    });

    test('rejects malformed input', () {
      expect('2026-08'.asCalendarDate, isNull);
      expect('nonsense'.asCalendarDate, isNull);
    });
  });
}
