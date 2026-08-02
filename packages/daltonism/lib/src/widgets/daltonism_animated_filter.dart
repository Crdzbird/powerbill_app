import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:flutter/widgets.dart';

/// A widget that smoothly animates between color vision deficiency
/// simulations when the [type] or [severity] changes.
///
/// Uses implicit animation (like [AnimatedContainer]) — just change
/// the [type] or [severity] and the filter transitions smoothly.
///
/// ```dart
/// DaltonismAnimatedFilter(
///   type: _currentType,
///   duration: Duration(milliseconds: 500),
///   child: MyContent(),
/// )
/// ```
class DaltonismAnimatedFilter extends StatelessWidget {
  const DaltonismAnimatedFilter({
    required this.type,
    required this.child,
    this.severity = Severity.complete,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeInOut,
    this.enabled = true,
    super.key,
  });

  /// The target deficiency type to simulate.
  final DaltonismEnum type;

  /// How strongly the filter is applied.
  final Severity severity;

  /// Duration of the transition animation.
  final Duration duration;

  /// Curve for the transition animation.
  final Curve curve;

  /// Whether the filter is active.
  final bool enabled;

  /// The widget subtree to filter.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!enabled || type == DaltonismEnum.none) {
      return AnimatedSwitcher(
        duration: duration,
        switchInCurve: curve,
        child: KeyedSubtree(
          key: const ValueKey('identity'),
          child: child,
        ),
      );
    }

    final matrix = ColorTransform.colorFilterMatrix(
      type,
      severity: severity,
    );

    return TweenAnimationBuilder<List<double>>(
      tween: _ColorMatrixTween(
        begin: _identityMatrix,
        end: matrix,
      ),
      duration: duration,
      curve: curve,
      builder: (context, animatedMatrix, child) => ColorFiltered(
        colorFilter: ColorFilter.matrix(animatedMatrix),
        child: child,
      ),
      child: child,
    );
  }

  static final List<double> _identityMatrix = [
    1.0, 0, 0, 0, 0, //
    0, 1.0, 0, 0, 0, //
    0, 0, 1.0, 0, 0, //
    0, 0, 0, 1.0, 0, //
  ];
}

/// A [Tween] that interpolates between two 5x4 color matrices.
class _ColorMatrixTween extends Tween<List<double>> {
  _ColorMatrixTween({required List<double> begin, required List<double> end})
    : super(begin: begin, end: end);

  @override
  List<double> lerp(double t) {
    final a = begin!;
    final b = end!;
    return <double>[
      for (var i = 0; i < a.length; i++) a[i] + (b[i] - a[i]) * t,
    ];
  }
}
