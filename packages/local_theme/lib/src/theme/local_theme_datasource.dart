import 'dart:async';

import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';

part 'local_theme.dart';

sealed class LocalThemeDatasource {
  Future<void> change(ThemeMode themeMode);
  ThemeMode get mode;
  Stream<ThemeMode?> get modeStream;
}
