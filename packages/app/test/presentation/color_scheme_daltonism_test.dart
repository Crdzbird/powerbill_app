@TestOn('vm')
library;

import 'package:app/models/extensions/color_extension.dart';
import 'package:app/models/extensions/color_scheme_extension.dart';
import 'package:daltonism/daltonism.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The colour-vision setting feeds a seed through [ColorExtension] into
/// `ColorScheme.fromSeed`. A hand-rolled transform here used to return a
/// nearly transparent, nearly black colour for every input, which only
/// affected users who had turned the setting on.
void main() {
  const samples = [
    Color(0xFFFF0000),
    Color(0xFF00FF00),
    Color(0xFF0000FF),
    Color(0xFF2196F3),
  ];

  test('an adjusted colour stays as opaque as it started', () {
    for (final type in DaltonismEnum.values) {
      for (final severity in Severity.values) {
        for (final color in samples) {
          final out = color.colorBlindness(type, severity: severity);
          expect(
            out.a,
            closeTo(color.a, 1e-6),
            reason: '$type at ${severity.name} changed the alpha',
          );
        }
      }
    }
  });

  test('an adjusted colour does not collapse to black', () {
    // The old maths scaled every channel down by 255 and clamped, so this is
    // the shape of the failure rather than an arbitrary threshold.
    for (final type in DaltonismEnum.values) {
      for (final color in samples) {
        final out = color.colorBlindness(type);
        expect(
          out.r + out.g + out.b,
          greaterThan(0.05),
          reason: '$type flattened ${color.toARGB32().toRadixString(16)}',
        );
      }
    }
  });

  test('a seeded scheme survives every colour-vision setting', () {
    final base = ColorScheme.fromSeed(seedColor: Colors.blue);
    for (final type in DaltonismEnum.values) {
      final scheme = base.colorBlindnessColorScheme(type);
      expect(
        scheme.primary.a,
        1.0,
        reason: '$type produced a see-through seed',
      );
      expect(
        scheme.primary.r + scheme.primary.g + scheme.primary.b,
        greaterThan(0.05),
        reason: '$type produced a black seed',
      );
    }
  });

  test('no setting leaves the colour untouched', () {
    for (final color in samples) {
      expect(color.colorBlindness(DaltonismEnum.none), color);
    }
  });
}
