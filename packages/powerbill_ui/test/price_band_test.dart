import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A plausible Spanish day: a cheap night, an average morning, an expensive
/// evening peak.
PriceBand band(double value) =>
    PriceBand.of(value, min: 0.05, max: 0.25, average: 0.12);

void main() {
  group('banding a price within its day', () {
    test('reads the ends as cheap and top', () {
      expect(band(0.05), PriceBand.cheap);
      expect(band(0.25), PriceBand.top);
    });

    test('reads the average as average', () {
      expect(band(0.12), PriceBand.average);
    });

    test('separates merely expensive from the peak', () {
      expect(band(0.17), PriceBand.above);
      expect(band(0.21), PriceBand.top);
    });

    test('never skips a band as the price rises', () {
      // Walking the whole range must produce cheap, average, above, top in
      // that order and no other — a band that appears twice, or out of order,
      // means the thresholds cross.
      final seen = <PriceBand>[];
      for (var value = 0.05; value <= 0.25; value += 0.001) {
        final current = band(value);
        if (seen.isEmpty || seen.last != current) seen.add(current);
      }
      expect(seen, PriceBand.values);
    });
  });

  group('a day with no spread', () {
    test('is average throughout, rather than all cheap or all dear', () {
      // Every hour the same price: there is no cheap hour to point at, and
      // claiming one would send people to run the dishwasher for nothing.
      expect(
        PriceBand.of(0.10, min: 0.10, max: 0.10, average: 0.10),
        PriceBand.average,
      );
    });

    test('survives max below min without dividing by a negative', () {
      expect(
        PriceBand.of(0.10, min: 0.20, max: 0.10, average: 0.15),
        PriceBand.average,
      );
    });
  });

  group('negative prices', () {
    test('band as cheap, because they are', () {
      // Spanish wholesale prices go negative on windy Sundays. This is the
      // case that broke the old display, so it is worth pinning.
      expect(
        PriceBand.of(-0.02, min: -0.02, max: 0.18, average: 0.09),
        PriceBand.cheap,
      );
    });
  });

  group('the glyphs', () {
    test('are all distinct, since they carry the meaning alone', () {
      final glyphs = PriceBand.values.map((b) => b.glyph).toList();
      expect(glyphs.toSet(), hasLength(glyphs.length));
    });

    test('are never empty', () {
      for (final value in PriceBand.values) {
        expect(value.glyph, isNotEmpty, reason: value.name);
      }
    });
  });
}
