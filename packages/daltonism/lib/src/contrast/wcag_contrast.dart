import 'dart:ui';

import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/utils/gamma.dart';

/// WCAG 2.1 contrast-ratio conformance levels.
enum WcagLevel {
  /// Does not meet minimum contrast requirements.
  fail,

  /// Meets WCAG AA for large text (>= 3.0:1).
  aaLarge,

  /// Meets WCAG AA for normal text (>= 4.5:1).
  aa,

  /// Meets WCAG AAA for large text (>= 4.5:1).
  aaaLarge,

  /// Meets WCAG AAA for normal text (>= 7.0:1).
  aaa,
}

/// Result of a WCAG contrast check between two colors.
class ContrastResult {
  const ContrastResult._({
    required this.ratio,
    required this.foreground,
    required this.background,
    required this.daltonismType,
  });

  /// Checks the contrast between [foreground] and [background] as perceived
  /// under the given color vision [type].
  ///
  /// When [type] is [DaltonismEnum.none], the raw colors are evaluated.
  factory ContrastResult.check(
    Color foreground,
    Color background, {
    DaltonismEnum type = DaltonismEnum.none,
    Severity severity = Severity.complete,
  }) {
    final fg = type == DaltonismEnum.none
        ? foreground
        : ColorTransform.simulate(
            foreground,
            type,
            severity: severity,
          );
    final bg = type == DaltonismEnum.none
        ? background
        : ColorTransform.simulate(
            background,
            type,
            severity: severity,
          );

    final ratio = Gamma.contrastRatio(fg, bg);
    return ContrastResult._(
      ratio: ratio,
      foreground: fg,
      background: bg,
      daltonismType: type,
    );
  }

  /// The contrast ratio (1.0 to 21.0).
  final double ratio;

  /// The foreground color (possibly simulated).
  final Color foreground;

  /// The background color (possibly simulated).
  final Color background;

  /// The deficiency type used for simulation, or [DaltonismEnum.none].
  final DaltonismEnum daltonismType;

  /// Whether the ratio meets WCAG AA for normal text (>= 4.5:1).
  bool get passesAA => ratio >= 4.5;

  /// Whether the ratio meets WCAG AA for large text (>= 3.0:1).
  bool get passesAALarge => ratio >= 3.0;

  /// Whether the ratio meets WCAG AAA for normal text (>= 7.0:1).
  bool get passesAAA => ratio >= 7.0;

  /// Whether the ratio meets WCAG AAA for large text (>= 4.5:1).
  bool get passesAAALarge => ratio >= 4.5;

  /// The highest conformance level achieved.
  WcagLevel get level {
    if (ratio >= 7.0) return WcagLevel.aaa;
    if (ratio >= 4.5) return WcagLevel.aa;
    if (ratio >= 3.0) return WcagLevel.aaLarge;
    return WcagLevel.fail;
  }

  /// Checks contrast across all deficiency types and returns results
  /// for each, making it easy to find the worst-case scenario.
  static Map<DaltonismEnum, ContrastResult> checkAll(
    Color foreground,
    Color background, {
    Severity severity = Severity.complete,
  }) => {
    for (final type in DaltonismEnum.values)
      type: ContrastResult.check(
        foreground,
        background,
        type: type,
        severity: severity,
      ),
  };

  /// Returns the deficiency type that produces the worst (lowest)
  /// contrast ratio between [foreground] and [background].
  static ContrastResult worstCase(
    Color foreground,
    Color background, {
    Severity severity = Severity.complete,
  }) {
    final all = checkAll(foreground, background, severity: severity);
    return all.values.reduce(
      (a, b) => a.ratio < b.ratio ? a : b,
    );
  }
}
