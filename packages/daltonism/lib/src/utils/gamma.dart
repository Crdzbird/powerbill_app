import 'dart:math' as math;
import 'dart:ui';

/// Shared sRGB gamma conversion and WCAG luminance utilities.
///
/// Used internally across the package to avoid duplicating the standard
/// sRGB transfer function and WCAG contrast calculations.
abstract final class Gamma {
  /// sRGB → linear (gamma decoding).
  static double srgbToLinear(double c) =>
      c <= 0.04045
          ? c / 12.92
          : math.pow((c + 0.055) / 1.055, 2.4).toDouble();

  /// linear → sRGB (gamma encoding).
  static double linearToSrgb(double c) =>
      c <= 0.0031308
          ? c * 12.92
          : 1.055 * math.pow(c, 1 / 2.4).toDouble() - 0.055;

  /// WCAG 2.1 relative luminance of a color.
  static double relativeLuminance(Color c) {
    final r = srgbToLinear(c.r);
    final g = srgbToLinear(c.g);
    final b = srgbToLinear(c.b);
    return 0.2126 * r + 0.7152 * g + 0.0722 * b;
  }

  /// WCAG contrast ratio between two colors (1.0–21.0).
  static double contrastRatio(Color a, Color b) {
    final lumA = relativeLuminance(a);
    final lumB = relativeLuminance(b);
    final lighter = math.max(lumA, lumB);
    final darker = math.min(lumA, lumB);
    return (lighter + 0.05) / (darker + 0.05);
  }
}
