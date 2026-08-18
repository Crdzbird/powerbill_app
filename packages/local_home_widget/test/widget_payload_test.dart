import 'package:decimal/decimal.dart';
import 'package:flutter/services.dart';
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
  bandLabels: const {
    'cheap': 'Barato',
    'average': 'Medio',
    'above': 'Caro',
    'top': 'Punta',
  },
  emptyLabel: 'Aún sin precios',
  cheapestLabel: 'Lo más barato hoy',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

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

  group('the chart', () {
    test('scales against the day, not against zero', () {
      // Prices cluster. Drawn from zero, a day swinging from 0.08 to 0.25
      // would be a row of near-identical bars, hiding the one thing the
      // chart exists to show.
      final payload = build(['0.20', '0.24', '0.28']);
      final heights = payload.slots.map((s) => s.heightPercent).toList();

      expect(heights.first, lessThan(20));
      expect(heights.last, 100);
      expect(heights[1], inInclusiveRange(40, 60));
    });

    test('never draws an hour as nothing', () {
      // The cheapest hour is still an hour, and a zero-height bar reads as a
      // gap in the row rather than as the trough it is.
      final payload = build(['0.05', '0.25']);
      expect(payload.slots.first.heightPercent, greaterThan(0));
    });

    test('rises with the price and never falls', () {
      final payload = build(['0.05', '0.09', '0.14', '0.22', '0.30']);
      final heights = payload.slots.map((s) => s.heightPercent).toList();
      for (var i = 1; i < heights.length; i++) {
        expect(heights[i], greaterThan(heights[i - 1]));
      }
    });

    test('a flat day draws a flat row rather than dividing by zero', () {
      final payload = build(['0.10', '0.10', '0.10']);
      expect(payload.slots.map((s) => s.heightPercent).toSet(), hasLength(1));
    });
  });

  group('the words the widget cannot look up', () {
    test('travel with the payload', () {
      final payload = build(['0.05', '0.25']);
      expect(payload.bandLabels['cheap'], 'Barato');
      expect(payload.emptyLabel, 'Aún sin precios');
      // Read by the Siri answer, which runs in an extension that has no
      // access to the app's localisations either.
      expect(payload.cheapestLabel, 'Lo más barato hoy');
    });

    test('survive storage', () {
      final restored = parseWidgetPayload(build(['0.05']).encode())!;
      expect(restored.bandLabels['top'], 'Punta');
      expect(restored.emptyLabel, 'Aún sin precios');
      expect(restored.cheapestLabel, 'Lo más barato hoy');
    });

    test('are absent rather than wrong when nothing was given', () {
      final payload = WidgetPayloadBuilder.build(
        day: '2026-08-02',
        unit: '€/kWh',
        intervals: day(['0.10']),
        updatedAt: DateTime.utc(2026, 8, 1, 22),
      );
      expect(payload.bandLabels, isEmpty);
      expect(payload.emptyLabel, isEmpty);
      expect(payload.cheapestLabel, isEmpty);
    });
  });

  group('surviving storage', () {
    test('round-trips', () {
      final original = build(['0.05', '0.12', '0.25']);
      final restored = parseWidgetPayload(original.encode())!;

      expect(restored.tariffDay, original.tariffDay);
      expect(restored.unit, original.unit);
      expect(restored.slots.length, original.slots.length);
      expect(restored.slots.first.amount, original.slots.first.amount);
      expect(restored.slots.first.band, original.slots.first.band);
      expect(restored.slots.first.startsAt, original.slots.first.startsAt);
      expect(
        restored.slots.first.heightPercent,
        original.slots.first.heightPercent,
      );
    });

    test('a payload from an older version reads as absent, not as a crash', () {
      // This string outlives app versions. A widget that threw on an old one
      // would be permanently blank with no way for the user to clear it.
      for (final broken in ['', 'not json', '{}', '[]', '{"day":1}']) {
        expect(parseWidgetPayload(broken), isNull, reason: broken);
      }
      expect(parseWidgetPayload(null), isNull);
    });
  });

  group('the day ahead', () {
    test('is absent until the prices are published', () {
      final payload = build(['0.10']);

      expect(payload.hasTomorrow, isFalse);
      expect(payload.tomorrowDay, isEmpty);
    });

    test('travels beside today, banded against its own day', () {
      // Today is flat and cheap; tomorrow is flat and dear. Banded together
      // every hour of tomorrow would be "top" and every hour of today
      // "cheap", which is a comparison nobody made.
      final payload = WidgetPayloadBuilder.build(
        day: '2026-08-02',
        unit: '€/kWh',
        intervals: day(['0.10', '0.10']),
        tomorrow: day(['0.40', '0.40']),
        tomorrowDay: '2026-08-03',
        updatedAt: DateTime.utc(2026, 8, 1, 22),
      );

      expect(payload.hasTomorrow, isTrue);
      expect(payload.tomorrowDay, '2026-08-03');
      expect(
        payload.tomorrow.map((s) => s.band).toSet(),
        payload.slots.map((s) => s.band).toSet(),
      );
    });

    test('names no day when there are no prices for it', () {
      final payload = WidgetPayloadBuilder.build(
        day: '2026-08-02',
        unit: '€/kWh',
        intervals: day(['0.10']),
        tomorrowDay: '2026-08-03',
        updatedAt: DateTime.utc(2026, 8, 1, 22),
      );

      // A date with nothing under it would put a button on the widget that
      // turns to an empty page.
      expect(payload.tomorrowDay, isEmpty);
      expect(payload.hasTomorrow, isFalse);
    });

    test('survives storage', () {
      final restored = parseWidgetPayload(
        WidgetPayloadBuilder.build(
          day: '2026-08-02',
          unit: '€/kWh',
          intervals: day(['0.10']),
          tomorrow: day(['0.40']),
          tomorrowDay: '2026-08-03',
          updatedAt: DateTime.utc(2026, 8, 1, 22),
        ).encode(),
      )!;

      expect(restored.tomorrow.single.amount, '0.40');
      expect(restored.tomorrowDay, '2026-08-03');
    });

    test('a payload written before it reads as having none', () {
      final restored = parseWidgetPayload(
        '{"day":"2026-08-02","unit":"","slots":[],"at":0}',
      )!;

      expect(restored.hasTomorrow, isFalse);
    });
  });

  group('the second sink', () {
    const plugin = MethodChannel('home_widget');

    setUp(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(plugin, (_) async => true);
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(plugin, null);
    });

    test('is handed the same string the widget stores', () async {
      // A watch cannot read the App Group, so it is sent the payload instead.
      // Encoding it a second time would be a second place for the two to
      // drift, so it is the same string or the test fails.
      String? seen;
      final publisher = HomeWidgetPublisher(
        iOSAppGroupId: 'group.test',
        onPublished: (payload) async => seen = payload,
      );
      final payload = build(['0.10']);

      await publisher.publish(payload);

      expect(seen, payload.encode());
    });

    test('is optional, and absent by default', () {
      const publisher = HomeWidgetPublisher(iOSAppGroupId: 'group.test');

      expect(publisher.onPublished, isNull);
    });
  });
}
