import 'dart:ui' as ui;

import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/widgets/daltonism_matrix_fallback.dart';
import 'package:daltonism/src/widgets/daltonism_shader.dart';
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
    if (!DaltonismShader.isSupported) {
      return DaltonismMatrixFallback(
        type: type,
        severity: severity,
        mode: mode,
        child: child,
      );
    }

    return FutureBuilder<ui.FragmentProgram>(
      future: DaltonismShader.program(),
      builder: (context, snapshot) {
        final program = snapshot.data;
        // Unfiltered for the frame or two before the program compiles, and
        // permanently if it fails to. Approximating instead would show a
        // colour-blind user a filter that is wrong in a way they cannot see.
        if (program == null) return child;

        return ImageFiltered(
          imageFilter: ui.ImageFilter.shader(
            DaltonismShader.configure(
              program,
              type,
              severity: severity,
              correct: mode == DaltonismFilterMode.correct,
            ),
          ),
          child: child,
        );
      },
    );
  }
}

/// Determines whether the filter simulates a deficiency or corrects for it.
enum DaltonismFilterMode {
  /// Shows how the content looks to someone with the deficiency.
  simulate,

  /// Adjusts the content to be more distinguishable for the affected user.
  correct,
}
