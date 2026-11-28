part of 'app_group_settings.dart';

/// [AppGroupSettings] that keeps what it is given, for tests.
final class MemoryAppGroupSettings extends AppGroupSettings {
  /// Everything written, latest value per key.
  final Map<String, Object> values = {};

  @override
  Future<void> write(Map<String, Object> values) async =>
      this.values.addAll(values);
}
