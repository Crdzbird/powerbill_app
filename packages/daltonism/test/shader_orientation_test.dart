@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The shader must not flip its own texture coordinates.
///
/// ## Why this is a source check and not a rendered one
///
/// The bug it guards against only ever appeared on one backend. Impeller's
/// OpenGL ES backend used to store render-to-texture content bottom-up, so the
/// shader flipped `uv.y` back under `IMPELLER_TARGET_OPENGLES`. Flutter 3.47
/// made that backend agree with Metal and Vulkan, and the compensation became
/// a flip: the filter rendered upside down on Android devices that fall back
/// to OpenGL ES.
///
/// A widget test cannot see any of that. `flutter test` renders through
/// neither backend, `IMPELLER_TARGET_OPENGLES` is never defined there, and a
/// golden of the filter would have looked identical before and after the
/// engine changed. Only a real OpenGL ES device shows it, which is exactly why
/// it shipped unnoticed.
///
/// So this reads the source, in the same spirit as the app's
/// `ios_banding_contract_test`: it cannot prove the image is the right way up,
/// but it can prove nobody has put the flip back without also lowering the
/// `flutter` floor that makes the flip wrong.
void main() {
  test('no manual OpenGL ES coordinate flip', () {
    final file = File('shaders/daltonism.frag');
    expect(
      file.existsSync(),
      isTrue,
      reason: 'run this from packages/daltonism',
    );
    final source = file.readAsStringSync();

    expect(
      source.contains('uv.y = 1.0 - uv.y'),
      isFalse,
      reason:
          'The engine stores OpenGL ES render-to-texture content top-down from '
          '3.47 on, so this flips a correct image upside down. If the flutter '
          'floor in pubspec.yaml has gone back below 3.47, restore the guarded '
          'form from the migration guide instead of the bare flip.',
    );
  });

  test('the package declares the engine its shader assumes', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();

    // Paired with the check above. Dropping the flip is only correct on 3.47
    // and later, so the two have to move together or one of them is a lie.
    expect(
      pubspec.contains('flutter: ">=3.47.0"'),
      isTrue,
      reason:
          'The shader samples assuming the top-down layout that arrived in '
          '3.47. Declaring an older floor offers this package to an engine it '
          'renders upside down on.',
    );
  });
}
