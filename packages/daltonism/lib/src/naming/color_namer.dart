import 'dart:ui';

import 'package:daltonism/src/utils/color_distance.dart';

/// Maps colors to human-readable names.
///
/// Useful for tooltips, alt-text, screen readers, and data legends where
/// the user may not be able to perceive the actual color.
abstract final class ColorNamer {
  /// Returns a human-readable name for the given [color].
  ///
  /// Matches against a curated set of named colors and returns the closest
  /// match by Euclidean RGB distance.
  static String name(Color color) =>
      nameWithConfidence(color).name;

  /// Returns the name and the distance to the closest named color.
  ///
  /// A distance of 0 means an exact match. Lower is better.
  static ({String name, double distance}) nameWithConfidence(Color color) {
    var bestName = 'unknown';
    var bestDistance = double.infinity;

    for (final entry in _namedColors.entries) {
      final dist = ColorDistance.euclidean(color, entry.value);
      if (dist < bestDistance) {
        bestDistance = dist;
        bestName = entry.key;
      }
    }
    return (name: bestName, distance: bestDistance);
  }

  // Curated named colors covering the full hue/value spectrum.
  static const _namedColors = {
    // Reds
    'red': Color(0xFFFF0000),
    'dark red': Color(0xFF8B0000),
    'crimson': Color(0xFFDC143C),
    'salmon': Color(0xFFFA8072),
    'light coral': Color(0xFFF08080),
    'indian red': Color(0xFFCD5C5C),
    'firebrick': Color(0xFFB22222),
    'maroon': Color(0xFF800000),

    // Pinks
    'pink': Color(0xFFFFC0CB),
    'hot pink': Color(0xFFFF69B4),
    'deep pink': Color(0xFFFF1493),
    'fuchsia': Color(0xFFFF00FF),
    'magenta': Color(0xFFFF00FF),
    'rose': Color(0xFFFF007F),

    // Oranges
    'orange': Color(0xFFFFA500),
    'dark orange': Color(0xFFFF8C00),
    'coral': Color(0xFFFF7F50),
    'tomato': Color(0xFFFF6347),
    'orange red': Color(0xFFFF4500),
    'peach': Color(0xFFFFDAB9),
    'apricot': Color(0xFFFBCEB1),

    // Yellows
    'yellow': Color(0xFFFFFF00),
    'gold': Color(0xFFFFD700),
    'amber': Color(0xFFFFBF00),
    'khaki': Color(0xFFF0E68C),
    'lemon': Color(0xFFFFF44F),
    'cream': Color(0xFFFFFDD0),

    // Greens
    'green': Color(0xFF00FF00),
    'lime': Color(0xFF00FF00),
    'dark green': Color(0xFF006400),
    'forest green': Color(0xFF228B22),
    'olive': Color(0xFF808000),
    'sea green': Color(0xFF2E8B57),
    'spring green': Color(0xFF00FF7F),
    'mint': Color(0xFF98FF98),
    'emerald': Color(0xFF50C878),
    'sage': Color(0xFFBCB88A),
    'chartreuse': Color(0xFF7FFF00),
    'teal': Color(0xFF008080),

    // Cyans
    'cyan': Color(0xFF00FFFF),
    'aqua': Color(0xFF00FFFF),
    'turquoise': Color(0xFF40E0D0),
    'aquamarine': Color(0xFF7FFFD4),
    'dark cyan': Color(0xFF008B8B),

    // Blues
    'blue': Color(0xFF0000FF),
    'navy': Color(0xFF000080),
    'royal blue': Color(0xFF4169E1),
    'sky blue': Color(0xFF87CEEB),
    'steel blue': Color(0xFF4682B4),
    'cornflower': Color(0xFF6495ED),
    'powder blue': Color(0xFFB0E0E6),
    'midnight blue': Color(0xFF191970),
    'azure': Color(0xFF007FFF),
    'cobalt': Color(0xFF0047AB),
    'periwinkle': Color(0xFFCCCCFF),
    'slate blue': Color(0xFF6A5ACD),

    // Purples
    'purple': Color(0xFF800080),
    'violet': Color(0xFFEE82EE),
    'indigo': Color(0xFF4B0082),
    'lavender': Color(0xFFE6E6FA),
    'plum': Color(0xFFDDA0DD),
    'orchid': Color(0xFFDA70D6),
    'dark violet': Color(0xFF9400D3),
    'amethyst': Color(0xFF9966CC),
    'mauve': Color(0xFFE0B0FF),
    'lilac': Color(0xFFC8A2C8),

    // Browns
    'brown': Color(0xFFA52A2A),
    'chocolate': Color(0xFFD2691E),
    'sienna': Color(0xFFA0522D),
    'saddle brown': Color(0xFF8B4513),
    'tan': Color(0xFFD2B48C),
    'beige': Color(0xFFF5F5DC),
    'wheat': Color(0xFFF5DEB3),
    'sandy brown': Color(0xFFF4A460),
    'peru': Color(0xFFCD853F),
    'coffee': Color(0xFF6F4E37),
    'bronze': Color(0xFFCD7F32),
    'caramel': Color(0xFFFFD59A),

    // Neutrals
    'white': Color(0xFFFFFFFF),
    'snow': Color(0xFFFFFAFA),
    'ivory': Color(0xFFFFFFF0),
    'light gray': Color(0xFFD3D3D3),
    'silver': Color(0xFFC0C0C0),
    'gray': Color(0xFF808080),
    'dark gray': Color(0xFFA9A9A9),
    'dim gray': Color(0xFF696969),
    'charcoal': Color(0xFF36454F),
    'black': Color(0xFF000000),
  };
}
