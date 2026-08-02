import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:flutter/widgets.dart';

/// Provides [DaltonismEnum] and [Severity] to descendant widgets via
/// the widget tree, without requiring external state management.
///
/// ```dart
/// DaltonismScope(
///   type: DaltonismEnum.deuteranopia,
///   severity: Severity.complete,
///   child: MyApp(),
/// )
///
/// // In a descendant:
/// final type = DaltonismScope.of(context).type;
/// ```
class DaltonismScope extends InheritedWidget {
  const DaltonismScope({
    required this.type,
    required super.child,
    this.severity = Severity.complete,
    this.customFactor = 1.0,
    super.key,
  });

  /// The active color vision deficiency type.
  final DaltonismEnum type;

  /// The severity level for corrections.
  final Severity severity;

  /// A custom continuous severity factor (0.0–1.0).
  final double customFactor;

  /// Returns the nearest [DaltonismScope] above [context].
  ///
  /// Returns `null` if no [DaltonismScope] exists in the tree.
  static DaltonismScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DaltonismScope>();

  /// Returns the nearest [DaltonismScope] above [context].
  ///
  /// Throws if no [DaltonismScope] exists in the tree.
  static DaltonismScope of(BuildContext context) {
    final scope = maybeOf(context);
    assert(scope != null, 'No DaltonismScope found in the widget tree');
    return scope!;
  }

  /// Whether a [DaltonismScope] exists above [context].
  static bool exists(BuildContext context) => maybeOf(context) != null;

  /// Effective severity factor — uses [customFactor] if it differs
  /// from the discrete [Severity], otherwise uses `severity.factor`.
  double get effectiveFactor =>
      customFactor != 1.0 ? customFactor : severity.factor;

  @override
  bool updateShouldNotify(DaltonismScope oldWidget) =>
      type != oldWidget.type ||
      severity != oldWidget.severity ||
      customFactor != oldWidget.customFactor;
}
