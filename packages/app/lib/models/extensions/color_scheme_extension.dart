import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';
import 'package:power_bill/models/extensions/color_extension.dart';

extension ColorSchemeExtension on ColorScheme {
  ColorScheme colorBlindnessColorScheme(DaltonismEnum type, {Color? seed}) {
    return ColorScheme.fromSeed(
      brightness: brightness,
      seedColor: seed?.colorBlindness(type) ?? primary.colorBlindness(type),
    );
  }
}
