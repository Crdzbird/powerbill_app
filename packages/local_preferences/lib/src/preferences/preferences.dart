part of 'preferences_datasource.dart';

final class Preferences implements PreferencesDataSource {
  const Preferences(
    SharedPreferencesWithCache sharedPreferences,
    SharedPreferencesAsync sharedPreferencesAsync,
  ) : _sharedPreferences = sharedPreferences,
      _sharedPreferencesAsync = sharedPreferencesAsync;
  final SharedPreferencesWithCache _sharedPreferences;
  final SharedPreferencesAsync _sharedPreferencesAsync;

  @override
  Future<void> write<T>(String key, {required T value}) => switch (T) {
    const (String) => _sharedPreferences.setString(key, value as String),
    const (int) => _sharedPreferences.setInt(key, value as int),
    const (double) => _sharedPreferences.setDouble(key, value as double),
    const (bool) => _sharedPreferences.setBool(key, value as bool),
    const (List<String>) => _sharedPreferences.setStringList(
      key,
      value as List<String>,
    ),
    _ => throw ArgumentError('Unsupported value type'),
  };

  @override
  T? read<T>(String key) => _sharedPreferences.get(key) as T?;

  @override
  Future<void> clearAll() => _sharedPreferences.clear();

  @override
  Future<void> clear(String key) => _sharedPreferences.remove(key);

  @override
  Future<void> reload() => _sharedPreferences.reloadCache();

  @override
  Stream<T?> listen<T>(String key) async* {
    if (T == String) yield await _sharedPreferencesAsync.getString(key) as T?;
    if (T == int) yield await _sharedPreferencesAsync.getInt(key) as T?;
    if (T == double) yield await _sharedPreferencesAsync.getDouble(key) as T?;
    if (T == bool) yield await _sharedPreferencesAsync.getBool(key) as T?;
    if (T == List<String>) {
      yield await _sharedPreferencesAsync.getStringList(key) as T?;
    }
  }

  @override
  Future<void> writeAsync<T>(String key, {required T value}) async {
    return switch (T) {
      const (String) => _sharedPreferencesAsync.setString(key, value as String),
      const (int) => _sharedPreferencesAsync.setInt(key, value as int),
      const (double) => _sharedPreferencesAsync.setDouble(key, value as double),
      const (bool) => _sharedPreferencesAsync.setBool(key, value as bool),
      const (List<String>) => _sharedPreferencesAsync.setStringList(
        key,
        value as List<String>,
      ),
      _ => throw ArgumentError('Unsupported value type'),
    };
  }

  @override
  Future<void> clearAsync(String key) => _sharedPreferencesAsync.remove(key);
}
