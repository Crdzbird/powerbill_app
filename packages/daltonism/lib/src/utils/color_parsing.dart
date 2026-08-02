import 'dart:ui';

/// Utilities for parsing color strings into [Color] objects.
abstract final class ColorParsing {
  /// Parses a hex color string into a [Color].
  ///
  /// Supports formats:
  /// - `#RGB` → 3-digit shorthand
  /// - `#RRGGBB` → 6-digit
  /// - `#AARRGGBB` → 8-digit with alpha
  /// - `RGB`, `RRGGBB`, `AARRGGBB` — without `#` prefix
  ///
  /// Returns `null` if the string is not a valid hex color.
  static Color? tryParseHex(String hex) {
    var cleaned = hex.trim();
    if (cleaned.startsWith('#')) cleaned = cleaned.substring(1);

    int? value;

    switch (cleaned.length) {
      case 3:
        // #RGB → #RRGGBB
        final r = cleaned[0];
        final g = cleaned[1];
        final b = cleaned[2];
        value = int.tryParse('FF$r$r$g$g$b$b', radix: 16);
      case 6:
        value = int.tryParse('FF$cleaned', radix: 16);
      case 8:
        value = int.tryParse(cleaned, radix: 16);
      default:
        return null;
    }

    if (value == null) return null;

    return Color(value);
  }

  /// Parses a hex color string into a [Color].
  ///
  /// Throws [FormatException] if the string is not valid.
  static Color parseHex(String hex) {
    final result = tryParseHex(hex);
    if (result == null) {
      throw FormatException('Invalid hex color string', hex);
    }
    return result;
  }

  /// Parses an `rgb(r, g, b)` or `rgba(r, g, b, a)` string.
  ///
  /// Values are expected as integers 0–255 for RGB and a float 0.0–1.0
  /// for alpha. Returns `null` if parsing fails.
  static Color? tryParseRgb(String rgb) {
    final cleaned = rgb.trim().toLowerCase();

    final rgbaMatch = RegExp(
      r'rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*(?:,\s*([\d.]+))?\s*\)',
    ).firstMatch(cleaned);

    if (rgbaMatch == null) return null;

    final r = int.tryParse(rgbaMatch.group(1)!);
    final g = int.tryParse(rgbaMatch.group(2)!);
    final b = int.tryParse(rgbaMatch.group(3)!);
    final aStr = rgbaMatch.group(4);
    final a = aStr != null ? double.tryParse(aStr) : 1.0;

    if (r == null || g == null || b == null || a == null) return null;

    return Color.from(
      alpha: a.clamp(0.0, 1.0),
      red: (r / 255).clamp(0.0, 1.0),
      green: (g / 255).clamp(0.0, 1.0),
      blue: (b / 255).clamp(0.0, 1.0),
    );
  }

  /// Parses an `hsl(h, s%, l%)` or `hsla(h, s%, l%, a)` string.
  ///
  /// Returns `null` if parsing fails.
  static Color? tryParseHsl(String hsl) {
    final cleaned = hsl.trim().toLowerCase();

    final match = RegExp(
      r'hsla?\(\s*([\d.]+)\s*,\s*([\d.]+)%?\s*,\s*([\d.]+)%?'
      r'\s*(?:,\s*([\d.]+))?\s*\)',
    ).firstMatch(cleaned);

    if (match == null) return null;

    final h = double.tryParse(match.group(1)!);
    final s = double.tryParse(match.group(2)!);
    final l = double.tryParse(match.group(3)!);
    final aStr = match.group(4);
    final a = aStr != null ? double.tryParse(aStr) : 1.0;

    if (h == null || s == null || l == null || a == null) return null;

    return hslToColor(
      h % 360,
      (s / 100).clamp(0.0, 1.0),
      (l / 100).clamp(0.0, 1.0),
      a.clamp(0.0, 1.0),
    );
  }

  /// Attempts to parse [value] as hex, rgb(), or hsl().
  ///
  /// Returns `null` if none of the formats match.
  static Color? tryParse(String value) =>
      tryParseHex(value) ?? tryParseRgb(value) ?? tryParseHsl(value);

  /// Converts HSL values to a [Color].
  ///
  /// [h] is in degrees (0–360), [s] and [l] are in 0.0–1.0 range.
  static Color hslToColor(double h, double s, double l, [double a = 1.0]) {
    final hNorm = h / 360;
    final q = l < 0.5 ? l * (1 + s) : l + s - l * s;
    final p = 2 * l - q;

    final r = _hueToRgb(p, q, hNorm + 1 / 3);
    final g = _hueToRgb(p, q, hNorm);
    final b = _hueToRgb(p, q, hNorm - 1 / 3);

    return Color.from(alpha: a, red: r, green: g, blue: b);
  }

  static double _hueToRgb(double p, double q, double t) {
    var tNorm = t;
    if (tNorm < 0) tNorm += 1;
    if (tNorm > 1) tNorm -= 1;
    if (tNorm < 1 / 6) return p + (q - p) * 6 * tNorm;
    if (tNorm < 1 / 2) return q;
    if (tNorm < 2 / 3) return p + (q - p) * (2 / 3 - tNorm) * 6;
    return p;
  }
}
