import 'dart:math' as math;
import 'dart:ui';

import 'package:daltonism/daltonism.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const types = [
    DaltonismEnum.protanopia,
    DaltonismEnum.deuteranopia,
    DaltonismEnum.tritanopia,
  ];
  const samples = [
    Color(0xFFFF0000),
    Color(0xFF00FF00),
    Color(0xFF0000FF),
    Color(0xFFFF8800),
    Color(0xFF008080),
  ];

  group('severity', () {
    test('is a blend of the matrix, not of the encoded channels', () {
      // Blending in linear light is algebraically the same as interpolating
      // the matrix towards identity. This asserts the identity holds, which is
      // what makes simulate() and colorFilterMatrix() mean the same thing.
      for (final type in types) {
        final full = ColorMatrix.matrixFor(type);
        final filter = ColorTransform.colorFilterMatrix(
          type,
          severity: Severity.moderate,
        );
        for (var row = 0; row < 3; row++) {
          for (var col = 0; col < 3; col++) {
            final identity = row == col ? 1.0 : 0.0;
            final expected =
                identity + (full[row * 3 + col] - identity) * 0.5;
            expect(
              filter[row * 5 + col],
              closeTo(expected, 1e-9),
              reason: '$type [$row][$col]',
            );
          }
        }
      }
    });

    test('runs monotonically from the original to the simulation', () {
      for (final type in types) {
        for (final color in samples) {
          final steps = [
            color,
            for (final s in Severity.values)
              ColorTransform.simulate(color, type, severity: s),
          ];
          // Each step moves further from the original and never doubles back.
          var previous = 0.0;
          for (var i = 1; i < steps.length; i++) {
            final distance = (steps[i].r - color.r).abs() +
                (steps[i].g - color.g).abs() +
                (steps[i].b - color.b).abs();
            expect(
              distance,
              greaterThanOrEqualTo(previous - 1e-6),
              reason: '$type went backwards at ${Severity.values[i - 1]}',
            );
            previous = distance;
          }
        }
      }
    });

    test('complete severity is the matrix applied once', () {
      // The lerp only touches partial severities. At full severity the result
      // must be exactly the matrix, with no interpolation in the way.
      for (final type in types) {
        for (final color in samples) {
          final withDefault = ColorTransform.simulate(color, type);
          expect(withDefault.toARGB32(), _matrixOnce(color, type));
        }
      }
    });
  });

  group('correct', () {
    test('keeps chroma rather than washing towards white', () {
      // The reason for moving the shift onto the encoded channels: in linear
      // space the empirical coefficients under-shift and protanopic red
      // corrected to a pale pink. A correction that desaturates is working
      // against its own purpose.
      const red = Color(0xFFFF0000);
      final corrected = ColorTransform.correct(red, DaltonismEnum.protanopia);
      final spread = [corrected.r, corrected.g, corrected.b];
      final chroma =
          spread.reduce((a, b) => a > b ? a : b) -
          spread.reduce((a, b) => a < b ? a : b);

      expect(
        chroma,
        greaterThan(0.5),
        reason: 'the correction has flattened the colour towards grey',
      );
    });

    test('leaves a colour alone when there is nothing to correct', () {
      for (final color in samples) {
        expect(
          ColorTransform.correct(color, DaltonismEnum.none),
          color,
        );
      }
    });

    test('stays in range for every type and severity', () {
      for (final type in DaltonismEnum.values) {
        for (final severity in Severity.values) {
          for (final color in samples) {
            final out = ColorTransform.correct(
              color,
              type,
              severity: severity,
            );
            for (final channel in [out.r, out.g, out.b, out.a]) {
              expect(channel, inInclusiveRange(0.0, 1.0));
            }
          }
        }
      }
    });
  });

  group('greys', () {
    test('stay grey under every simulation', () {
      // Every row of every matrix sums to one, so a neutral must come back
      // neutral. If this fails the matrices themselves are wrong.
      for (final type in DaltonismEnum.values) {
        for (final grey in [0x20, 0x80, 0xE0]) {
          final color = Color.fromARGB(255, grey, grey, grey);
          final out = ColorTransform.simulate(color, type);
          expect(out.r, closeTo(out.g, 0.01), reason: '$type at $grey');
          expect(out.g, closeTo(out.b, 0.01), reason: '$type at $grey');
        }
      }
    });
  });
}

/// The simulation with the matrix applied directly, so the test compares
/// against something other than the code path it is checking.
int _matrixOnce(Color color, DaltonismEnum type) {
  final m = ColorMatrix.matrixFor(type);
  double lin(double c) =>
      c <= 0.04045 ? c / 12.92 : _powTwoPointFour((c + 0.055) / 1.055);
  double srgb(double c) => c <= 0.0031308
      ? c * 12.92
      : 1.055 * _powInverseTwoPointFour(c) - 0.055;

  final l = [lin(color.r), lin(color.g), lin(color.b)];
  final out = [
    for (var i = 0; i < 3; i++)
      srgb(
        (m[i * 3] * l[0] + m[i * 3 + 1] * l[1] + m[i * 3 + 2] * l[2])
            .clamp(0.0, 1.0),
      ),
  ];
  return Color.from(
    alpha: color.a,
    red: out[0],
    green: out[1],
    blue: out[2],
  ).toARGB32();
}

double _powTwoPointFour(double x) => math.pow(x, 2.4).toDouble();
double _powInverseTwoPointFour(double x) => math.pow(x, 1 / 2.4).toDouble();
