import 'dart:ui';

import 'package:daltonism/src/color_transform/color_matrix.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/utils/gamma.dart';

/// Provides color simulation and correction for color vision deficiencies.
abstract final class ColorTransform {
  /// Simulates how [color] appears to someone with the given [type].
  ///
  /// When [severity] is less than [Severity.complete], the result is linearly
  /// interpolated between the original and fully-simulated color.
  static Color simulate(
    Color color,
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) {
    if (type == DaltonismEnum.none) return color;

    final matrix = ColorMatrix.matrixFor(type);
    final simulated = _applyMatrix(matrix, color);

    if (severity == Severity.complete) return simulated;

    return _lerp(color, simulated, severity.factor);
  }

  /// Returns a corrected color that compensates for the given [type].
  ///
  /// Uses the Daltonize algorithm: simulates the deficiency, computes the
  /// error between original and simulated, shifts that error into channels
  /// the viewer can perceive, and adds it back to the original.
  static Color correct(
    Color color,
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) {
    if (type == DaltonismEnum.none) return color;

    final simulated = simulate(color, type, severity: severity);

    // Error: what the viewer is missing
    final errR = Gamma.srgbToLinear(color.r) - Gamma.srgbToLinear(simulated.r);
    final errG = Gamma.srgbToLinear(color.g) - Gamma.srgbToLinear(simulated.g);
    final errB = Gamma.srgbToLinear(color.b) - Gamma.srgbToLinear(simulated.b);

    // Shift the error into visible channels
    final shift = ColorMatrix.correctionShiftFor(type);
    final shiftR = shift[0] * errR + shift[1] * errG + shift[2] * errB;
    final shiftG = shift[3] * errR + shift[4] * errG + shift[5] * errB;
    final shiftB = shift[6] * errR + shift[7] * errG + shift[8] * errB;

    // Add shifted error back to the original
    final corrR = Gamma.linearToSrgb(
      (Gamma.srgbToLinear(color.r) + shiftR).clamp(0.0, 1.0),
    );
    final corrG = Gamma.linearToSrgb(
      (Gamma.srgbToLinear(color.g) + shiftG).clamp(0.0, 1.0),
    );
    final corrB = Gamma.linearToSrgb(
      (Gamma.srgbToLinear(color.b) + shiftB).clamp(0.0, 1.0),
    );

    return Color.from(
      alpha: color.a,
      red: corrR,
      green: corrG,
      blue: corrB,
    );
  }

  /// Builds a 5x4 `ColorFilter` matrix for use with `ColorFiltered` widget.
  ///
  /// This enables GPU-accelerated simulation of an entire widget subtree.
  static List<double> colorFilterMatrix(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) {
    if (type == DaltonismEnum.none) {
      return [
        1, 0, 0, 0, 0, //
        0, 1, 0, 0, 0, //
        0, 0, 1, 0, 0, //
        0, 0, 0, 1, 0, //
      ];
    }

    final m = ColorMatrix.matrixFor(type);
    final f = severity.factor;

    // Interpolate between identity and the simulation matrix
    final r0 = _lerpD(1, m[0], f);
    final r1 = _lerpD(0, m[1], f);
    final r2 = _lerpD(0, m[2], f);
    final g0 = _lerpD(0, m[3], f);
    final g1 = _lerpD(1, m[4], f);
    final g2 = _lerpD(0, m[5], f);
    final b0 = _lerpD(0, m[6], f);
    final b1 = _lerpD(0, m[7], f);
    final b2 = _lerpD(1, m[8], f);

    // 5x4 matrix for ColorFilter.matrix (row-major, RGBA + offset column)
    return [
      r0, r1, r2, 0, 0, //
      g0, g1, g2, 0, 0, //
      b0, b1, b2, 0, 0, //
      0, 0, 0, 1, 0, //
    ];
  }

  // --- Private helpers ---

  static Color _applyMatrix(List<double> m, Color c) {
    final lr = Gamma.srgbToLinear(c.r);
    final lg = Gamma.srgbToLinear(c.g);
    final lb = Gamma.srgbToLinear(c.b);

    final r =
        Gamma.linearToSrgb((m[0] * lr + m[1] * lg + m[2] * lb).clamp(0, 1));
    final g =
        Gamma.linearToSrgb((m[3] * lr + m[4] * lg + m[5] * lb).clamp(0, 1));
    final b =
        Gamma.linearToSrgb((m[6] * lr + m[7] * lg + m[8] * lb).clamp(0, 1));

    return Color.from(alpha: c.a, red: r, green: g, blue: b);
  }

  static Color _lerp(Color a, Color b, double t) => Color.from(
    alpha: a.a,
    red: _lerpD(a.r, b.r, t),
    green: _lerpD(a.g, b.g, t),
    blue: _lerpD(a.b, b.b, t),
  );

  static double _lerpD(double a, double b, double t) => a + (b - a) * t;
}
