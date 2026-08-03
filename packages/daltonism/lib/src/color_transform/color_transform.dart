import 'dart:ui';

import 'package:daltonism/src/color_transform/color_matrix.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/utils/gamma.dart';

/// Provides color simulation and correction for color vision deficiencies.
abstract final class ColorTransform {
  /// Simulates how [color] appears to someone with the given [type].
  ///
  /// Below [Severity.complete] the result is interpolated between the original
  /// and the fully-simulated colour **in linear light**, not on the encoded
  /// channels. Two reasons, and they are the same reason twice.
  ///
  /// Blending partial vision is a blend of light, so it belongs in the space
  /// where light adds. And blending in linear is algebraically identical to
  /// interpolating the matrix itself between identity and the full transform —
  /// `lerp(I, M, f) · v == lerp(v, M · v, f)` — which is how the anomalous
  /// trichromacy literature derives its partial matrices, and what
  /// [colorFilterMatrix] has always done. Interpolating on encoded channels
  /// agreed with neither: at half severity it put protanopic red two dozen
  /// levels off.
  static Color simulate(
    Color color,
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) {
    if (type == DaltonismEnum.none) return color;

    final matrix = ColorMatrix.matrixFor(type);
    if (severity == Severity.complete) return _applyMatrix(matrix, color);

    return _applyMatrix(
      _lerpMatrix(ColorMatrix.identity, matrix, severity.factor),
      color,
    );
  }

  /// Returns a corrected color that compensates for the given [type].
  ///
  /// Daltonize: simulate the deficiency, take the error between the original
  /// and the simulation, redistribute it into channels the viewer can still
  /// tell apart, and add it back.
  ///
  /// The error and the shift are computed on the **encoded** channels, unlike
  /// the simulation itself, which is linear. That is deliberate rather than
  /// sloppy: the 0.7 coefficients in the shift matrices are empirical, taken
  /// from implementations that work on gamma-encoded RGB, and applying them to
  /// linear values does not apply them at the strength they were chosen for.
  /// It cost real chroma — protanopic red used to correct to a washed-out pink
  /// instead of the saturated magenta the algorithm intends, and the whole
  /// point of correcting is to keep colours apart.
  static Color correct(
    Color color,
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) {
    if (type == DaltonismEnum.none) return color;

    final simulated = simulate(color, type, severity: severity);

    // What the viewer is missing.
    final errR = color.r - simulated.r;
    final errG = color.g - simulated.g;
    final errB = color.b - simulated.b;

    // Where they can still see it. Not clamped: a negative shift is how a
    // channel gets taken away to make room for another.
    final shift = ColorMatrix.correctionShiftFor(type);
    final shiftR = shift[0] * errR + shift[1] * errG + shift[2] * errB;
    final shiftG = shift[3] * errR + shift[4] * errG + shift[5] * errB;
    final shiftB = shift[6] * errR + shift[7] * errG + shift[8] * errB;

    return Color.from(
      alpha: color.a,
      red: (color.r + shiftR).clamp(0.0, 1.0),
      green: (color.g + shiftG).clamp(0.0, 1.0),
      blue: (color.b + shiftB).clamp(0.0, 1.0),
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

  static List<double> _lerpMatrix(
    List<double> a,
    List<double> b,
    double t,
  ) => [
    for (var i = 0; i < 9; i++) _lerpD(a[i], b[i], t),
  ];

  static double _lerpD(double a, double b, double t) => a + (b - a) * t;
}
