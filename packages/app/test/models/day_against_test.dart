@TestOn('vm')
library;

import 'package:app/models/day_against.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/repository_harness.dart';

void main() {
  final from = DateTime.utc(2026, 8, 2);

  group('a day against the day before it', () {
    test('averages with tax, the way the headline is taxed', () {
      final day = intervalsFrom(['0.10000', '0.30000'], from: from);

      expect(taxedAverageOf(day), Decimal.parse('0.242'));
    });

    test('says how far below today tomorrow sits', () {
      final today = intervalsFrom(['0.20000', '0.20000'], from: from);
      final tomorrow = intervalsFrom(['0.15000', '0.15000'], from: from);

      expect(compareDays(today, tomorrow)?.percent, -25);
    });

    test('and how far above', () {
      final today = intervalsFrom(['0.20000'], from: from);
      final tomorrow = intervalsFrom(['0.22000'], from: from);

      expect(compareDays(today, tomorrow)?.percent, 10);
    });

    test('has nothing to say before tomorrow is published', () {
      final today = intervalsFrom(['0.20000'], from: from);

      expect(compareDays(today, const []), isNull);
    });

    test('gives no percentage against a day that averaged below zero', () {
      final today = intervalsFrom(['-0.01000', '-0.02000'], from: from);
      final tomorrow = intervalsFrom(['0.05000'], from: from);
      final comparison = compareDays(today, tomorrow);

      expect(comparison?.average, isNotNull);
      expect(
        comparison?.percent,
        isNull,
        reason: 'a change measured against a negative has no readable sign',
      );
    });
  });
}
