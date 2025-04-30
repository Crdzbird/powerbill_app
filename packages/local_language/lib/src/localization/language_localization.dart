part of 'language_localization_datasource.dart';

final class LanguageLocalization extends LanguageLocalizationDatasource {
  LanguageLocalization(PreferencesDataSource preferencesDataSource)
    : _preferencesDataSource = preferencesDataSource;

  final PreferencesDataSource _preferencesDataSource;
  @override
  Future<void> change(String locale) => _preferencesDataSource.write<String>(
    PreferencesEnum.language.cachedName,
    value: locale,
  );

  @override
  String get language =>
      _preferencesDataSource.read<String>(
        PreferencesEnum.language.cachedName,
      ) ??
      '';

  @override
  Stream<String?> get languageStream => _preferencesDataSource.listen<String>(
    PreferencesEnum.language.cachedName,
  );
}
