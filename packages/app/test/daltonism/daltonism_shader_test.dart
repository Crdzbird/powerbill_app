@TestOn('vm')
library;

import 'dart:ui' as ui;

import 'package:daltonism/daltonism.dart';
import 'package:flutter_test/flutter_test.dart';

/// The shader's uniforms and the Dart that fills them are two halves of one
/// contract, kept in step by hand. Nothing about a mismatch is loud: setting
/// one float too many throws at paint time, one too few leaves a uniform at
/// zero and quietly changes the colours.
///
/// This lives in the app rather than in daltonism because the asset key a
/// package uses for its own shader (`shaders/…`) is not the key its consumers
/// use (`packages/daltonism/shaders/…`), and production uses the latter.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ui.FragmentProgram program;

  setUpAll(() async {
    program = await DaltonismShader.program();
  });

  test('the program loads from the packaged asset', () {
    expect(program, isNotNull);
  });

  test('every deficiency configures without running off the end', () {
    // setFloat range-checks against the uniforms the compiled shader declares,
    // so this fails if the two sides disagree about the layout.
    for (final type in DaltonismEnum.values) {
      for (final severity in Severity.values) {
        expect(
          () => DaltonismShader.configure(program, type, severity: severity),
          returnsNormally,
          reason: '${type.name} at ${severity.name}',
        );
        expect(
          () => DaltonismShader.configure(
            program,
            type,
            severity: severity,
            correct: true,
          ),
          returnsNormally,
          reason: '${type.name} at ${severity.name}, correcting',
        );
      }
    }
  });

  test('the layout leaves no uniform unset', () {
    // Nineteen floats: a vec2 the engine owns, nine matrix, nine shift, plus
    // severity and mode. Writing one past the end must throw — if it does not,
    // the shader has a uniform nothing is filling.
    final shader = program.fragmentShader();
    expect(() => shader.setFloat(21, 0), returnsNormally);
    expect(
      () => shader.setFloat(22, 0),
      throwsA(isA<Error>()),
      reason: 'the shader declares more floats than configure() writes',
    );
  });
}
