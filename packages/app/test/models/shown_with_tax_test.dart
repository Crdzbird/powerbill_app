@TestOn('vm')
library;

import 'package:app/models/extensions/shown_with_tax.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/repository_harness.dart';

/// The widgets, the watch and Siri show the app's headline number: the price
/// with tax, the server's figure first, at three decimals.
void main() {
  final rows = intervalsFrom(
    ['0.17660', '0.30000'],
    from: DateTime.utc(2026, 12, 4, 1),
  );

  test('the server figure is shown when the row carries one', () {
    final row = rows.first.copyWith(amountWithTax: '0.21368');
    expect(row.shownWithTax, '0.214');
  });

  test('21% is added when the row carries no taxed figure', () {
    expect(rows.last.shownWithTax, '0.363');
  });
}
