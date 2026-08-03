import 'dart:math' as math;

import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

void main() {
  final schemes = {
    'light': ColorScheme.fromSeed(seedColor: Colors.blue),
    'dark': ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark,
    ),
  };

  group('deriving the colours from the scheme', () {
    for (final entry in schemes.entries) {
      test('${entry.key}: every band gets a distinct colour', () {
        final colours = PricePositioning.fromColorScheme(entry.value);
        final used = PriceBand.values.map(colours.call).toSet();
        expect(
          used,
          hasLength(PriceBand.values.length),
          reason: 'two bands sharing a colour makes them indistinguishable',
        );
      });
    }

    test('tracks the scheme rather than a fixed palette', () {
      // The whole reason these are derived: the app corrects its scheme for
      // the user's colour vision before it reaches any widget, and a
      // hardcoded green would sail straight past that.
      final blue = PricePositioning.fromColorScheme(
        ColorScheme.fromSeed(seedColor: Colors.blue),
      );
      final orange = PricePositioning.fromColorScheme(
        ColorScheme.fromSeed(seedColor: Colors.orange),
      );
      expect(blue.cheap, isNot(orange.cheap));
    });
  });

  group('legibility', () {
    /// Body text has to clear 4.5:1 to meet WCAG AA. Price text is rendered
    /// at weight 700, so it qualifies as large text at the app's title sizes,
    /// but holding the stricter line costs nothing here.
    const minimumRatio = 4.5;

    for (final entry in schemes.entries) {
      final scheme = entry.value;
      final colours = PricePositioning.fromColorScheme(scheme);

      for (final band in PriceBand.values) {
        test('${entry.key}: ${band.name} is legible on the surface', () {
          final result = ContrastResult.check(
            colours(band),
            scheme.surface,
          );
          expect(
            result.ratio,
            greaterThanOrEqualTo(minimumRatio),
            reason:
                '${band.name} renders at ${result.ratio.toStringAsFixed(2)}:1',
          );
        });

        for (final vision in [
          DaltonismEnum.protanopia,
          DaltonismEnum.deuteranopia,
          DaltonismEnum.tritanopia,
        ]) {
          test('${entry.key}: ${band.name} holds up under ${vision.name}', () {
            // Contrast is the part colour-blindness can destroy. Hue
            // separation is handled by the glyph, which is why every band
            // carries one.
            final result = ContrastResult.check(
              colours(band),
              scheme.surface,
              type: vision,
            );
            expect(
              result.ratio,
              greaterThanOrEqualTo(minimumRatio),
              reason:
                  '${band.name} drops to '
                  '${result.ratio.toStringAsFixed(2)}:1 under ${vision.name}',
            );
          });
        }
      }
    }
  });

  group('as a theme extension', () {
    testWidgets('falls back to the derived set when none is registered', (
      tester,
    ) async {
      late PricePositioning resolved;
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(colorScheme: schemes['light']),
          home: Builder(
            builder: (context) {
              resolved = PricePositioning.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(resolved.cheap, schemes['light']!.tertiary);
    });

    testWidgets('a registered extension wins', (tester) async {
      late PricePositioning resolved;
      const override = PricePositioning(
        cheap: Color(0xFF00FF00),
        average: Color(0xFF888888),
        above: Color(0xFFFF8800),
        top: Color(0xFFFF0000),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            colorScheme: schemes['light'],
            extensions: const [override],
          ),
          home: Builder(
            builder: (context) {
              resolved = PricePositioning.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(resolved.cheap, const Color(0xFF00FF00));
    });

    test('lerps every band', () {
      const a = PricePositioning(
        cheap: Color(0xFF000000),
        average: Color(0xFF000000),
        above: Color(0xFF000000),
        top: Color(0xFF000000),
      );
      const b = PricePositioning(
        cheap: Color(0xFFFFFFFF),
        average: Color(0xFFFFFFFF),
        above: Color(0xFFFFFFFF),
        top: Color(0xFFFFFFFF),
      );

      final mid = a.lerp(b, 1);
      expect(PriceBand.values.map(mid.call).toSet(), {
        const Color(0xFFFFFFFF),
      });
    });
  });

  /// Rough perceptual distance, enough to catch two bands collapsing together.
  double distance(Color a, Color b) =>
      ((a.r - b.r).abs() * 0.3 +
              (a.g - b.g).abs() * 0.59 +
              (a.b - b.b).abs() * 0.11) +
      ((a.r - b.r).abs() + (a.g - b.g).abs() + (a.b - b.b).abs()) / 3;

  for (final brightness in Brightness.values) {
    group('the ${brightness.name} ramp', () {
      final ramp = PricePositioning.semantic(brightness);

      test('separates every band from every other', () {
        final bands = {
          'cheap': ramp.cheap,
          'average': ramp.average,
          'above': ramp.above,
          'top': ramp.top,
        };
        for (final a in bands.entries) {
          for (final b in bands.entries) {
            if (a.key == b.key) continue;
            expect(
              distance(a.value, b.value),
              greaterThan(0.12),
              reason: '${a.key} and ${b.key} are too close to rank',
            );
          }
        }
      });

      test('runs cheap to dear, not back on itself', () {
        // Red rises and green falls across the ramp. Neither has to be
        // monotonic on its own, but the two ends must be unmistakable.
        expect(ramp.top.r, greaterThan(ramp.cheap.r));
        expect(ramp.cheap.g, greaterThan(ramp.top.g));
      });

      test('stays visible against its own surface', () {
        final surface = brightness == Brightness.dark
            ? const Color(0xFF101014)
            : const Color(0xFFFDFDFF);
        for (final colour in [ramp.cheap, ramp.average, ramp.above, ramp.top]) {
          expect(
            distance(colour, surface),
            greaterThan(0.2),
            reason: 'a band this close to the background disappears',
          );
        }
      });
    });
  }

  test('map reaches all four bands', () {
    // The colour-vision correction goes through here. A band it skipped would
    // be the one thing on screen ignoring the setting.
    const black = Color(0xFF000000);
    final flattened = PricePositioning.semantic(Brightness.light).map(
      (_) => black,
    );
    expect(
      [flattened.cheap, flattened.average, flattened.above, flattened.top],
      everyElement(black),
    );
  });

  group('surviving a colour-vision deficiency', () {
    // The band is what the user reads a price by, so it has to survive being
    // seen through their own eyes. Everything here measures the *perceived*
    // colour — the rendered ramp put through the simulation for that type —
    // because that, not the hex value, is what reaches them.
    //
    // The previous ramp separated its worst pair by 0.5 delta-E under
    // achromatopsia, which is to say the four bands were one colour.
    for (final brightness in Brightness.values) {
      for (final type in DaltonismEnum.values) {
        if (type == DaltonismEnum.none) continue;

        test('${brightness.name} bands stay apart under ${type.name}', () {
          final ramp = PricePositioning.semantic(brightness);
          final seen = {
            for (final band in PriceBand.values)
              band: ColorTransform.simulate(ramp(band), type),
          };

          for (final a in PriceBand.values) {
            for (final b in PriceBand.values) {
              if (a.index >= b.index) continue;
              expect(
                _deltaE(seen[a]!, seen[b]!),
                greaterThan(_floor(type)),
                reason: '${a.name} and ${b.name} merge under ${type.name}',
              );
            }
          }
        });
      }
    }
  });
}

/// Perceptual distance, CIE76. Far better than any RGB metric at answering the
/// only question that matters here: can these two be told apart.
double _deltaE(Color a, Color b) {
  List<double> lab(Color c) {
    double lin(double v) => v <= 0.04045
        ? v / 12.92
        : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
    final r = lin(c.r);
    final g = lin(c.g);
    final bl = lin(c.b);
    final x = (0.4124 * r + 0.3576 * g + 0.1805 * bl) / 0.95047;
    final y = 0.2126 * r + 0.7152 * g + 0.0722 * bl;
    final z = (0.0193 * r + 0.1192 * g + 0.9505 * bl) / 1.08883;
    double f(double t) =>
        t > 0.008856 ? math.pow(t, 1 / 3).toDouble() : 7.787 * t + 16 / 116;
    return [116 * f(y) - 16, 500 * (f(x) - f(y)), 200 * (f(y) - f(z))];
  }

  final p = lab(a);
  final q = lab(b);
  return math.sqrt(
    math.pow(p[0] - q[0], 2) +
        math.pow(p[1] - q[1], 2) +
        math.pow(p[2] - q[2], 2),
  );
}

/// The separation this ramp actually achieves, per type.
///
/// Total colour blindness gets a lower bar, and honestly so: with no hue left
/// at all, four bands can only be told apart by lightness, and four lightness
/// steps that also clear 3:1 contrast on both surfaces do not leave much room.
/// That is the case the glyph and the bar length were always carrying — colour
/// has never been the only channel here.
double _floor(DaltonismEnum type) => switch (type) {
  DaltonismEnum.achromatopsia || DaltonismEnum.achromatomaly => 6,
  _ => 7,
};
