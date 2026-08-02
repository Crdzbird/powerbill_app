import 'dart:ui';

/// Exports a list of colors in various formats for cross-platform use.
abstract final class PaletteExporter {
  /// Exports colors as a list of hex strings (e.g., `#FF5733`).
  static List<String> toHex(List<Color> colors) =>
      colors.map(_colorToHex).toList();

  /// Exports colors as CSS custom properties (variables).
  ///
  /// ```css
  /// :root {
  ///   --palette-0: #FF5733;
  ///   --palette-1: #33FF57;
  /// }
  /// ```
  static String toCssVariables(
    List<Color> colors, {
    String prefix = 'palette',
  }) {
    final buffer = StringBuffer(':root {\n');
    for (var i = 0; i < colors.length; i++) {
      buffer.writeln('  --$prefix-$i: ${_colorToHex(colors[i])};');
    }
    buffer.write('}');
    return buffer.toString();
  }

  /// Exports colors as a Dart `List<Color>` literal string.
  static String toDartLiteral(List<Color> colors) {
    final entries = colors.map((c) {
      final hex = _colorToArgbHex(c);
      return '  Color(0x$hex),';
    }).join('\n');
    return 'const [\n$entries\n]';
  }

  /// Exports colors as a JSON array of hex strings.
  static String toJson(List<Color> colors) {
    final entries = colors.map((c) => '"${_colorToHex(c)}"').join(', ');
    return '[$entries]';
  }

  /// Exports colors as SCSS variables.
  ///
  /// ```scss
  /// $palette-0: #FF5733;
  /// $palette-1: #33FF57;
  /// ```
  static String toScssVariables(
    List<Color> colors, {
    String prefix = 'palette',
  }) {
    final buffer = StringBuffer();
    for (var i = 0; i < colors.length; i++) {
      buffer.writeln('\$$prefix-$i: ${_colorToHex(colors[i])};');
    }
    return buffer.toString().trimRight();
  }

  /// Exports colors as a Tailwind CSS config `colors` object.
  ///
  /// ```js
  /// {
  ///   'palette-0': '#FF5733',
  ///   'palette-1': '#33FF57',
  /// }
  /// ```
  static String toTailwindConfig(
    List<Color> colors, {
    String prefix = 'palette',
  }) {
    final buffer = StringBuffer('{\n');
    for (var i = 0; i < colors.length; i++) {
      buffer.writeln("  '$prefix-$i': '${_colorToHex(colors[i])}',");
    }
    buffer.write('}');
    return buffer.toString();
  }

  /// Exports colors as RGB tuples: `rgb(r, g, b)`.
  static List<String> toRgb(List<Color> colors) =>
      colors.map(_colorToRgb).toList();

  static String _colorToHex(Color c) {
    final r = (c.r * 255).round().toRadixString(16).padLeft(2, '0');
    final g = (c.g * 255).round().toRadixString(16).padLeft(2, '0');
    final b = (c.b * 255).round().toRadixString(16).padLeft(2, '0');
    return '#${r.toUpperCase()}${g.toUpperCase()}${b.toUpperCase()}';
  }

  static String _colorToArgbHex(Color c) {
    final a = (c.a * 255).round().toRadixString(16).padLeft(2, '0');
    final r = (c.r * 255).round().toRadixString(16).padLeft(2, '0');
    final g = (c.g * 255).round().toRadixString(16).padLeft(2, '0');
    final b = (c.b * 255).round().toRadixString(16).padLeft(2, '0');
    return '${a.toUpperCase()}${r.toUpperCase()}'
        '${g.toUpperCase()}${b.toUpperCase()}';
  }

  static String _colorToRgb(Color c) {
    final r = (c.r * 255).round();
    final g = (c.g * 255).round();
    final b = (c.b * 255).round();
    return 'rgb($r, $g, $b)';
  }
}
