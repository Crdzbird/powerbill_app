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
  Future<void> write<T>(String key, {required T value}) => switch (value) {
    final String typed => _sharedPreferences.setString(key, typed),
    final int typed => _sharedPreferences.setInt(key, typed),
    final double typed => _sharedPreferences.setDouble(key, typed),
    final bool typed => _sharedPreferences.setBool(key, typed),
    final List<String> typed => _sharedPreferences.setStringList(key, typed),
    _ => throw ArgumentError.value(
      value,
      'value',
      'Unsupported preference type',
    ),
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
  Future<void> writeAsync<T>(String key, {required T value}) => switch (value) {
    final String typed => _sharedPreferencesAsync.setString(key, typed),
    final int typed => _sharedPreferencesAsync.setInt(key, typed),
    final double typed => _sharedPreferencesAsync.setDouble(key, typed),
    final bool typed => _sharedPreferencesAsync.setBool(key, typed),
    final List<String> typed => _sharedPreferencesAsync.setStringList(
      key,
      typed,
    ),
    _ => throw ArgumentError.value(
      value,
      'value',
      'Unsupported preference type',
    ),
  };

  @override
  Future<void> clearAsync(String key) => _sharedPreferencesAsync.remove(key);
}
