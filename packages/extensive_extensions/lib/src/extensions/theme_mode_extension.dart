import 'package:material_ui/material_ui.dart';

extension ThemeModeExtension on ThemeMode {
  static ThemeMode from(String value) => switch (value) {
    'system' => ThemeMode.system,
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };
}
