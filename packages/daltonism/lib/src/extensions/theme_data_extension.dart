import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/extensions/color_scheme_extension.dart';
import 'package:material_ui/material_ui.dart';

extension DaltonismThemeData on ThemeData {
  /// Returns a new [ThemeData] whose [ColorScheme] has been corrected for
  /// the given color vision [type] and [severity].
  ThemeData applyDaltonism(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) {
    if (type == DaltonismEnum.none) return this;

    final correctedScheme = colorScheme.applyDaltonism(
      type,
      severity: severity,
    );

    return copyWith(colorScheme: correctedScheme);
  }

  /// Returns a new [ThemeData] that simulates how it appears to someone
  /// with the given [type]. Useful for developer previews.
  ThemeData simulateDaltonism(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) {
    if (type == DaltonismEnum.none) return this;

    final simulated = colorScheme.simulateDaltonism(
      type,
      severity: severity,
    );

    return copyWith(colorScheme: simulated);
  }
}
