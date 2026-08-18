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
  T? read<T>(String key) {
    final stored = _sharedPreferences.get(key);
    // A string list comes back as `List<Object?>`, whatever went in, so the
    // plain cast below throws on every read of one. It threw on the Best hours
    // card the moment anything had been stored, and no test caught it because
    // `MemoryPreferences` hands back the very list it was given.
    if (stored is List && T == List<String>) return stored.cast<String>() as T;
    return stored as T?;
  }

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
