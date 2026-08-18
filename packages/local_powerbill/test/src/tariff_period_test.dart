import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

import 'price_window_test.dart' show day;

void main() {
  /// One interval, stamped with the wall clock and date a publisher would.
  PowerbillEntity at(String clock, {String date = '2026-08-18'}) {
    final rows = day(['0.10'], localDate: date);
    return rows.first.copyWith(localStartTime: clock);
  }

  group('a working day', () {
    // 18 August 2026 is a Tuesday.
    test('the small hours are valle', () {
      expect(at('00:00').tariffPeriod, TariffPeriod.valle);
      expect(at('07:00').tariffPeriod, TariffPeriod.valle);
    });

    test('the shoulders are llano', () {
      expect(at('08:00').tariffPeriod, TariffPeriod.llano);
      expect(at('14:00').tariffPeriod, TariffPeriod.llano);
      expect(at('22:00').tariffPeriod, TariffPeriod.llano);
      expect(at('23:00').tariffPeriod, TariffPeriod.llano);
    });

    test('mid-morning and evening are punta', () {
      expect(at('10:00').tariffPeriod, TariffPeriod.punta);
      expect(at('13:00').tariffPeriod, TariffPeriod.punta);
      expect(at('18:00').tariffPeriod, TariffPeriod.punta);
      expect(at('21:00').tariffPeriod, TariffPeriod.punta);
    });
  });

  group('days with no punta at all', () {
    test('Saturday and Sunday are valle throughout', () {
      // 22 and 23 August 2026.
      expect(at('12:00', date: '2026-08-22').tariffPeriod, TariffPeriod.valle);
      expect(at('19:00', date: '2026-08-23').tariffPeriod, TariffPeriod.valle);
    });

    test('a fixed-date national holiday is valle throughout', () {
      // 12 October 2026 is a Monday, and still valle.
      expect(at('12:00', date: '2026-10-12').tariffPeriod, TariffPeriod.valle);
      expect(at('19:00', date: '2026-12-25').tariffPeriod, TariffPeriod.valle);
    });

    test('a moving holiday is not known, and is not guessed', () {
      // Good Friday 2026 is 3 April. Classified as an ordinary Friday, which
      // is documented rather than quietly corrected.
      expect(at('12:00', date: '2026-04-03').tariffPeriod, TariffPeriod.punta);
    });
  });

  group('rows with nothing to read', () {
    test('an empty clock is unknown, not valle', () {
      // Cached before the publisher sent the field. Putting it in valle would
      // weight a comparison towards the cheapest band.
      expect(at('').tariffPeriod, isNull);
    });

    test('a clock that is not a clock is unknown', () {
      expect(at('ab:cd').tariffPeriod, isNull);
      expect(at('99:00').tariffPeriod, isNull);
    });

    test('a date that is not a date is treated as a working day', () {
      expect(at('12:00', date: 'not-a-day').tariffPeriod, TariffPeriod.punta);
    });
  });
}
