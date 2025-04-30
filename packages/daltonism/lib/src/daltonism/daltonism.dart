part of 'daltonism_datasource.dart';

final class Daltonism extends DaltonismDatasource {
  Daltonism(PreferencesDataSource preferencesDataSource)
    : _preferencesDataSource = preferencesDataSource;

  final PreferencesDataSource _preferencesDataSource;

  @override
  Future<void> change(String colorBlindnessType) =>
      _preferencesDataSource.write<String>(
        PreferencesEnum.colorBlindness.cachedName,
        value: colorBlindnessType,
      );

  @override
  DaltonismEnum get daltonism => DaltonismEnum.fromId(
    _preferencesDataSource.read<String>(
          PreferencesEnum.colorBlindness.cachedName,
        ) ??
        '',
  );

  @override
  Stream<DaltonismEnum> get daltonismStream => _preferencesDataSource
      .listen<String>(PreferencesEnum.colorBlindness.cachedName)
      .mapToFunction(DaltonismEnum.fromId);
}
