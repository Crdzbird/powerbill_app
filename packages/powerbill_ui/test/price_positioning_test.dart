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
}
