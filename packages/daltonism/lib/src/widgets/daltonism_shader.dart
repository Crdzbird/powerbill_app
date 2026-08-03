import 'dart:ui' as ui;

import 'package:daltonism/src/color_transform/color_matrix.dart';
import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';
import 'package:flutter/foundation.dart';

/// Loads and configures the fragment shader that filters a widget subtree.
///
/// ## Why a shader and not a ColorFilter
///
/// The simulation matrices are defined for linear RGB. `ColorFilter.matrix`
/// cannot linearise — Skia applies it directly to gamma-encoded channels — so
/// that path rendered a very different, far too dark result than
/// `ColorTransform.simulate` gives for the same colour. A fragment shader can
/// decode, transform and re-encode, which is the only way the two agree.
abstract final class DaltonismShader {
  static const String _asset = 'packages/daltonism/shaders/daltonism.frag';

  static Future<ui.FragmentProgram>? _program;

  /// Loads the program once and reuses it.
  ///
  /// Compiling is not free and every filtered subtree wants the same program,
  /// so the future is cached rather than the shader: each caller needs its own
  /// [ui.FragmentShader] instance, since uniforms live on the shader.
  static Future<ui.FragmentProgram> program() =>
      _program ??= ui.FragmentProgram.fromAsset(_asset);

  /// Whether this platform can run the filter at all.
  ///
  /// `ImageFilter.shader` throws on Skia, so callers need to know before they
  /// try. Web has no Impeller; everywhere else in this app does.
  static bool get isSupported => !kIsWeb;

  /// Builds a shader configured for [type].
  ///
  /// Float indices start at 2 because the engine owns the first uniform — a
  /// `vec2` it fills with the texture size.
  static ui.FragmentShader configure(
    ui.FragmentProgram program,
    DaltonismEnum type, {
    Severity severity = Severity.complete,
    bool correct = false,
  }) {
    final shader = program.fragmentShader();
    final matrix = ColorMatrix.matrixFor(type);
    final shift = ColorMatrix.correctionShiftFor(type);

    var index = 2;
    for (final value in matrix) {
      shader.setFloat(index++, value);
    }
    for (final value in shift) {
      shader.setFloat(index++, value);
    }
    shader
      ..setFloat(index++, severity.factor)
      ..setFloat(index, correct ? 1.0 : 0.0);
    return shader;
  }
}
