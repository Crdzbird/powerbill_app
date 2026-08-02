import 'package:daltonism/daltonism.dart';
import 'package:local_preferences/local_preferences.dart';

/// Bridges [PreferencesDataSource] to [DaltonismStorage] so that the
/// daltonism package can be used without a direct dependency on
/// local_preferences.
final class PreferencesStorageAdapter implements DaltonismStorage {
  const PreferencesStorageAdapter(this._preferences);

  final PreferencesDataSource _preferences;

  @override
  Future<void> write(String key, String value) =>
      _preferences.write<String>(key, value: value);

  @override
  String? read(String key) => _preferences.read<String>(key);

  @override
  Stream<String?> listen(String key) => _preferences.listen<String>(key);
}
