import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

PowerbillEntity _bill({
  int id = 0,
  String amount = '0.075',
  String localDate = '2026-08-02',
  String startUtc = '2026-08-02T10:00:00Z',
  String endUtc = '2026-08-02T11:00:00Z',
  String localStart = '12:00',
  String localEnd = '13:00',
  String hourLabel = '12-13h',
  bool cheapest = false,
}) => PowerbillEntity(
  id: id,
  sourceCode: 'ree_pvpc',
  startsAt: DateTime.parse(startUtc),
  endsAt: DateTime.parse(endUtc),
  amount: amount,
  amountLabel: '',
  amountWithTax: '',
  amountWithTaxLabel: '',
  localDate: localDate,
  localStartTime: localStart,
  localEndTime: localEnd,
  hourLabel: hourLabel,
  periodLabel: '',
  labelLanguage: '',
  cheapest: cheapest,
);

void main() {
  group('PowerbillEntity', () {
    test('keeps amount exact and exposes it as Decimal', () {
      final entity = _bill(amount: '0.20669');

      expect(entity.amount, '0.20669');
      expect(entity.value, Decimal.parse('0.20669'));
      expect(entity.isNegative, isFalse);
    });

    test('handles a negative price', () {
      final entity = _bill(amount: '-0.0003');

      expect(entity.value, Decimal.parse('-0.0003'));
      expect(entity.isNegative, isTrue);
    });

    test('renders the publisher label verbatim', () {
      expect(_bill().displayRange, '12-13h');
      expect(_bill(hourLabel: '00:00-00:15').displayRange, '00:00-00:15');
    });

    test('falls back to the local times when there is no label', () {
      expect(
        _bill(
          hourLabel: '',
          localStart: '08:00',
          localEnd: '09:00',
        ).displayRange,
        '08:00-09:00',
      );
    });

    test('covers() is half-open and timezone-independent', () {
      final entity = _bill();

      expect(entity.covers(DateTime.utc(2026, 8, 2, 10)), isTrue);
      expect(entity.covers(DateTime.utc(2026, 8, 2, 10, 59)), isTrue);
      expect(entity.covers(DateTime.utc(2026, 8, 2, 11)), isFalse);
      expect(entity.covers(DateTime.utc(2026, 8, 2, 10, 30).toLocal()), isTrue);
    });
  });

  group('chart coordinates', () {
    test('a 15-minute interval lands on a quarter hour', () {
      final entity = _bill(localStart: '00:00', localEnd: '00:15');

      expect(entity.fractionalStartHour, 0.0);
      expect(entity.fractionalEndHour, 0.25);
    });

    test('a midnight end sits at the right edge, not the origin', () {
      final entity = _bill(localStart: '23:00', localEnd: '00:00');

      expect(entity.fractionalStartHour, 23.0);
      expect(entity.fractionalEndHour, 24.0);
    });

    test('the first interval of the day still starts at zero', () {
      final entity = _bill(localStart: '00:00', localEnd: '01:00');

      expect(entity.fractionalStartHour, 0.0);
      expect(entity.fractionalEndHour, 1.0);
    });
  });

  group('list aggregates', () {
    test('average is null for an empty day, not zero', () {
      expect(<PowerbillEntity>[].calculateAverageAmount(), isNull);
      expect(<PowerbillEntity>[].highestAmount, isNull);
      expect(<PowerbillEntity>[].lowestAmount, isNull);
    });

    test('lowest handles negatives without clamping at zero', () {
      final bills = [
        _bill(id: 1, amount: '0.05'),
        _bill(id: 2, amount: '-0.0003'),
        _bill(id: 3, amount: '0.2'),
      ];

      expect(bills.lowestAmount, Decimal.parse('-0.0003'));
      expect(bills.highestAmount, Decimal.parse('0.2'));
      expect(bills.cheapestBill!.id, 2);
    });

    test('average is exact, with no floating point drift', () {
      final bills = [
        _bill(id: 1, amount: '0.1'),
        _bill(id: 2, amount: '0.2'),
      ];

      expect(bills.calculateAverageAmount(), Decimal.parse('0.15'));
      expect(bills.calculateTotalAmount(), Decimal.parse('0.3'));
    });

    test('currentAt finds the covering interval among 96 rows', () {
      final bills = List.generate(96, (i) {
        final start = DateTime.utc(
          2026,
          8,
          1,
          22,
        ).add(Duration(minutes: 15 * i));
        return PowerbillEntity(
          id: i,
          sourceCode: 'omie_spot',
          startsAt: start,
          endsAt: start.add(const Duration(minutes: 15)),
          amount: '0.1',
          amountLabel: '',
          amountWithTax: '',
          amountWithTaxLabel: '',
          localDate: '2026-08-02',
          localStartTime: '',
          localEndTime: '',
          hourLabel: '',
          periodLabel: '',
          labelLanguage: '',
          cheapest: false,
        );
      });

      expect(bills.currentAt(DateTime.utc(2026, 8, 1, 22, 20))!.id, 1);
      expect(bills.currentAt(DateTime.utc(2026, 8, 3)), isNull);
    });

    test('sortByStart orders by absolute instant', () {
      final bills = [
        _bill(id: 2, startUtc: '2026-08-02T11:00:00Z'),
        _bill(id: 1, startUtc: '2026-08-02T09:00:00Z'),
      ];

      expect(bills.sortByStart().map((b) => b.id), [1, 2]);
    });

    test('seriesSource reads the source off the rows', () {
      expect([_bill()].seriesSource, 'ree_pvpc');
      expect(<PowerbillEntity>[].seriesSource, isNull);
    });

    test('filterAboveAverage works with negatives in the set', () {
      final bills = [
        _bill(id: 1, amount: '-0.01'),
        _bill(id: 2, amount: '0.01'),
        _bill(id: 3, amount: '0.10'),
      ];

      // Mean is 0.0333…; only the 0.10 row is above it.
      expect(bills.filterAboveAverage().map((b) => b.id), [3]);
    });
  });
}
