import 'dart:ui';

import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/utils/color_distance.dart';

/// Result of validating a color pair for confusability.
class ColorPairResult {
  const ColorPairResult._({
    required this.colorA,
    required this.colorB,
    required this.confusableUnder,
    required this.distances,
  });

  /// First color in the pair.
  final Color colorA;

  /// Second color in the pair.
  final Color colorB;

  /// Deficiency types under which the two colors become confusable
  /// (distance below threshold).
  final List<DaltonismEnum> confusableUnder;

  /// The Euclidean RGB distance for each deficiency type.
  final Map<DaltonismEnum, double> distances;

  /// Whether the pair is safe (distinguishable) under all deficiency types.
  bool get isSafe => confusableUnder.isEmpty;
}

/// Validates whether color pairs remain distinguishable under color vision
/// deficiencies.
abstract final class ColorPairValidator {
  /// Default distance threshold below which two colors are considered
  /// confusable. 30 in 0–255 RGB space is a conservative threshold.
  static const defaultThreshold = 30.0;

  /// Returns the deficiency types under which [a] and [b] become confusable.
  static ColorPairResult validate(
    Color a,
    Color b, {
    Severity severity = Severity.complete,
    double threshold = defaultThreshold,
  }) {
    final confusable = <DaltonismEnum>[];
    final distances = <DaltonismEnum, double>{};

    for (final type in DaltonismEnum.values) {
      final simA = type == DaltonismEnum.none
          ? a
          : ColorTransform.simulate(a, type, severity: severity);
      final simB = type == DaltonismEnum.none
          ? b
          : ColorTransform.simulate(b, type, severity: severity);

      final dist = ColorDistance.euclidean(simA, simB);
      distances[type] = dist;

      if (type != DaltonismEnum.none && dist < threshold) {
        confusable.add(type);
      }
    }

    return ColorPairResult._(
      colorA: a,
      colorB: b,
      confusableUnder: confusable,
      distances: distances,
    );
  }

  /// Validates a full list of colors pairwise. Returns only the pairs that
  /// are confusable under at least one deficiency type.
  static List<ColorPairResult> validatePalette(
    List<Color> colors, {
    Severity severity = Severity.complete,
    double threshold = defaultThreshold,
  }) {
    final results = <ColorPairResult>[];
    for (var i = 0; i < colors.length; i++) {
      for (var j = i + 1; j < colors.length; j++) {
        final result = validate(
          colors[i],
          colors[j],
          severity: severity,
          threshold: threshold,
        );
        if (!result.isSafe) results.add(result);
      }
    }
    return results;
  }
}
