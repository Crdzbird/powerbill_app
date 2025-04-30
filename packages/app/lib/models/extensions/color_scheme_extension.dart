import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';
import 'package:power_bill/models/extensions/color_extension.dart';

extension ColorSchemeExtension on ColorScheme {
  ColorScheme colorBlindnessColorScheme(DaltonismEnum type, {Color? seed}) {
    return ColorScheme.fromSeed(
      brightness: brightness,
      seedColor: seed?.colorBlindness(type) ?? primary.colorBlindness(type),
      primary: seed?.colorBlindness(type) ?? primary.colorBlindness(type),
      secondary: seed?.colorBlindness(type) ?? secondary.colorBlindness(type),
      tertiary: seed?.colorBlindness(type) ?? tertiary.colorBlindness(type),
      error: seed?.colorBlindness(type) ?? error.colorBlindness(type),
    );
  }
}
