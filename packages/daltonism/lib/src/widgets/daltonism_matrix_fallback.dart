import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/widgets/daltonism_image_filter.dart';
import 'package:flutter/widgets.dart';

/// The matrix filter, kept only for where the shader cannot run.
///
/// `ImageFilter.shader` needs Impeller, so the web has to make do with this.
/// It is an approximation, and a known-wrong one: `ColorFilter.matrix` applies
/// the linear-RGB simulation matrices straight onto gamma-encoded channels,
/// which renders the simulation far too dark — protanopic red comes out at
/// roughly a third of its correct lightness. Better than nothing, worse than
/// the shader, and not to be reached for where the shader is available.
class DaltonismMatrixFallback extends StatelessWidget {
  /// Creates the fallback filter.
  const DaltonismMatrixFallback({
    required this.type,
    required this.child,
    this.severity = Severity.complete,
    this.mode = DaltonismFilterMode.simulate,
    super.key,
  });

  /// The deficiency to apply.
  final DaltonismEnum type;

  /// How strongly.
  final Severity severity;

  /// Whether to simulate the deficiency or correct for it.
  final DaltonismFilterMode mode;

  /// The subtree to filter.
  final Widget child;

  @override
  Widget build(BuildContext context) {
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
  /// True Daltonize correction cannot be expressed as a 5x4 matrix at all — it
  /// needs the error between the original and the simulation, which is
  /// per-pixel. This only boosts the channels the deficiency weakens. The
  /// shader path does the real thing.
  static List<double> _correctionMatrix(
    DaltonismEnum type,
    Severity severity,
  ) {
    final f = severity.factor;

    final (rBoost, gBoost, bBoost) = switch (type) {
      DaltonismEnum.protanomaly || DaltonismEnum.protanopia => (0.0, 0.3, 0.3),
      DaltonismEnum.deuteranomaly ||
      DaltonismEnum.deuteranopia => (0.3, 0.0, 0.3),
      DaltonismEnum.tritanomaly || DaltonismEnum.tritanopia => (0.3, 0.3, 0.0),
      DaltonismEnum.achromatopsia ||
      DaltonismEnum.achromatomaly => (0.15, 0.15, 0.15),
      DaltonismEnum.none => (0.0, 0.0, 0.0),
    };

    return [
      1 + rBoost * f, gBoost * f * 0.1, bBoost * f * 0.1, 0, 0, //
      rBoost * f * 0.1, 1 + gBoost * f, bBoost * f * 0.1, 0, 0, //
      rBoost * f * 0.1, gBoost * f * 0.1, 1 + bBoost * f, 0, 0, //
      0, 0, 0, 1, 0, //
    ];
  }
}
