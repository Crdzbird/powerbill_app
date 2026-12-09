import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

import 'price_window_test.dart' show day;

void main() {
  test('a row is parsed once, however often it is read', () {
    final row = day(['0.12345']).single;

    expect(identical(row.value, row.value), isTrue);
    expect(row.value, Decimal.parse('0.12345'));
  });

  test('an unreadable price reads as zero', () {
    expect(day(['n/a']).single.value, Decimal.zero);
  });
}
