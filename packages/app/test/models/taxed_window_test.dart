@TestOn('vm')
library;

import 'package:app/models/extensions/taxed_window.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

/// A slot is priced the way the bill charges it: the server's taxed figure
/// where a row carries one, and the client's 21% only where it does not.
void main() {
  final rows = intervalsFrom(
    ['0.20000', '0.30000'],
    from: DateTime.utc(2026, 12, 4, 1),
  );
  final window = PriceWindow([
    rows.first.copyWith(amountWithTax: '0.25000'),
    rows.last,
  ]);

  test('the average takes the server figure first', () {
    expect(window.averagePrice, Decimal.parse('0.25'));
    expect(window.averageWithTax, Decimal.parse('0.3065'));
  });

  test('the cost of a load is taxed per row', () {
    expect(window.costFor(1000), Decimal.parse('0.5'));
    expect(window.costWithTaxFor(1000), Decimal.parse('0.613'));
  });
}
