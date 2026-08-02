import 'dart:ui';

import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/utils/gamma.dart';

/// Utilities for picking foreground colors that are readable on a given
/// background, including under color vision deficiencies.
abstract final class AccessibleForeground {
  /// Returns black or white — whichever provides better WCAG contrast
  /// against [background].
  static Color onBackground(Color background) =>
      Gamma.relativeLuminance(background) > 0.179
          ? const Color(0xFF000000)
          : const Color(0xFFFFFFFF);

  /// Returns black or white that provides better contrast against
  /// [background] as seen by someone with the given [type].
  static Color onBackgroundFor(
    Color background,
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) {
    final simBg = type == DaltonismEnum.none
        ? background
        : ColorTransform.simulate(
            background,
            type,
            severity: severity,
          );
    return onBackground(simBg);
  }

  /// Picks the best foreground from [candidates] that maximizes WCAG
  /// contrast against [background] under the given [type].
  ///
  /// Falls back to black or white if [candidates] is empty.
  static Color bestForeground(
    Color background, {
    List<Color> candidates = const [],
    DaltonismEnum type = DaltonismEnum.none,
    Severity severity = Severity.complete,
  }) {
    final simBg = type == DaltonismEnum.none
        ? background
        : ColorTransform.simulate(
            background,
            type,
            severity: severity,
          );

    if (candidates.isEmpty) return onBackground(simBg);

    var bestColor = candidates.first;
    var bestRatio = 0.0;

    for (final candidate in candidates) {
      final simFg = type == DaltonismEnum.none
          ? candidate
          : ColorTransform.simulate(
              candidate,
              type,
              severity: severity,
            );
      final ratio = Gamma.contrastRatio(simFg, simBg);
      if (ratio > bestRatio) {
        bestRatio = ratio;
        bestColor = candidate;
      }
    }

    // If no candidate passes AA, fall back to black/white
    if (bestRatio < 4.5) {
      final bw = onBackground(simBg);
      if (Gamma.contrastRatio(bw, simBg) > bestRatio) return bw;
    }

    return bestColor;
  }

  /// Returns the minimum font size (in logical pixels) needed for
  /// [foreground] on [background] to pass WCAG AA.
  ///
  /// Returns `null` if even large text (>= 18pt) doesn't pass.
  /// Returns 0 if normal text already passes.
  static double? minimumFontSizeForAA(
    Color foreground,
    Color background,
  ) {
    final ratio = Gamma.contrastRatio(foreground, background);
    if (ratio >= 4.5) return 0; // passes AA at any size
    if (ratio >= 3.0) return 24; // passes AA-large (18pt = 24px)
    return null; // doesn't pass even at large size
  }
}
