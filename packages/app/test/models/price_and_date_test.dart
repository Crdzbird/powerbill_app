import 'package:app/models/extensions/price_extension.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

void main() {
  group('PriceFormatting', () {
    test('formats to five decimals', () {
      expect(Decimal.parse('0.20669').asPrice, '0.20669');
      expect(Decimal.parse('0.009').asPrice, '0.00900');
    });

    test('keeps the sign on a negative price', () {
      expect(Decimal.parse('-0.0003').asPrice, '-0.00030');
    });

    test('applies VAT exactly, with no floating point drift', () {
      // 0.1 * 1.21 in binary floating point is 0.12100000000000002.
      expect(Decimal.parse('0.1').withIva, Decimal.parse('0.121'));
      expect(Decimal.parse('0.1').withIva.asPrice, '0.12100');
      expect(Decimal.parse('0.20669').withIva, Decimal.parse('0.2500949'));
    });

    test('VAT on a negative price stays negative', () {
      expect(Decimal.parse('-0.0003').withIva, Decimal.parse('-0.000363'));
    });

    test('a null price renders as the placeholder, never as zero', () {
      const Decimal? missing = null;

      expect(missing.asPriceOr('—'), '—');
      expect(missing.asPriceOr('—'), isNot('0.00000'));
      // A genuine zero is still rendered as zero.
      expect(Decimal.zero.asPriceOr('—'), '0.00000');
    });
  });

  group('calendar dates', () {
    test('round-trip a local_date string without shifting the day', () {
      const raw = '2026-08-02';
      final date = raw.asCalendarDate!;

      expect(date.year, 2026);
      expect(date.month, 8);
      expect(date.day, 2);
      expect(date.asLocalDate, raw);
    });

    test('pads single-digit months and days', () {
      expect(DateTime(2026, 3, 7).asLocalDate, '2026-03-07');
      expect('2026-03-07'.asCalendarDate!.asLocalDate, '2026-03-07');
    });

    test('survives the DST changeover days', () {
      // Spain's 23-hour and 25-hour days in 2026.
      for (final raw in ['2026-03-29', '2026-10-25']) {
        expect(raw.asCalendarDate!.asLocalDate, raw);
      }
    });

    test('rejects malformed input instead of guessing', () {
      expect('nonsense'.asCalendarDate, isNull);
      expect(''.asCalendarDate, isNull);
      expect('2026-08'.asCalendarDate, isNull);
    });
  });
}
