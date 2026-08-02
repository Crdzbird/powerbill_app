part of 'daltonism_datasource.dart';

final class Daltonism extends DaltonismDatasource {
  Daltonism(DaltonismStorage storage) : _storage = storage;

  static const _daltonismKey = 'colorBlindness';
  static const _severityKey = 'colorBlindnessSeverity';
  static const _customFactorKey = 'colorBlindnessCustomFactor';

  final DaltonismStorage _storage;

  @override
  Future<void> changeDaltonism(DaltonismEnum type) =>
      _storage.write(_daltonismKey, type.type);

  @override
  Future<void> changeSeverity(Severity severity) =>
      _storage.write(_severityKey, severity.name);

  @override
  Future<void> changeCustomFactor(double factor) =>
      _storage.write(_customFactorKey, factor.clamp(0, 1).toString());

  @override
  DaltonismEnum get daltonism =>
      DaltonismEnum.fromId(_storage.read(_daltonismKey));

  @override
  Severity get severity =>
      Severity.fromName(_storage.read(_severityKey));

  @override
  double get customFactor =>
      double.tryParse(_storage.read(_customFactorKey) ?? '') ?? 1.0;

  @override
  Stream<DaltonismEnum> get daltonismStream => _storage
      .listen(_daltonismKey)
      .map(DaltonismEnum.fromId);

  @override
  Stream<Severity> get severityStream => _storage
      .listen(_severityKey)
      .map(Severity.fromName);

  @override
  Stream<double> get customFactorStream => _storage
      .listen(_customFactorKey)
      .map(_parseFactorOrDefault);

  static double _parseFactorOrDefault(String? value) =>
      double.tryParse(value ?? '') ?? 1.0;
}
