import 'package:app/models/localized_number.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';

Decimal d(String value) => Decimal.parse(value);

void main() {
  group('localizedFixed', () {
    test('writes the separator the language uses', () {
      expect(localizedFixed(d('0.03395'), 5, 'en'), '0.03395');
      expect(localizedFixed(d('0.03395'), 5, 'es'), '0,03395');
      expect(localizedFixed(d('0.03395'), 3, 'de'), '0,034');
      expect(localizedFixed(d('0.03395'), 3, 'zh-CN'), '0.034');
    });

    test('groups the whole part the way the language does', () {
      expect(localizedFixed(d('2450.5'), 2, 'en'), '2,450.50');
      expect(localizedFixed(d('2450.5'), 2, 'es'), '2.450,50');
      expect(localizedFixed(d('2450.5'), 2, 'fr'), '2 450,50');
    });

    test('keeps a negative price negative, with the language minus', () {
      expect(localizedFixed(d('-0.0003'), 5, 'en'), '-0.00030');
      expect(localizedFixed(d('-0.0003'), 5, 'sv'), '−0,00030');
    });

    test('does not sign a figure that rounds to zero', () {
      expect(localizedFixed(d('-0.0003'), 3, 'es'), '0,000');
    });

    test('never goes through a double', () {
      expect(localizedFixed(d('0.1').withIva, 5, 'es'), '0,12100');
    });
  });

  test('localizedTrimmed drops the zeros a round figure does not need', () {
    expect(localizedTrimmed(d('20.0033333'), 2, 'es'), '20');
    expect(localizedTrimmed(d('20.5'), 2, 'es'), '20,5');
    expect(localizedTrimmed(d('7.25'), 2, 'en'), '7.25');
  });

  test('localizedWhole groups watts', () {
    expect(localizedWhole(2000, 'en'), '2,000');
    expect(localizedWhole(2000, 'de'), '2.000');
  });
}

extension on Decimal {
  Decimal get withIva => this * Decimal.parse('1.21');
}
