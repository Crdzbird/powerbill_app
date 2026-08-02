import 'package:flutter/widgets.dart';

/// Reads platform-level accessibility settings related to color vision.
///
/// Use this to detect whether the OS already has color correction enabled,
/// avoiding double-correction when both the OS and the app apply adjustments.
abstract final class PlatformAccessibility {
  /// Whether the platform reports that the user has requested inverted
  /// colors (iOS/Android accessibility setting).
  static bool invertColorsEnabled(BuildContext context) =>
      MediaQuery.invertColorsOf(context);

  /// Whether the platform reports high-contrast mode is active.
  static bool highContrastEnabled(BuildContext context) =>
      MediaQuery.highContrastOf(context);

  /// Whether the platform prefers reduced motion / animations.
  static bool reduceMotionEnabled(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);

  /// Whether bold text is enabled at the OS level.
  static bool boldTextEnabled(BuildContext context) =>
      MediaQuery.boldTextOf(context);

  /// Returns `true` if the platform is already applying its own color
  /// correction (inverted colors or high contrast), meaning the app
  /// should be cautious about applying additional color transforms.
  static bool platformColorCorrectionActive(BuildContext context) =>
      invertColorsEnabled(context) || highContrastEnabled(context);

  /// Device pixel ratio, useful for adjusting rendering quality.
  static double devicePixelRatio(BuildContext context) =>
      MediaQuery.devicePixelRatioOf(context);

  /// Platform text scaler — important because color-blind users
  /// may also use larger text.
  static TextScaler textScaler(BuildContext context) =>
      MediaQuery.textScalerOf(context);
}
