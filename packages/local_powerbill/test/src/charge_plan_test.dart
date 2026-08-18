import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

import 'price_window_test.dart' show day;

void main() {
  // The fixture opens at 22:00 UTC on the 1st, one interval per hour.
  final before = DateTime.utc(2026, 8, 1, 21);
  final morning = DateTime.utc(2026, 8, 2, 6);

  Decimal kw(String value) => Decimal.parse(value);

  ChargePlan plan(
    List<String> prices, {
    String target = '6',
    String power = '3',
    DateTime? deadline,
    DateTime? now,
  }) => day(prices).chargeBy(
    deadline: deadline ?? morning,
    now: now ?? before,
    target: kw(target),
    power: kw(power),
  );

  group('choosing the hours', () {
    test('takes the cheapest, not the earliest', () {
      // 3 kW for two hours is 6 kWh, so two intervals. The cheapest two are
      // indexes 1 and 3, which do not touch.
      final result = plan(['0.30', '0.05', '0.28', '0.06', '0.30']);

      expect(result.slots.map((s) => s.interval.id), [1, 3]);
    });

    test('puts them back in time order', () {
      // Chosen cheapest-first as 3 then 1, reported as 1 then 3, because a
      // plan is read as a night rather than as a ranking.
      final result = plan(['0.30', '0.06', '0.28', '0.05', '0.30']);

      expect(
        result.slots.map((s) => s.interval.startsAt),
        [DateTime.utc(2026, 8, 1, 23), DateTime.utc(2026, 8, 2, 1)],
      );
    });

    test('uses only part of the last hour when that is all it needs', () {
      // 4 kWh at 3 kW is 80 minutes: one whole hour and 20 minutes.
      final result = plan(['0.05', '0.06', '0.30'], target: '4');

      expect(result.slots, hasLength(2));
      expect(result.slots.first.minutes, 60);
      expect(result.slots.last.minutes, 20);
      expect(result.slots.last.isPartial, isTrue);
    });

    test('a tie is broken by the earlier hour', () {
      final result = plan(['0.10', '0.10', '0.30'], target: '3');

      expect(result.slots.single.interval.id, 0);
    });
  });

  group('what it comes to', () {
    test('costs each hour at its own price', () {
      // 3 kWh at 0.05 and 3 kWh at 0.06.
      final result = plan(['0.05', '0.30', '0.06']);

      expect(result.energy, Decimal.parse('6'));
      expect(result.cost, Decimal.parse('0.33'));
      expect(result.averagePrice, Decimal.parse('0.055'));
    });

    test('a partial hour is charged for what it delivered', () {
      // 60 minutes at 0.10 is 3 kWh for 0.30; 20 minutes adds 1 kWh for 0.10.
      final result = plan(['0.10', '0.10', '0.30'], target: '4');

      expect(result.energy, Decimal.parse('4'));
      expect(result.cost, Decimal.parse('0.4'));
    });

    test('nothing planned has no average price rather than zero', () {
      expect(plan(const [], target: '5').averagePrice, isNull);
    });
  });

  group('what it refuses to pretend', () {
    test('says so when the deadline arrives first', () {
      // Two hours before the deadline at 3 kW is 6 kWh, and 20 was asked for.
      final result = plan(
        ['0.10', '0.10'],
        target: '20',
        deadline: DateTime.utc(2026, 8, 2),
      );

      expect(result.isShort, isTrue);
      expect(result.energy, Decimal.parse('6'));
      expect(result.shortfall, Decimal.parse('14'));
    });

    test('an hour already running is not offered', () {
      // Charging cannot start in the past, so the cheapest hour is skipped
      // once it has begun.
      final result = plan(
        ['0.01', '0.10', '0.10'],
        target: '3',
        now: DateTime.utc(2026, 8, 1, 22, 30),
      );

      expect(result.slots.single.interval.id, 1);
    });

    test('a deadline already past plans nothing', () {
      final result = plan(['0.05'], deadline: before);

      expect(result.slots, isEmpty);
      expect(result.isShort, isTrue);
    });

    test('a charger with no power plans nothing', () {
      expect(plan(['0.05'], power: '0').slots, isEmpty);
    });

    test('asking for nothing plans nothing', () {
      final result = plan(['0.05'], target: '0');

      expect(result.slots, isEmpty);
      expect(result.isShort, isFalse);
    });
  });
}
