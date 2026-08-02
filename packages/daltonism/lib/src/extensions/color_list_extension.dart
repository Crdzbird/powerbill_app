import 'dart:ui';

import 'package:daltonism/src/color_transform/color_transform.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:daltonism/src/export/palette_exporter.dart';
import 'package:daltonism/src/palette/accessible_palette.dart';
import 'package:daltonism/src/validator/color_pair_validator.dart';

extension DaltonismColorList on List<Color> {
  /// Whether all colors in this list are perceptually distinguishable
  /// under the given [type].
  bool areDistinguishable(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
    double threshold = 30,
  }) => AccessiblePalette.areDistinguishable(
    this,
    type,
    severity: severity,
    threshold: threshold,
  );

  /// Returns confusable pairs under at least one deficiency type.
  List<ColorPairResult> validatePalette({
    Severity severity = Severity.complete,
    double threshold = ColorPairValidator.defaultThreshold,
  }) => ColorPairValidator.validatePalette(
    this,
    severity: severity,
    threshold: threshold,
  );

  /// Returns a new list where every color has been simulated for [type].
  List<Color> simulateAll(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) => map(
    (c) => ColorTransform.simulate(c, type, severity: severity),
  ).toList();

  /// Returns a new list where every color has been corrected for [type].
  List<Color> correctAll(
    DaltonismEnum type, {
    Severity severity = Severity.complete,
  }) => map(
    (c) => ColorTransform.correct(c, type, severity: severity),
  ).toList();

  /// Exports this palette to hex strings.
  List<String> toHex() => PaletteExporter.toHex(this);

  /// Exports this palette to CSS custom properties.
  String toCssVariables({String prefix = 'palette'}) =>
      PaletteExporter.toCssVariables(this, prefix: prefix);

  /// Exports this palette to a Dart literal string.
  String toDartLiteral() => PaletteExporter.toDartLiteral(this);

  /// Exports this palette to a JSON array string.
  String toJsonPalette() => PaletteExporter.toJson(this);

  /// Exports this palette to SCSS variables.
  String toScssVariables({String prefix = 'palette'}) =>
      PaletteExporter.toScssVariables(this, prefix: prefix);

  /// Exports this palette to Tailwind config object string.
  String toTailwindConfig({String prefix = 'palette'}) =>
      PaletteExporter.toTailwindConfig(this, prefix: prefix);

  /// Exports this palette to `rgb()` strings.
  List<String> toRgbStrings() => PaletteExporter.toRgb(this);
}
