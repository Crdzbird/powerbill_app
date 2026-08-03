import 'package:daltonism/src/enum/daltonism_enum.dart';

/// 3x3 color transformation matrices for simulating color vision deficiencies.
///
/// Based on the Brettel, Viénot & Mollon (1997) and Machado, Oliveira &
/// Fernandes (2009) research on color vision deficiency simulation.
///
/// Each matrix transforms linear-RGB values to simulate how colors appear
/// to individuals with the corresponding deficiency at full severity.
abstract final class ColorMatrix {
  /// Returns the simulation matrix for the given [type].
  ///
  /// The returned list has 9 elements representing a row-major 3x3 matrix:
  /// ```text
  /// [m00, m01, m02,
  ///  m10, m11, m12,
  ///  m20, m21, m22]
  /// ```
  static List<double> matrixFor(DaltonismEnum type) => switch (type) {
    DaltonismEnum.none => identity,
    DaltonismEnum.protanomaly => _protanomaly,
    DaltonismEnum.deuteranomaly => _deuteranomaly,
    DaltonismEnum.tritanomaly => _tritanomaly,
    DaltonismEnum.protanopia => _protanopia,
    DaltonismEnum.deuteranopia => _deuteranopia,
    DaltonismEnum.tritanopia => _tritanopia,
    DaltonismEnum.achromatopsia => _achromatopsia,
    DaltonismEnum.achromatomaly => _achromatomaly,
  };

  /// No transformation. Public because interpolating a partial severity means
  /// blending the full matrix towards it.
  static const identity = [
    1.0, 0.0, 0.0, //
    0.0, 1.0, 0.0, //
    0.0, 0.0, 1.0, //
  ];

  // Protanopia – complete red-blindness
  static const _protanopia = [
    0.152286, 1.052583, -0.204868, //
    0.114503, 0.786281, 0.099216, //
    -0.003882, -0.048116, 1.051998, //
  ];

  // Deuteranopia – complete green-blindness
  static const _deuteranopia = [
    0.367322, 0.860646, -0.227968, //
    0.280085, 0.672501, 0.047413, //
    -0.011820, 0.042940, 0.968881, //
  ];

  // Tritanopia – complete blue-blindness
  static const _tritanopia = [
    1.255528, -0.076749, -0.178779, //
    -0.078411, 0.930809, 0.147602, //
    0.004733, 0.691367, 0.303900, //
  ];

  // Protanomaly – red-weakness
  static const _protanomaly = [
    0.458064, 0.679578, -0.137642, //
    0.092785, 0.846313, 0.060902, //
    -0.007494, -0.016807, 1.024301, //
  ];

  // Deuteranomaly – green-weakness
  static const _deuteranomaly = [
    0.547494, 0.607765, -0.155259, //
    0.181692, 0.781742, 0.036566, //
    -0.010410, 0.027275, 0.983136, //
  ];

  // Tritanomaly – blue-weakness
  static const _tritanomaly = [
    0.967992, 0.011390, 0.020618, //
    0.004855, 0.917729, 0.077416, //
    0.000606, 0.418511, 0.580883, //
  ];

  // Achromatopsia – total color blindness (luminance only)
  static const _achromatopsia = [
    0.2126, 0.7152, 0.0722, //
    0.2126, 0.7152, 0.0722, //
    0.2126, 0.7152, 0.0722, //
  ];

  // Achromatomaly – partial monochromacy (blended luminance)
  static const _achromatomaly = [
    0.618, 0.320, 0.062, //
    0.163, 0.775, 0.062, //
    0.163, 0.320, 0.516, //
  ];

  /// Correction error-shift matrices used by the Daltonize algorithm.
  ///
  /// These matrices redistribute the color error (original − simulated) into
  /// channels the viewer can perceive, improving distinguishability.
  static List<double> correctionShiftFor(DaltonismEnum type) => switch (type) {
    DaltonismEnum.none => identity,
    DaltonismEnum.protanomaly ||
    DaltonismEnum.protanopia => _protanCorrection,
    DaltonismEnum.deuteranomaly ||
    DaltonismEnum.deuteranopia => _deutanCorrection,
    DaltonismEnum.tritanomaly ||
    DaltonismEnum.tritanopia => _tritanCorrection,
    DaltonismEnum.achromatopsia ||
    DaltonismEnum.achromatomaly => identity,
  };

  // Shifts red error into green/blue
  static const _protanCorrection = [
    0.0, 0.0, 0.0, //
    0.7, 1.0, 0.0, //
    0.7, 0.0, 1.0, //
  ];

  // Shifts green error into red/blue
  static const _deutanCorrection = [
    1.0, 0.7, 0.0, //
    0.0, 0.0, 0.0, //
    0.0, 0.7, 1.0, //
  ];

  // Shifts blue error into red/green
  static const _tritanCorrection = [
    1.0, 0.0, 0.7, //
    0.0, 1.0, 0.7, //
    0.0, 0.0, 0.0, //
  ];
}
