part of 'local_font_datasource.dart';

final class LocalFont extends LocalFontDatasource {
  LocalFont(PreferencesDataSource preferencesDataSource)
    : _preferencesDataSource = preferencesDataSource;

  final PreferencesDataSource _preferencesDataSource;
  @override
  Future<void> change(String font) => _preferencesDataSource.write<String>(
    PreferencesEnum.font.cachedName,
    value: font,
  );

  @override
  FontEnum get localFont => FontEnum.fromId(
    _preferencesDataSource.read<String>(PreferencesEnum.font.cachedName) ?? '',
  );

  @override
  Stream<FontEnum?> get localFontStream => _preferencesDataSource
      .listen<String>(PreferencesEnum.font.cachedName)
      .mapTo(FontEnum.fromId as FontEnum);
}
