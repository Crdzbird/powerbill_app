import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:flutter/material.dart';

/// Generates [MaterialColor] swatches whose shades remain
/// distinguishable under color vision deficiencies.
abstract final class AccessibleSwatch {
  /// Generates a [MaterialColor] swatch from [baseColor] (used as
  /// shade 500) with all 10 standard shades (50–900).
  ///
  /// When [type] is not [DaltonismEnum.none], the base hue is
  /// shifted to one that stays distinguishable under that deficiency.
  static MaterialColor generate(
    Color baseColor, {
    DaltonismEnum type = DaltonismEnum.none,
    Severity severity = Severity.complete,
  }) {
    final safe = type == DaltonismEnum.none
        ? baseColor
        : ColorTransform.correct(
            baseColor,
            type,
            severity: severity,
          );

    final hsl = HSLColor.fromColor(safe);

    final shades = <int, Color>{
      50: hsl.withLightness((hsl.lightness + 0.45).clamp(0, 1)).toColor(),
      100: hsl.withLightness((hsl.lightness + 0.35).clamp(0, 1)).toColor(),
      200: hsl.withLightness((hsl.lightness + 0.25).clamp(0, 1)).toColor(),
      300: hsl.withLightness((hsl.lightness + 0.15).clamp(0, 1)).toColor(),
      400: hsl.withLightness((hsl.lightness + 0.05).clamp(0, 1)).toColor(),
      500: safe,
      600: hsl
          .withLightness((hsl.lightness - 0.05).clamp(0, 1))
          .toColor(),
      700: hsl
          .withLightness((hsl.lightness - 0.15).clamp(0, 1))
          .toColor(),
      800: hsl
          .withLightness((hsl.lightness - 0.25).clamp(0, 1))
          .toColor(),
      900: hsl
          .withLightness((hsl.lightness - 0.35).clamp(0, 1))
          .toColor(),
    };

    return MaterialColor(_colorToInt(safe), shades);
  }

  /// Generates an [MaterialAccentColor] from [baseColor].
  static MaterialAccentColor generateAccent(
    Color baseColor, {
    DaltonismEnum type = DaltonismEnum.none,
    Severity severity = Severity.complete,
  }) {
    final safe = type == DaltonismEnum.none
        ? baseColor
        : ColorTransform.correct(
            baseColor,
            type,
            severity: severity,
          );

    final hsl = HSLColor.fromColor(safe).withSaturation(
      (HSLColor.fromColor(safe).saturation + 0.2).clamp(0, 1),
    );

    final shades = <int, Color>{
      100: hsl.withLightness((hsl.lightness + 0.2).clamp(0, 1)).toColor(),
      200: hsl.toColor(),
      400: hsl
          .withLightness((hsl.lightness - 0.1).clamp(0, 1))
          .toColor(),
      700: hsl
          .withLightness((hsl.lightness - 0.25).clamp(0, 1))
          .toColor(),
    };

    return MaterialAccentColor(_colorToInt(hsl.toColor()), shades);
  }

  static int _colorToInt(Color c) {
    final a = (c.a * 255).round();
    final r = (c.r * 255).round();
    final g = (c.g * 255).round();
    final b = (c.b * 255).round();
    return (a << 24) | (r << 16) | (g << 8) | b;
  }
}
