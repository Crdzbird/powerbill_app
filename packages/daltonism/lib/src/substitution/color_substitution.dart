import 'dart:ui';

import 'package:daltonism/src/enum/daltonism_enum.dart';

/// Provides pre-built safe color substitution maps for each deficiency type.
///
/// When designing UIs that rely on color to convey meaning (status indicators,
/// chart series, traffic-light patterns), use these substitutions to ensure
/// the meaning is preserved for users with color vision deficiencies.
abstract final class ColorSubstitution {
  /// Returns a map of commonly-confused colors to safe alternatives for
  /// the given [type].
  ///
  /// The keys are "dangerous" colors (in their typical sRGB representation)
  /// and the values are replacement colors that remain distinguishable.
  static Map<Color, Color> substitutionsFor(DaltonismEnum type) =>
      switch (type) {
        DaltonismEnum.none => {},
        DaltonismEnum.protanomaly ||
        DaltonismEnum.protanopia => _protanSubstitutions,
        DaltonismEnum.deuteranomaly ||
        DaltonismEnum.deuteranopia => _deutanSubstitutions,
        DaltonismEnum.tritanomaly ||
        DaltonismEnum.tritanopia => _tritanSubstitutions,
        DaltonismEnum.achromatopsia ||
        DaltonismEnum.achromatomaly => _achromatSubstitutions,
      };

  /// Suggests a safe replacement for [color] under the given [type].
  ///
  /// If the color is in the substitution map, its replacement is returned.
  /// Otherwise, the original color is returned unchanged.
  static Color suggest(Color color, DaltonismEnum type) {
    final map = substitutionsFor(type);
    // Exact match by ARGB value
    for (final entry in map.entries) {
      if (_colorsEqual(entry.key, color)) return entry.value;
    }
    return color;
  }

  /// Returns a list of curated safe colors that are distinguishable under
  /// the given [type]. Useful for chart series or categorical indicators.
  static List<Color> safeColorsFor(DaltonismEnum type) => switch (type) {
    DaltonismEnum.none => _universalSafe,
    DaltonismEnum.protanomaly ||
    DaltonismEnum.protanopia => _protanSafe,
    DaltonismEnum.deuteranomaly ||
    DaltonismEnum.deuteranopia => _deutanSafe,
    DaltonismEnum.tritanomaly ||
    DaltonismEnum.tritanopia => _tritanSafe,
    DaltonismEnum.achromatopsia ||
    DaltonismEnum.achromatomaly => _achromatSafe,
  };

  static bool _colorsEqual(Color a, Color b) =>
      (a.r - b.r).abs() < 0.004 &&
      (a.g - b.g).abs() < 0.004 &&
      (a.b - b.b).abs() < 0.004 &&
      (a.a - b.a).abs() < 0.004;

  // ---- Protan substitutions (red-blind / red-weak) ----
  // Red → Orange, Green → Blue, DarkGreen → DarkBlue
  static final _protanSubstitutions = {
    const Color(0xFFFF0000): const Color(0xFFFF8C00), // red → dark orange
    const Color(0xFF00FF00): const Color(0xFF0080FF), // green → azure
    const Color(0xFF008000): const Color(0xFF000080), // dark green → navy
    const Color(0xFFFF4444): const Color(0xFFFFAA00), // light red → amber
    const Color(0xFF44FF44): const Color(0xFF44AAFF), // light green → sky
  };

  static const _protanSafe = [
    Color(0xFF0072B2), // blue
    Color(0xFFE69F00), // orange
    Color(0xFF56B4E9), // sky blue
    Color(0xFFF0E442), // yellow
    Color(0xFF000000), // black
    Color(0xFFFFFFFF), // white
    Color(0xFF009E73), // bluish green
    Color(0xFFCC79A7), // reddish purple
  ];

  // ---- Deutan substitutions (green-blind / green-weak) ----
  // Green → Blue, Red → Orange
  static final _deutanSubstitutions = {
    const Color(0xFF00FF00): const Color(0xFF0080FF), // green → azure
    const Color(0xFFFF0000): const Color(0xFFFF8C00), // red → dark orange
    const Color(0xFF008000): const Color(0xFF000080), // dark green → navy
    const Color(0xFF44FF44): const Color(0xFF44AAFF), // light green → sky
    const Color(0xFFFF4444): const Color(0xFFFFAA00), // light red → amber
  };

  static const _deutanSafe = [
    Color(0xFF0072B2), // blue
    Color(0xFFE69F00), // orange
    Color(0xFF56B4E9), // sky blue
    Color(0xFFF0E442), // yellow
    Color(0xFF000000), // black
    Color(0xFFFFFFFF), // white
    Color(0xFF009E73), // bluish green
    Color(0xFFCC79A7), // reddish purple
  ];

  // ---- Tritan substitutions (blue-blind / blue-weak) ----
  // Blue → Red, Yellow → Magenta
  static final _tritanSubstitutions = {
    const Color(0xFF0000FF): const Color(0xFFFF0040), // blue → crimson
    const Color(0xFFFFFF00): const Color(0xFFFF00FF), // yellow → magenta
    const Color(0xFF000080): const Color(0xFF800000), // navy → maroon
    const Color(0xFF00FFFF): const Color(0xFFFF4444), // cyan → light red
  };

  static const _tritanSafe = [
    Color(0xFFFF0000), // red
    Color(0xFF00FF00), // green
    Color(0xFFFF00FF), // magenta
    Color(0xFF000000), // black
    Color(0xFFFFFFFF), // white
    Color(0xFF800000), // maroon
    Color(0xFF008000), // dark green
    Color(0xFFFF8C00), // dark orange
  ];

  // ---- Achromat substitutions (monochromacy) ----
  // Use patterns/shapes instead of color when possible. Provide
  // distinct luminance-based alternatives.
  static final _achromatSubstitutions = {
    const Color(0xFFFF0000): const Color(0xFF404040), // red → dark gray
    const Color(0xFF00FF00): const Color(0xFFA0A0A0), // green → mid gray
    const Color(0xFF0000FF): const Color(0xFF606060), // blue → gray
    const Color(0xFFFFFF00): const Color(0xFFD0D0D0), // yellow → light gray
  };

  static const _achromatSafe = [
    Color(0xFF000000), // black
    Color(0xFF404040), // dark gray
    Color(0xFF808080), // medium gray
    Color(0xFFA0A0A0), // gray
    Color(0xFFC0C0C0), // silver
    Color(0xFFE0E0E0), // light gray
    Color(0xFFFFFFFF), // white
  ];

  // Universal safe palette (Wong 2011 — colorblind-safe)
  static const _universalSafe = [
    Color(0xFF000000), // black
    Color(0xFFE69F00), // orange
    Color(0xFF56B4E9), // sky blue
    Color(0xFF009E73), // bluish green
    Color(0xFFF0E442), // yellow
    Color(0xFF0072B2), // blue
    Color(0xFFD55E00), // vermillion
    Color(0xFFCC79A7), // reddish purple
  ];
}
