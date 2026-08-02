import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:flutter/material.dart';

/// Generates a [ColorScheme] from a seed color that is optimized for
/// a specific color vision deficiency from the start.
///
/// Unlike `DaltonismColorScheme.applyDaltonism` which corrects an
/// existing scheme after the fact, this generator builds a scheme
/// whose hues are already chosen to be maximally distinguishable
/// under the given deficiency.
abstract final class AdaptiveColorScheme {
  /// Generates a [ColorScheme] from [seedColor] that is optimized for
  /// viewers with the given [type] deficiency.
  ///
  /// The seed hue is shifted into a range that remains distinguishable,
  /// then Material 3's [ColorScheme.fromSeed] is used to derive the
  /// full scheme.
  static ColorScheme generate({
    required Color seedColor,
    required DaltonismEnum type,
    Brightness brightness = Brightness.light,
    Severity severity = Severity.complete,
  }) {
    if (type == DaltonismEnum.none) {
      return ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: brightness,
      );
    }

    final safeSeed = _shiftToSafeHue(seedColor, type, severity);

    return ColorScheme.fromSeed(
      seedColor: safeSeed,
      brightness: brightness,
    );
  }

  /// Generates both light and dark schemes optimized for the given [type].
  static ({ColorScheme light, ColorScheme dark}) generatePair({
    required Color seedColor,
    required DaltonismEnum type,
    Severity severity = Severity.complete,
  }) => (
    light: generate(
      seedColor: seedColor,
      type: type,
      severity: severity,
    ),
    dark: generate(
      seedColor: seedColor,
      type: type,
      brightness: Brightness.dark,
      severity: severity,
    ),
  );

  /// Shifts the hue of [color] into a range that is safe for [type].
  static Color _shiftToSafeHue(
    Color color,
    DaltonismEnum type,
    Severity severity,
  ) {
    final hsl = HSLColor.fromColor(color);

    // Find the hue that maximizes the distance between the simulated
    // seed and its complementary color under the given deficiency.
    var bestHue = hsl.hue;
    var bestDistance = 0.0;

    for (var h = 0.0; h < 360; h += 5) {
      final candidate = hsl.withHue(h).toColor();
      final complement = hsl.withHue((h + 180) % 360).toColor();

      final simCandidate = ColorTransform.simulate(
        candidate,
        type,
        severity: severity,
      );
      final simComplement = ColorTransform.simulate(
        complement,
        type,
        severity: severity,
      );

      final dist = _perceptualDistance(simCandidate, simComplement);
      if (dist > bestDistance) {
        bestDistance = dist;
        bestHue = h;
      }
    }

    // Prefer the original hue if it's close enough to the best option
    final originalCandidate = hsl.toColor();
    final originalComplement =
        hsl.withHue((hsl.hue + 180) % 360).toColor();
    final simOrig = ColorTransform.simulate(
      originalCandidate,
      type,
      severity: severity,
    );
    final simOrigComp = ColorTransform.simulate(
      originalComplement,
      type,
      severity: severity,
    );
    final origDist = _perceptualDistance(simOrig, simOrigComp);

    // Use the original hue if it achieves at least 80% of the best
    if (origDist >= bestDistance * 0.8) return color;

    return hsl.withHue(bestHue).toColor();
  }

  static double _perceptualDistance(Color a, Color b) {
    // Weighted Euclidean distance (human eye is more sensitive to green)
    final dr = (a.r - b.r) * 255 * 0.30;
    final dg = (a.g - b.g) * 255 * 0.59;
    final db = (a.b - b.b) * 255 * 0.11;
    return dr * dr + dg * dg + db * db;
  }
}
