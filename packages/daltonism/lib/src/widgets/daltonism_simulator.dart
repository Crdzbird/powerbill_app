import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:flutter/widgets.dart';

/// A widget that applies a color-blindness simulation filter to its [child].
///
/// Wraps the subtree in a [ColorFiltered] widget using a GPU-accelerated
/// color matrix, making it useful for developers who want to preview how
/// their UI looks under various color vision deficiencies.
///
/// ```dart
/// DaltonismSimulator(
///   type: DaltonismEnum.deuteranopia,
///   severity: Severity.complete,
///   child: MyApp(),
/// )
/// ```
class DaltonismSimulator extends StatelessWidget {
  const DaltonismSimulator({
    required this.type,
    required this.child,
    this.severity = Severity.complete,
    this.enabled = true,
    super.key,
  });

  /// The type of color vision deficiency to simulate.
  final DaltonismEnum type;

  /// How strongly the simulation is applied.
  final Severity severity;

  /// Whether the simulation is active. When `false`, renders [child] as-is.
  final bool enabled;

  /// The widget subtree to apply the simulation to.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!enabled || type == DaltonismEnum.none) return child;

    final matrix = ColorTransform.colorFilterMatrix(type, severity: severity);

    return ColorFiltered(
      colorFilter: ColorFilter.matrix(matrix),
      child: child,
    );
  }
}
