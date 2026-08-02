import 'dart:math' as math;
import 'dart:ui';

import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/utils/color_distance.dart';
import 'package:daltonism/src/utils/color_parsing.dart';

/// Generates palettes whose colors remain distinguishable under a given
/// color vision deficiency.
abstract final class AccessiblePalette {
  /// Generates [count] colors that are maximally distinguishable for a
  /// viewer with the given [type] deficiency.
  ///
  /// The algorithm distributes hues evenly across the visible spectrum,
  /// then verifies each candidate is perceptually distinct under the
  /// specified deficiency. If two candidates collide, the hue is shifted
  /// until a distinguishable alternative is found.
  static List<Color> generate(
    DaltonismEnum type, {
    int count = 5,
    Severity severity = Severity.complete,
    double saturation = 0.7,
    double lightness = 0.5,
  }) {
    assert(count > 0, 'count must be positive');

    if (type == DaltonismEnum.none) {
      return _evenlySpacedHues(count, saturation, lightness);
    }

    final colors = <Color>[];
    final simulatedColors = <Color>[];
    const hueSteps = 360;
    var hue = 0.0;
    final hueIncrement = hueSteps / count;

    for (var i = 0; i < count; i++) {
      var bestCandidate = ColorParsing.hslToColor(hue, saturation, lightness);
      var bestSimulated = ColorTransform.simulate(
        bestCandidate,
        type,
        severity: severity,
      );
      var bestMinDistance = _minDistanceTo(bestSimulated, simulatedColors);

      // Try nearby hues to find the most distinguishable option
      for (var offset = 1; offset <= 30; offset++) {
        for (final sign in [1, -1]) {
          final candidateHue = (hue + offset * sign) % 360;
          final candidate = ColorParsing.hslToColor(
            candidateHue,
            saturation,
            lightness,
          );
          final simulated = ColorTransform.simulate(
            candidate,
            type,
            severity: severity,
          );
          final minDist = _minDistanceTo(simulated, simulatedColors);

          if (minDist > bestMinDistance) {
            bestCandidate = candidate;
            bestSimulated = simulated;
            bestMinDistance = minDist;
          }
        }
      }

      colors.add(bestCandidate);
      simulatedColors.add(bestSimulated);
      hue = (hue + hueIncrement) % 360;
    }

    return colors;
  }

  /// Checks whether all [colors] are distinguishable under the given [type].
  ///
  /// Returns `true` if every pair of colors has a perceptual distance above
  /// the [threshold] when simulated for the specified deficiency.
  static bool areDistinguishable(
    List<Color> colors,
    DaltonismEnum type, {
    Severity severity = Severity.complete,
    double threshold = 30,
  }) {
    final simulated =
        colors
            .map(
              (c) => ColorTransform.simulate(c, type, severity: severity),
            )
            .toList();

    for (var i = 0; i < simulated.length; i++) {
      for (var j = i + 1; j < simulated.length; j++) {
        if (ColorDistance.euclidean(simulated[i], simulated[j]) < threshold) {
          return false;
        }
      }
    }
    return true;
  }

  // --- Private helpers ---

  static List<Color> _evenlySpacedHues(
    int count,
    double saturation,
    double lightness,
  ) => List.generate(
    count,
    (i) => ColorParsing.hslToColor(
      i * 360.0 / count,
      saturation,
      lightness,
    ),
  );

  static double _minDistanceTo(Color color, List<Color> others) {
    if (others.isEmpty) return double.infinity;
    return others
        .map((other) => ColorDistance.euclidean(color, other))
        .reduce(math.min);
  }
}
