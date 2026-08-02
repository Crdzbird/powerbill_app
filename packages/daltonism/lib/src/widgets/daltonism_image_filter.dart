import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:flutter/widgets.dart';

/// Applies a color vision deficiency simulation or correction filter
/// to images and decorated containers.
///
/// Unlike `DaltonismSimulator` which simulates how things *look* to a
/// color-blind user, this widget *corrects* the image to make it more
/// distinguishable for the user.
///
/// Works with any widget subtree, but is particularly useful for wrapping
/// [Image], [DecoratedBox], and other raster-content widgets.
///
/// ```dart
/// DaltonismImageFilter(
///   type: DaltonismEnum.deuteranopia,
///   mode: DaltonismFilterMode.correct,
///   child: Image.asset('assets/chart.png'),
/// )
/// ```
class DaltonismImageFilter extends StatelessWidget {
  const DaltonismImageFilter({
    required this.type,
    required this.child,
    this.severity = Severity.complete,
    this.mode = DaltonismFilterMode.simulate,
    this.enabled = true,
    super.key,
  });

  /// The color vision deficiency type to apply.
  final DaltonismEnum type;

  /// How strongly the filter is applied.
  final Severity severity;

  /// Whether to simulate the deficiency or correct for it.
  final DaltonismFilterMode mode;

  /// Whether the filter is active.
  final bool enabled;

  /// The widget subtree to filter.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!enabled || type == DaltonismEnum.none) return child;

    final matrix = switch (mode) {
      DaltonismFilterMode.simulate => ColorTransform.colorFilterMatrix(
        type,
        severity: severity,
      ),
      DaltonismFilterMode.correct => _correctionMatrix(type, severity),
    };

    return ColorFiltered(
      colorFilter: ColorFilter.matrix(matrix),
      child: child,
    );
  }

  /// Builds an approximate correction matrix.
  ///
  /// True per-pixel Daltonize correction requires per-pixel computation
  /// that isn't possible with a single 5x4 matrix. This approximation
  /// boosts the channels that the deficiency weakens.
  static List<double> _correctionMatrix(
    DaltonismEnum type,
    Severity severity,
  ) {
    final f = severity.factor;

    final (rBoost, gBoost, bBoost) = switch (type) {
      DaltonismEnum.protanomaly ||
      DaltonismEnum.protanopia => (0.0, 0.3, 0.3),
      DaltonismEnum.deuteranomaly ||
      DaltonismEnum.deuteranopia => (0.3, 0.0, 0.3),
      DaltonismEnum.tritanomaly ||
      DaltonismEnum.tritanopia => (0.3, 0.3, 0.0),
      DaltonismEnum.achromatopsia ||
      DaltonismEnum.achromatomaly => (0.15, 0.15, 0.15),
      DaltonismEnum.none => (0.0, 0.0, 0.0),
    };

    // Boost missing channels while keeping the matrix normalized
    return [
      1 + rBoost * f, gBoost * f * 0.1, bBoost * f * 0.1, 0, 0, //
      rBoost * f * 0.1, 1 + gBoost * f, bBoost * f * 0.1, 0, 0, //
      rBoost * f * 0.1, gBoost * f * 0.1, 1 + bBoost * f, 0, 0, //
      0, 0, 0, 1, 0, //
    ];
  }
}

/// Determines whether the filter simulates a deficiency or corrects for it.
enum DaltonismFilterMode {
  /// Shows how the content looks to someone with the deficiency.
  simulate,

  /// Adjusts the content to be more distinguishable for the affected user.
  correct,
}
