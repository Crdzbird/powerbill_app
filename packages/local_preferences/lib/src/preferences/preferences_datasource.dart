import 'package:shared_preferences/shared_preferences.dart';

part 'memory_preferences.dart';
part 'preferences.dart';

sealed class PreferencesDataSource {
  Future<void> write<T>(String key, {required T value});
  T? read<T>(String key);
  Future<void> clear(String key);
  Future<void> clearAll();
  Future<void> reload();
  Future<void> writeAsync<T>(String key, {required T value});
  Future<void> clearAsync(String key);
  Stream<T?> listen<T>(String key);
}
