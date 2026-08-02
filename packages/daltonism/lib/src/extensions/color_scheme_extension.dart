import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:flutter/material.dart';

extension DaltonismColorScheme on ColorScheme {
  /// Returns a new [ColorScheme] with all colors corrected for the given
  /// color vision [type] and [severity].
  ///
  /// This shifts colors so that users with the specified deficiency can
  /// better distinguish the theme's semantic colors.
  ColorScheme applyDaltonism(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) =>
      _transformScheme(
        type,
        (color) => ColorTransform.correct(color, type, severity: severity),
      );

  /// Returns a new [ColorScheme] that simulates how it appears to
  /// someone with the given [type].
  ///
  /// Unlike [applyDaltonism] which corrects colors, this shows how the
  /// scheme *looks* to an affected user — useful for developer previews.
  ColorScheme simulateDaltonism(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) =>
      _transformScheme(
        type,
        (color) => ColorTransform.simulate(color, type, severity: severity),
      );

  ColorScheme _transformScheme(
    DaltonismEnum type,
    Color Function(Color) fn,
  ) {
    if (type == DaltonismEnum.none) return this;

    return copyWith(
      primary: fn(primary),
      onPrimary: fn(onPrimary),
      primaryContainer: fn(primaryContainer),
      onPrimaryContainer: fn(onPrimaryContainer),
      primaryFixed: fn(primaryFixed),
      primaryFixedDim: fn(primaryFixedDim),
      onPrimaryFixed: fn(onPrimaryFixed),
      onPrimaryFixedVariant: fn(onPrimaryFixedVariant),
      secondary: fn(secondary),
      onSecondary: fn(onSecondary),
      secondaryContainer: fn(secondaryContainer),
      onSecondaryContainer: fn(onSecondaryContainer),
      secondaryFixed: fn(secondaryFixed),
      secondaryFixedDim: fn(secondaryFixedDim),
      onSecondaryFixed: fn(onSecondaryFixed),
      onSecondaryFixedVariant: fn(onSecondaryFixedVariant),
      tertiary: fn(tertiary),
      onTertiary: fn(onTertiary),
      tertiaryContainer: fn(tertiaryContainer),
      onTertiaryContainer: fn(onTertiaryContainer),
      tertiaryFixed: fn(tertiaryFixed),
      tertiaryFixedDim: fn(tertiaryFixedDim),
      onTertiaryFixed: fn(onTertiaryFixed),
      onTertiaryFixedVariant: fn(onTertiaryFixedVariant),
      error: fn(error),
      onError: fn(onError),
      errorContainer: fn(errorContainer),
      onErrorContainer: fn(onErrorContainer),
      surface: fn(surface),
      onSurface: fn(onSurface),
      surfaceDim: fn(surfaceDim),
      surfaceBright: fn(surfaceBright),
      surfaceContainerLowest: fn(surfaceContainerLowest),
      surfaceContainerLow: fn(surfaceContainerLow),
      surfaceContainer: fn(surfaceContainer),
      surfaceContainerHigh: fn(surfaceContainerHigh),
      surfaceContainerHighest: fn(surfaceContainerHighest),
      onSurfaceVariant: fn(onSurfaceVariant),
      outline: fn(outline),
      outlineVariant: fn(outlineVariant),
      shadow: fn(shadow),
      scrim: fn(scrim),
      inverseSurface: fn(inverseSurface),
      onInverseSurface: fn(onInverseSurface),
      inversePrimary: fn(inversePrimary),
    );
  }
}
