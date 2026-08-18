import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

import 'price_window_test.dart' show day;

void main() {
  // The fixture's first interval opens at 22:00 UTC on the 1st.
  final before = DateTime.utc(2026, 8, 1, 21);
  final limit = Decimal.parse('0.15');

  group('belowThreshold', () {
    test('nobody asked, so nothing is announced', () {
      final rows = day(['0.01', '0.01']);

      expect(rows.belowThreshold(before, null), isNull);
    });

    test('an empty day announces nothing', () {
      expect(<PowerbillEntity>[].belowThreshold(before, limit), isNull);
    });

    test('a day that never gets there announces nothing', () {
      final rows = day(['0.30', '0.20', '0.16']);

      expect(rows.belowThreshold(before, limit), isNull);
    });

    test('fires as the price crosses, not when it is already low', () {
      final rows = day(['0.30', '0.10', '0.09', '0.28']);

      final alert = rows.belowThreshold(before, limit)!;

      expect(alert.kind, PriceAlertKind.belowThreshold);
      expect(alert.at, rows[1].startsAt);
    });

    test('the window covers the whole cheap stretch', () {
      final rows = day(['0.30', '0.10', '0.09', '0.14', '0.28']);

      final alert = rows.belowThreshold(before, limit)!;

      expect(alert.window.intervals.map((i) => i.id), [1, 2, 3]);
    });

    test('at the limit counts as under it', () {
      final rows = day(['0.30', '0.15']);

      expect(rows.belowThreshold(before, limit)!.at, rows[1].startsAt);
    });

    test('a stretch already running is not announced halfway through', () {
      // Cheap from index 0. Someone watching at 23:30 has had the low price
      // for an hour and a half already; saying it just dropped is a lie.
      final rows = day(['0.10', '0.09', '0.08', '0.30']);
      final midway = DateTime.utc(2026, 8, 1, 23, 30);

      expect(rows.belowThreshold(midway, limit), isNull);
    });

    test('a later stretch is found when the first one is past', () {
      final rows = day(['0.10', '0.30', '0.09', '0.28']);
      final midway = DateTime.utc(2026, 8, 1, 23, 30);

      expect(rows.belowThreshold(midway, limit)!.at, rows[2].startsAt);
    });

    test('a gap in the day does not become one long stretch', () {
      // Two cheap intervals with an hour missing between them. The run has to
      // stop at the gap rather than claim the price stayed down through it.
      final first = day(['0.10'], from: DateTime.utc(2026, 8, 1, 22));
      final second = day(['0.09'], from: DateTime.utc(2026, 8, 2));
      final rows = [...first, ...second];

      final alert = rows.belowThreshold(before, limit)!;

      expect(alert.window.intervals, hasLength(1));
      expect(alert.at, first.first.startsAt);
    });
  });
}
