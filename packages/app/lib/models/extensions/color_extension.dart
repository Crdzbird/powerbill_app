import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';

extension ColorExtension on Color {
  Color colorBlindness(DaltonismEnum type) => switch (type) {
    DaltonismEnum.none => this,
    DaltonismEnum.protanomaly => protanomaly(),
    DaltonismEnum.deuteranomaly => deuteranomaly(),
    DaltonismEnum.tritanomaly => tritanomaly(),
    DaltonismEnum.protanopia => protanopia(),
    DaltonismEnum.deuteranopia => deuteranopia(),
    DaltonismEnum.tritanopia => tritanopia(),
    DaltonismEnum.achromatopsia => achromatopsia(),
    DaltonismEnum.achromatomaly => achromatomaly(),
  };

  Color deuteranomaly() {
    return Color.fromARGB(
      255,
      ((r * 0.8) + (g * 0.2)).clamp(0, 255).round(),
      ((r * 0.25833) + (g * 0.74167)).clamp(0, 255).round(),
      ((g * 0.14167) + (b * 0.85833)).clamp(0, 255).round(),
    );
  }

  Color protanopia() {
    return Color.fromARGB(
      255,
      ((r * 0.56667) + (g * 0.43333)).clamp(0, 255).round(),
      ((r * 0.55833) + (g * 0.44167)).clamp(0, 255).round(),
      ((g * 0.24167) + (b * 0.75833)).clamp(0, 255).round(),
    );
  }

  Color deuteranopia() {
    return Color.fromARGB(
      255,
      ((r * 0.625) + (g * 0.375)).clamp(0, 255).round(),
      ((r * 0.7) + (g * 0.3)).clamp(0, 255).round(),
      ((g * 0.3) + (b * 0.7)).clamp(0, 255).round(),
    );
  }

  Color protanomaly() {
    return Color.fromARGB(
      255,
      ((r * 0.81667) + (g * 0.18333)).clamp(0, 255).round(),
      ((r * 0.33333) + (g * 0.66667)).clamp(0, 255).round(),
      ((g * 0.125) + (b * 0.875)).clamp(0, 255).round(),
    );
  }

  Color tritanopia() {
    return Color.fromARGB(
      255,
      ((r * 0.95) + (g * 0.05).clamp(0, 255)).round(),
      ((g * 0.43) + (b * 0.56)).clamp(0, 255).round(),
      ((g * 0.4755) + (b * 0.525)).clamp(0, 255).round(),
    );
  }

  Color tritanomaly() {
    return Color.fromARGB(
      255,
      ((r * 0.9667) + (g * 0.033)).clamp(0, 255).round(),
      ((g * 0.733) + (b * 0.2667)).clamp(0, 255).round(),
      ((g * 0.183) + (b * 0.8167)).clamp(0, 255).round(),
    );
  }

  Color achromatomaly() {
    return Color.fromARGB(
      255,
      ((r * 0.618) + (g * 0.32) + (b * 0.062)).clamp(0, 255).round(),
      ((r * 0.163) + (g * 0.775) + (b * 0.062)).clamp(0, 255).round(),
      ((r * 0.163) + (g * 0.32) + (b * 0.516)).clamp(0, 255).round(),
    );
  }

  Color achromatopsia() {
    final gray =
        ((r * 0.299) + (g * 0.587) + (b * 0.114)).clamp(0, 255).round();
    return Color.fromARGB(255, gray, gray, gray);
  }
}
