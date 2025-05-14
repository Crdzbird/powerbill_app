import 'package:daltonism/daltonism.dart';
import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter/material.dart';

extension ColorExtension on Color {
  Color colorBlindness(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) => switch (type) {
    DaltonismEnum.none => this,
    DaltonismEnum.protanomaly => protanomaly(severity: severity),
    DaltonismEnum.deuteranomaly => deuteranomaly(severity: severity),
    DaltonismEnum.tritanomaly => tritanomaly(severity: severity),
    DaltonismEnum.protanopia => protanopia(severity: severity),
    DaltonismEnum.deuteranopia => deuteranopia(severity: severity),
    DaltonismEnum.tritanopia => tritanopia(severity: severity),
    DaltonismEnum.achromatopsia => achromatopsia(),
    DaltonismEnum.achromatomaly => achromatomaly(severity: severity),
  };

  Color deuteranomaly({Severity severity = Severity.complete}) {
    final L = (0.3904725 * r) + (0.5491998 * g) + (0.0089861 * b);
    final M = (0.0709500 * r) + (0.9631300 * g) + (0.0036600 * b);
    final S = (0.0196000 * r) + (0.1742000 * g) + (0.8130000 * b);

    // Apply deuteranomaly simulation (affecting M cones)
    final l = L;
    final m = (0.3625730 * L) + (0.6373270 * M); // Modified M cone response
    final s = S;

    // Convert back to RGB
    var simR = (1.9242264 * l) - (1.0546907 * m) + (0.0323906 * s);
    var simG = (-0.2970342 * l) + (1.4097154 * m) - (0.1025747 * s);
    var simB = (-0.0234028 * l) + (0.0378246 * m) + (1.0293476 * s);

    // Normalize RGB values
    simR = simR.normalize.toDouble();
    simG = simG.normalize.toDouble();
    simB = simB.normalize.toDouble();

    // Apply severity interpolation between normal and simulated vision
    if (severity != Severity.complete) {
      final normalR = r / 255.0;
      final normalG = g / 255.0;
      final normalB = b / 255.0;

      simR = normalR.interpolate(simR, severity.factor);
      simG = normalG.interpolate(simG, severity.factor);
      simB = normalB.interpolate(simB, severity.factor);
    }

    return Color.fromARGB(
      a.toInt(),
      (simR * 255).clamp(0, 255).round(),
      (simG * 255).clamp(0, 255).round(),
      (simB * 255).clamp(0, 255).round(),
    );
  }

  Color protanopia({Severity severity = Severity.complete}) {
    final normalR = r / 255.0;
    final normalG = g / 255.0;
    final normalB = b / 255.0;

    // Brettel-Viénot-Mollon model for protanopia
    var simR = (0.0 * normalR) + (2.02344 * normalG) - (2.52581 * normalB);
    var simG = (0.0 * normalR) + (1.0 * normalG) + (0.0 * normalB);
    var simB = (0.0 * normalR) + (0.0 * normalG) + (1.0 * normalB);

    // Normalize values
    simR = simR.normalize.toDouble();
    simG = simG.normalize.toDouble();
    simB = simB.normalize.toDouble();

    // Apply severity interpolation
    if (severity != Severity.complete) {
      simR = normalR.interpolate(simR, severity.factor);
      simG = normalG.interpolate(simG, severity.factor);
      simB = normalB.interpolate(simB, severity.factor);
    }

    return Color.fromARGB(
      a.toInt(),
      (simR * 255).clamp(0, 255).round(),
      (simG * 255).clamp(0, 255).round(),
      (simB * 255).clamp(0, 255).round(),
    );
  }

  Color deuteranopia({Severity severity = Severity.complete}) {
    final normalR = r / 255.0;
    final normalG = g / 255.0;
    final normalB = b / 255.0;

    // Brettel-Viénot-Mollon model for deuteranopia
    var simR = (1.0 * normalR) + (0.0 * normalG) + (0.0 * normalB);
    var simG = (0.494207 * normalR) + (0.0 * normalG) + (1.24827 * normalB);
    var simB = (0.0 * normalR) + (0.0 * normalG) + (1.0 * normalB);

    // Normalize values
    simR = simR.normalize.toDouble();
    simG = simG.normalize.toDouble();
    simB = simB.normalize.toDouble();

    // Apply severity interpolation
    if (severity != Severity.complete) {
      simR = normalR.interpolate(simR, severity.factor);
      simG = normalG.interpolate(simG, severity.factor);
      simB = normalB.interpolate(simB, severity.factor);
    }

    return Color.fromARGB(
      a.toInt(),
      (simR * 255).clamp(0, 255).round(),
      (simG * 255).clamp(0, 255).round(),
      (simB * 255).clamp(0, 255).round(),
    );
  }

  Color protanomaly({Severity severity = Severity.complete}) {
    final L = (0.3904725 * r) + (0.5491998 * g) + (0.0089861 * b);
    final M = (0.0709500 * r) + (0.9631300 * g) + (0.0036600 * b);
    final S = (0.0196000 * r) + (0.1742000 * g) + (0.8130000 * b);

    // Apply protanomaly simulation (affecting L cones)
    final l = (0.6731470 * L) + (0.3268530 * M); // Modified L cone response
    final m = M;
    final s = S;

    // Convert back to RGB
    var simR = (1.9242264 * l) - (1.0546907 * m) + (0.0323906 * s);
    var simG = (-0.2970342 * l) + (1.4097154 * m) - (0.1025747 * s);
    var simB = (-0.0234028 * l) + (0.0378246 * m) + (1.0293476 * s);

    // Normalize RGB values
    simR = simR.normalize.toDouble();
    simG = simG.normalize.toDouble();
    simB = simB.normalize.toDouble();

    // Apply severity interpolation between normal and simulated vision
    if (severity != Severity.complete) {
      final normalR = r / 255.0;
      final normalG = g / 255.0;
      final normalB = b / 255.0;

      simR = normalR.interpolate(simR, severity.factor);
      simG = normalG.interpolate(simG, severity.factor);
      simB = normalB.interpolate(simB, severity.factor);
    }

    return Color.fromARGB(
      a.toInt(),
      (simR * 255).clamp(0, 255).round(),
      (simG * 255).clamp(0, 255).round(),
      (simB * 255).clamp(0, 255).round(),
    );
  }

  Color tritanopia({Severity severity = Severity.complete}) {
    // Normalized RGB values
    final normalR = r / 255.0;
    final normalG = g / 255.0;
    final normalB = b / 255.0;

    // Brettel-Viénot-Mollon model for tritanopia
    var simR = (1.0 * normalR) + (0.0 * normalG) + (0.0 * normalB);
    var simG = (0.0 * normalR) + (1.0 * normalG) + (0.0 * normalB);
    var simB = (-0.395913 * normalR) + (0.801109 * normalG) + (0.0 * normalB);

    // Normalize values
    simR = simR.normalize.toDouble();
    simG = simG.normalize.toDouble();
    simB = simB.normalize.toDouble();

    // Apply severity interpolation
    if (severity != Severity.complete) {
      simR = normalR.interpolate(simR, severity.factor);
      simG = normalG.interpolate(simG, severity.factor);
      simB = normalB.interpolate(simB, severity.factor);
    }

    return Color.fromARGB(
      a.toInt(),
      (simR * 255).clamp(0, 255).round(),
      (simG * 255).clamp(0, 255).round(),
      (simB * 255).clamp(0, 255).round(),
    );
  }

  Color tritanomaly({Severity severity = Severity.complete}) {
    // Convert to LMS color space coefficients (Long, Medium, Short wavelengths)
    final L = (0.3904725 * r) + (0.5491998 * g) + (0.0089861 * b);
    final M = (0.0709500 * r) + (0.9631300 * g) + (0.0036600 * b);
    final S = (0.0196000 * r) + (0.1742000 * g) + (0.8130000 * b);

    // Apply tritanomaly simulation (affecting S cones)
    final l = L;
    final m = M;
    final s = (0.1840450 * L) + (0.7686900 * M) + (0.0472650 * S);

    var simR = (1.9242264 * l) - (1.0546907 * m) + (0.0323906 * s);
    var simG = (-0.2970342 * l) + (1.4097154 * m) - (0.1025747 * s);
    var simB = (-0.0234028 * l) + (0.0378246 * m) + (1.0293476 * s);

    simR = simR.normalize.toDouble();
    simG = simG.normalize.toDouble();
    simB = simB.normalize.toDouble();
    if (severity != Severity.complete) {
      final normalR = r / 255.0;
      final normalG = g / 255.0;
      final normalB = b / 255.0;
      simR = normalR.interpolate(simR, severity.factor);
      simG = normalG.interpolate(simG, severity.factor);
      simB = normalB.interpolate(simB, severity.factor);
    }

    return Color.fromARGB(
      a.toInt(),
      (simR * 255).clamp(0, 255).round(),
      (simG * 255).clamp(0, 255).round(),
      (simB * 255).clamp(0, 255).round(),
    );
  }

  Color achromatomaly({Severity severity = Severity.complete}) {
    final normalR = r / 255.0;
    final normalG = g / 255.0;
    final normalB = b / 255.0;
    final gray = (0.299 * normalR) + (0.587 * normalG) + (0.114 * normalB);

    final simR = normalR.interpolate(gray, severity.factor);
    final simG = normalG.interpolate(gray, severity.factor);
    final simB = normalB.interpolate(gray, severity.factor);

    return Color.fromARGB(
      a.toInt(),
      (simR * 255).clamp(0, 255).round(),
      (simG * 255).clamp(0, 255).round(),
      (simB * 255).clamp(0, 255).round(),
    );
  }

  Color achromatopsia() {
    final gray =
        ((r * 0.299) + (g * 0.587) + (b * 0.114)).clamp(0, 255).round();
    return Color.fromARGB(a.toInt(), gray, gray, gray);
  }
}
