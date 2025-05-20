import 'package:app/models/extensions/color_extension.dart';
import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';

extension ColorSchemeExtension on ColorScheme {
  ColorScheme colorBlindnessColorScheme(DaltonismEnum type, {Color? seed}) {
    return ColorScheme.fromSeed(
      brightness: brightness,
      seedColor: seed?.colorBlindness(type) ?? primary.colorBlindness(type),
    );
  }
}
