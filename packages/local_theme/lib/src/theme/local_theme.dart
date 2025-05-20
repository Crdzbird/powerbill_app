part of 'local_theme_datasource.dart';

final class LocalTheme extends LocalThemeDatasource {
  LocalTheme(PreferencesDataSource preferencesDataSource)
    : _preferencesDataSource = preferencesDataSource;

  final PreferencesDataSource _preferencesDataSource;
  @override
  Future<void> change(ThemeMode themeMode) => _preferencesDataSource
      .write<String>(PreferencesEnum.theme.cachedName, value: themeMode.name);

  @override
  ThemeMode get mode => ThemeModeExtension.from(
    _preferencesDataSource.read<String>(PreferencesEnum.theme.cachedName) ?? '',
  );

  @override
  Stream<ThemeMode?> get modeStream => _preferencesDataSource
      .listen<String>(PreferencesEnum.theme.cachedName)
      .mapTo(ThemeModeExtension.from as ThemeMode);
}
