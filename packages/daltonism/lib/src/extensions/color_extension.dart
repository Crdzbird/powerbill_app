import 'dart:ui';

import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/naming/color_namer.dart';
import 'package:daltonism/src/utils/color_distance.dart';
import 'package:daltonism/src/utils/gamma.dart';

extension DaltonismColor on Color {
  /// Simulates how this color appears under the given [type].
  Color simulate(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) => ColorTransform.simulate(this, type, severity: severity);

  /// Corrects this color for the given [type] so it becomes
  /// more distinguishable.
  Color correct(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) => ColorTransform.correct(this, type, severity: severity);

  /// Returns a human-readable name for this color.
  String get colorName => ColorNamer.name(this);

  /// Returns a human-readable name with a distance confidence score.
  ({String name, double distance}) get colorNameWithConfidence =>
      ColorNamer.nameWithConfidence(this);

  /// WCAG relative luminance (0.0 = darkest, 1.0 = lightest).
  double get relativeLuminance => Gamma.relativeLuminance(this);

  /// WCAG contrast ratio between this color and [other] (1.0–21.0).
  double contrastRatio(Color other) => Gamma.contrastRatio(this, other);

  /// Whether this color and [other] pass WCAG AA for normal text
  /// (contrast >= 4.5:1).
  bool passesAA(Color other) => contrastRatio(other) >= 4.5;

  /// Whether this color and [other] pass WCAG AAA for normal text
  /// (contrast >= 7.0:1).
  bool passesAAA(Color other) => contrastRatio(other) >= 7.0;

  /// Whether this color is perceptually distinguishable from [other]
  /// under the given [type].
  bool isDistinguishableFrom(
    Color other,
    DaltonismEnum type, {
    Severity severity = Severity.complete,
    double threshold = 30.0,
  }) {
    final simA = ColorTransform.simulate(
      this,
      type,
      severity: severity,
    );
    final simB = ColorTransform.simulate(
      other,
      type,
      severity: severity,
    );
    return ColorDistance.euclidean(simA, simB) >= threshold;
  }

  /// Returns either black or white — whichever provides better contrast
  /// against this color as a background.
  Color get readableForeground =>
      relativeLuminance > 0.179
          ? const Color(0xFF000000)
          : const Color(0xFFFFFFFF);

  /// Returns either black or white that also passes WCAG AA when used
  /// as text on this color as background, under the given [type].
  Color readableForegroundFor(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) {
    final simBg = ColorTransform.simulate(
      this,
      type,
      severity: severity,
    );
    return simBg.relativeLuminance > 0.179
        ? const Color(0xFF000000)
        : const Color(0xFFFFFFFF);
  }

  /// Whether this color is considered "light" (luminance > 0.5).
  bool get isLight => relativeLuminance > 0.5;

  /// Whether this color is considered "dark" (luminance <= 0.5).
  bool get isDark => !isLight;

  /// Converts this color to a hex string like `#FF5733`.
  String toHex({bool includeAlpha = false}) {
    final rr = (r * 255).round().toRadixString(16).padLeft(2, '0');
    final gg = (g * 255).round().toRadixString(16).padLeft(2, '0');
    final bb = (b * 255).round().toRadixString(16).padLeft(2, '0');
    if (includeAlpha) {
      final aa = (a * 255).round().toRadixString(16).padLeft(2, '0');
      return '#$aa$rr$gg$bb'.toUpperCase();
    }
    return '#$rr$gg$bb'.toUpperCase();
  }

  /// Converts to an `rgb(r, g, b)` string.
  String toRgbString() {
    final ri = (r * 255).round();
    final gi = (g * 255).round();
    final bi = (b * 255).round();
    return 'rgb($ri, $gi, $bi)';
  }

  /// Returns the grayscale equivalent of this color using
  /// WCAG luminance weights.
  Color get grayscale {
    final lum = 0.2126 * r + 0.7152 * g + 0.0722 * b;
    return Color.from(alpha: a, red: lum, green: lum, blue: lum);
  }

  /// Inverts this color (per-channel).
  Color get inverted => Color.from(
    alpha: a,
    red: 1.0 - r,
    green: 1.0 - g,
    blue: 1.0 - b,
  );
}
