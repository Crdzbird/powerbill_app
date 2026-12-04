import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

void main() {
  group('PriceStats', () {
    test('parses a populated day', () {
      final stats = PriceStats.fromMap(const {
        'source': 'ree_pvpc',
        'date': '2026-08-02',
        'count': 24,
        'min': '0.009',
        'max': '0.25224',
        'average': '0.13208',
        'currency': 'eur',
      });

      expect(stats.source, 'ree_pvpc');
      expect(stats.date, '2026-08-02');
      expect(stats.count, 24);
      expect(stats.min, Decimal.parse('0.009'));
      expect(stats.max, Decimal.parse('0.25224'));
      expect(stats.average, Decimal.parse('0.13208'));
      expect(stats.hasData, isTrue);
      expect(stats.spread, Decimal.parse('0.24324'));
    });

    test('parses the taxed aggregates, and leaves them null without', () {
      final taxed = PriceStats.fromMap(const {
        'average': '0.25695',
        'min_with_tax': '0.21628',
        'max_with_tax': '0.45725',
        'average_with_tax': '0.31091',
      });
      final wholesale = PriceStats.fromMap(const {
        'average': '0.23918',
        'average_with_tax': null,
      });

      expect(taxed.withTax.min, Decimal.parse('0.21628'));
      expect(taxed.withTax.max, Decimal.parse('0.45725'));
      expect(taxed.withTax.average, Decimal.parse('0.31091'));
      expect(wholesale.withTax.average, isNull);
    });

    group('a day with no published data', () {
      test('null min/max/average stay null and are NOT coalesced to zero', () {
        final stats = PriceStats.fromMap(const {
          'source': 'omie_spot',
          'date': '2026-08-02',
          'count': 0,
          'min': null,
          'max': null,
          'average': null,
        });

        // Null means "nothing published". Turning it into 0 would draw a
        // chart claiming power was free that day.
        expect(stats.min, isNull);
        expect(stats.max, isNull);
        expect(stats.average, isNull);
        expect(stats.min, isNot(Decimal.zero));
        expect(stats.hasData, isFalse);
        expect(stats.spread, isNull);
      });

      test('absent keys behave the same as explicit nulls', () {
        final stats = PriceStats.fromMap(const {
          'source': 'omie_spot',
          'date': '2026-08-02',
          'count': 0,
        });

        expect(stats.hasData, isFalse);
        expect(stats.average, isNull);
      });

      test('a genuine zero average is distinguishable from no data', () {
        final stats = PriceStats.fromMap(const {'average': '0'});

        expect(stats.average, Decimal.zero);
        expect(stats.hasData, isTrue);
      });
    });

    test('handles a negative min from the wholesale series', () {
      final stats = PriceStats.fromMap(const {
        'source': 'omie_spot',
        'min': '-0.0003',
        'max': '0.089',
        'average': '0.0421',
      });

      expect(stats.min, Decimal.parse('-0.0003'));
      expect(stats.min! < Decimal.zero, isTrue);
      expect(stats.hasData, isTrue);
      expect(stats.spread, Decimal.parse('0.0893'));
    });

    test('a 96-row day reports its real count', () {
      final stats = PriceStats.fromMap(const {'count': 96});
      expect(stats.count, 96);
    });
  });
}
