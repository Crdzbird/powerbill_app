@TestOn('vm')
library;

import 'package:app/models/extensions/taxed_charge.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

/// A charge is priced the way the bill charges it: the server's taxed figure
/// where a row carries one, and the client's 21% only where it does not.
void main() {
  final rows = intervalsFrom(
    ['0.20000', '0.30000'],
    from: DateTime.utc(2026, 12, 4, 1),
  );
  final plan = ChargePlan(
    slots: [
      ChargeSlot(
        interval: rows.first.copyWith(amountWithTax: '0.25000'),
        minutes: 60,
      ),
      ChargeSlot(interval: rows.last, minutes: 30),
    ],
    power: Decimal.fromInt(2),
    target: Decimal.fromInt(3),
  );

  test('each slot takes the server figure first', () {
    expect(plan.priceWithTax(plan.slots.first), Decimal.parse('0.25'));
    expect(plan.priceWithTax(plan.slots.last), Decimal.parse('0.363'));
  });

  test('the cost is taxed per slot, for the energy it delivers', () {
    expect(plan.cost, Decimal.parse('0.7'));
    expect(plan.costWithTaxOf(plan.slots.last), Decimal.parse('0.363'));
    expect(plan.costWithTax, Decimal.parse('0.863'));
  });

  test('the average is the taxed cost over the energy delivered', () {
    expect(plan.averageWithTax!.toDouble(), closeTo(0.287667, 1e-6));
  });

  test('an empty plan has no average', () {
    final empty = ChargePlan(
      slots: const [],
      power: Decimal.fromInt(2),
      target: Decimal.fromInt(3),
    );
    expect(empty.averageWithTax, isNull);
    expect(empty.costWithTax, Decimal.zero);
  });
}
