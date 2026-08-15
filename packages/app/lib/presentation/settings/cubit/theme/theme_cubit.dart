import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_theme/local_theme.dart';
import 'package:material_ui/material_ui.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(LocalThemeDatasource themeDatasource)
    : _themeDatasource = themeDatasource,
      super(themeDatasource.mode);
  final LocalThemeDatasource _themeDatasource;

  void toggleLightTheme() => emit(ThemeMode.light);

  void toggleDarkTheme() => emit(ThemeMode.dark);

  void toggleSystemTheme() => emit(ThemeMode.system);

  Future<void> updatePreferences(ThemeMode themeMode) =>
      _themeDatasource.change(themeMode);

  ThemeEnum get themeEnum => ThemeEnum.fromId(state.name);

  void init() => emit(_themeDatasource.mode);

  Future<void> changeTheme(String? theme) async {
    await _themeDatasource.change(ThemeModeExtension.from(theme ?? ''));
    if (theme == null) return toggleSystemTheme();
    if (theme == ThemeEnum.light.theme) return toggleLightTheme();
    if (theme == ThemeEnum.dark.theme) return toggleDarkTheme();
    if (theme == ThemeEnum.system.theme) return toggleSystemTheme();
  }
}
