import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A day of hourly intervals, in Madrid's summer offset, as the API sends it.
List<IntervalInput> day(List<String> amounts, {int startHourUtc = 22}) {
  // 22:00 UTC on the 1st is 00:00 on the 2nd in Madrid: the case where the
  // tariff day and a UTC day disagree, which is the whole point of storing
  // instants.
  final base = DateTime.utc(2026, 8, 1, startHourUtc);
  return [
    for (var i = 0; i < amounts.length; i++)
      (
        startsAt: base.add(Duration(hours: i)),
        endsAt: base.add(Duration(hours: i + 1)),
        label: '${(i + 2) % 24}-${(i + 3) % 24}h',
        amount: amounts[i],
        value: Decimal.parse(amounts[i]),
      ),
  ];
}

WidgetPayload build(List<String> amounts) => WidgetPayloadBuilder.build(
  day: '2026-08-02',
  unit: '€/kWh',
  intervals: day(amounts),
  updatedAt: DateTime.utc(2026, 8, 1, 22),
);

void main() {
  group('building a day', () {
    test('keeps the exact amount as a string', () {
      final payload = build(['0.206690', '0.10']);
      expect(payload.slots.first.amount, '0.206690');
    });

    test('bands each slot against its own day', () {
      final payload = build(['0.05', '0.12', '0.25']);
      expect(payload.slots.first.band, PriceBand.cheap);
      expect(payload.slots.last.band, PriceBand.top);
    });

    test('a flat day claims no cheap hour', () {
      final payload = build(['0.10', '0.10', '0.10']);
      expect(
        payload.slots.map((s) => s.band).toSet(),
        {PriceBand.average},
        reason: 'nothing to point at, so it must not point',
      );
    });

    test('an empty day publishes emptiness rather than nothing', () {
      // "No prices for today" is a thing the widget must be able to say. It
      // is not the same as never having been told anything.
      final payload = WidgetPayloadBuilder.build(
        day: '2026-08-02',
        unit: '€/kWh',
        intervals: const [],
        updatedAt: DateTime.utc(2026, 8, 1, 22),
      );
      expect(payload.slots, isEmpty);
      expect(payload.tariffDay, '2026-08-02');
    });

    test('orders the slots even when the input does not', () {
      final unordered = day(['0.10', '0.20', '0.30']).reversed.toList();
      final payload = WidgetPayloadBuilder.build(
        day: '2026-08-02',
        unit: '€/kWh',
        intervals: unordered,
        updatedAt: DateTime.utc(2026, 8, 1, 22),
      );

      expect(payload.slots.first.amount, '0.10');
      expect(payload.slots.last.amount, '0.30');
    });

    test('handles a negative price', () {
      final payload = build(['-0.002', '0.18']);
      expect(payload.slots.first.amount, '-0.002');
      expect(payload.slots.first.band, PriceBand.cheap);
    });
  });

  group('picking the slot for a moment', () {
    final payload = build(['0.10', '0.20', '0.30']);

    test('finds the covering slot', () {
      final noon = DateTime.utc(2026, 8, 1, 23, 30).millisecondsSinceEpoch;
      expect(payload.slotAt(noon)?.amount, '0.20');
    });

    test('a boundary belongs to the slot it opens', () {
      // Half-open, so no instant matches two slots and none falls between.
      final boundary = DateTime.utc(2026, 8, 1, 23).millisecondsSinceEpoch;
      expect(payload.slotAt(boundary)?.amount, '0.20');
    });

    test('finds nothing outside the day', () {
      final before = DateTime.utc(2026, 8, 1, 20).millisecondsSinceEpoch;
      expect(payload.slotAt(before), isNull);
    });
  });

  group('rolling over', () {
    test('is decided by the data, not the device clock', () {
      // The day ends at 01:00 UTC, which is midnight in Madrid. A phone in
      // London hitting its own midnight an hour earlier must not roll over.
      final payload = build(['0.10', '0.20', '0.30']);
      final londonMidnight = DateTime.utc(2026, 8, 1, 23);

      expect(payload.isStaleAt(londonMidnight.millisecondsSinceEpoch), isFalse);
      expect(
        payload.isStaleAt(
          DateTime.utc(2026, 8, 2, 1).millisecondsSinceEpoch,
        ),
        isTrue,
      );
    });

    test('an empty day is always stale', () {
      final payload = WidgetPayloadBuilder.build(
        day: '2026-08-02',
        unit: '€/kWh',
        intervals: const [],
        updatedAt: DateTime.utc(2026, 8, 1, 22),
      );
      expect(payload.isStaleAt(0), isTrue);
    });
  });

  group('surviving storage', () {
    test('round-trips', () {
      final original = build(['0.05', '0.12', '0.25']);
      final restored = WidgetPayload.tryParse(original.encode())!;

      expect(restored.tariffDay, original.tariffDay);
      expect(restored.unit, original.unit);
      expect(restored.slots.length, original.slots.length);
      expect(restored.slots.first.amount, original.slots.first.amount);
      expect(restored.slots.first.band, original.slots.first.band);
      expect(restored.slots.first.startsAt, original.slots.first.startsAt);
    });

    test('a payload from an older version reads as absent, not as a crash', () {
      // This string outlives app versions. A widget that threw on an old one
      // would be permanently blank with no way for the user to clear it.
      for (final broken in ['', 'not json', '{}', '[]', '{"day":1}']) {
        expect(WidgetPayload.tryParse(broken), isNull, reason: broken);
      }
      expect(WidgetPayload.tryParse(null), isNull);
    });
  });
}
