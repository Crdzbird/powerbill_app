import 'dart:math' as math;
import 'dart:ui';

import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/utils/gamma.dart';

/// Perceptual color distance utilities.
abstract final class ColorDistance {
  /// Euclidean distance in RGB space (0–441.67 range).
  static double euclidean(Color a, Color b) {
    final dr = (a.r - b.r) * 255;
    final dg = (a.g - b.g) * 255;
    final db = (a.b - b.b) * 255;
    return math.sqrt(dr * dr + dg * dg + db * db);
  }

  /// Weighted Euclidean distance that accounts for human eye sensitivity.
  ///
  /// Green is weighted most heavily, matching human perception.
  static double weighted(Color a, Color b) {
    final dr = (a.r - b.r) * 255;
    final dg = (a.g - b.g) * 255;
    final db = (a.b - b.b) * 255;
    return math.sqrt(
      0.299 * dr * dr + 0.587 * dg * dg + 0.114 * db * db,
    );
  }

  /// CIE76 Delta E approximation using a simplified Lab conversion.
  ///
  /// A Delta E of:
  /// - < 1.0 — not perceptible by human eyes
  /// - 1–2 — perceptible through close observation
  /// - 2–10 — perceptible at a glance
  /// - 11–49 — colors are more similar than opposite
  /// - 100 — exact opposite colors
  static double deltaE(Color a, Color b) {
    final labA = _toLab(a);
    final labB = _toLab(b);
    final dl = labA.$1 - labB.$1;
    final da = labA.$2 - labB.$2;
    final db = labA.$3 - labB.$3;
    return math.sqrt(dl * dl + da * da + db * db);
  }

  /// Returns the distance between two colors as perceived under the
  /// given [type].
  static double underDeficiency(
    Color a,
    Color b,
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) {
    final simA = ColorTransform.simulate(a, type, severity: severity);
    final simB = ColorTransform.simulate(b, type, severity: severity);
    return deltaE(simA, simB);
  }

  /// Returns a similarity score between 0.0 (identical) and 1.0
  /// (maximally different).
  static double similarity(Color a, Color b) {
    const maxDist = 441.67; // sqrt(255² × 3)
    return 1.0 - (euclidean(a, b) / maxDist).clamp(0.0, 1.0);
  }

  // -- Simplified CIE Lab conversion --

  static (double, double, double) _toLab(Color c) {
    // sRGB → linear → XYZ (D65)
    final r = Gamma.srgbToLinear(c.r);
    final g = Gamma.srgbToLinear(c.g);
    final b = Gamma.srgbToLinear(c.b);

    var x = (0.4124564 * r + 0.3575761 * g + 0.1804375 * b) / 0.95047;
    var y = (0.2126729 * r + 0.7151522 * g + 0.0721750 * b) / 1.00000;
    var z = (0.0193339 * r + 0.0591009 * g + 0.9503041 * b) / 1.08883;

    x = _labF(x);
    y = _labF(y);
    z = _labF(z);

    final l = 116 * y - 16;
    final a = 500 * (x - y);
    final bVal = 200 * (y - z);

    return (l, a, bVal);
  }

  static double _labF(double t) =>
      t > 0.008856
          ? math.pow(t, 1 / 3).toDouble()
          : (7.787 * t) + (16 / 116);
}
