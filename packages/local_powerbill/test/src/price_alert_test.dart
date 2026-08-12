import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

import 'price_window_test.dart' show day;

void main() {
  // The fixture's first interval opens at 22:00 UTC on the 1st, so "before the
  // day" is anything earlier than that.
  final before = DateTime.utc(2026, 8, 1, 21);

  List<PriceAlertKind> kinds(List<PriceAlert> alerts) =>
      alerts.map((a) => a.kind).toList();

  group('alertsAfter', () {
    test('an empty day asks for nothing', () {
      expect(<PowerbillEntity>[].alertsAfter(before), isEmpty);
    });

    test('finds the cheapest hour and announces it as it opens', () {
      final rows = day(['0.30', '0.25', '0.05', '0.28']);
      final alerts = rows.alertsAfter(before);

      final hour = alerts.firstWhere(
        (a) => a.kind == PriceAlertKind.cheapestHour,
      );
      expect(hour.at, rows[2].startsAt);
    });

    test('does not repeat itself when the hour opens the block', () {
      // Indexes 2 and 3 are both cheap, so the cheapest hour and the cheapest
      // two-hour block start at the same instant. Telling someone twice in the
      // same second is how notifications get switched off.
      final rows = day(['0.30', '0.28', '0.05', '0.06', '0.29']);
      final alerts = rows.alertsAfter(before);

      expect(
        kinds(alerts).where((k) => k == PriceAlertKind.cheapestWindow),
        isEmpty,
      );
    });

    test('keeps the block when it starts somewhere else', () {
      // The single cheapest hour is index 1, but the cheapest pair is 3-4.
      final rows = day(['0.30', '0.02', '0.40', '0.10', '0.10', '0.40']);
      final alerts = rows.alertsAfter(before);

      final hour = alerts.firstWhere(
        (a) => a.kind == PriceAlertKind.cheapestHour,
      );
      final block = alerts.firstWhere(
        (a) => a.kind == PriceAlertKind.cheapestWindow,
      );
      expect(hour.at, rows[1].startsAt);
      expect(block.at, rows[3].startsAt);
    });

    test('warns an interval ahead of a sharp rise', () {
      // 0.10 to 0.30 is triple, well past the 1.5 threshold.
      final rows = day(['0.10', '0.10', '0.30', '0.30']);
      final spike = rows
          .alertsAfter(before)
          .firstWhere((a) => a.kind == PriceAlertKind.priceSpike);

      // Fired as index 1 opens, so there is an hour left to act.
      expect(spike.at, rows[1].startsAt);
      expect(spike.window.startsAt, rows[2].startsAt);
    });

    test('stays quiet about a gentle rise', () {
      final rows = day(['0.20', '0.22', '0.24', '0.26']);
      expect(
        kinds(rows.alertsAfter(before)),
        isNot(contains(PriceAlertKind.priceSpike)),
      );
    });

    test('a rise from free is not a spike', () {
      // Dividing by zero is not a ratio, and free power becoming cheap power
      // is not worth a notification.
      final rows = day(['0.00', '0.05', '0.06']);
      expect(
        kinds(rows.alertsAfter(before)),
        isNot(contains(PriceAlertKind.priceSpike)),
      );
    });

    test('drops everything already past', () {
      final rows = day(['0.30', '0.05', '0.30']);
      // Well after the last interval closes.
      expect(rows.alertsAfter(DateTime.utc(2026, 8, 2, 23)), isEmpty);
    });

    test('comes back in the order it will fire', () {
      final rows = day(['0.30', '0.02', '0.40', '0.10', '0.10', '0.40']);
      final alerts = rows.alertsAfter(before);

      for (var i = 1; i < alerts.length; i++) {
        expect(
          alerts[i].at.isBefore(alerts[i - 1].at),
          isFalse,
          reason: 'alerts must be scheduled in the order they happen',
        );
      }
    });
  });
}
