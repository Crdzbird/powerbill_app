part of 'preferences_datasource.dart';

/// An in-memory [PreferencesDataSource] for tests, previews, and anywhere
/// there is no platform channel to talk to.
///
/// This lives inside the library on purpose: [PreferencesDataSource] is
/// `sealed`, so nothing outside `local_preferences` can implement it. Without
/// this, a test that wanted to control stored settings had to bind the
/// `shared_preferences` platform channel and reach through a plugin to assert
/// on a boolean.
///
/// It matches [Preferences] rather than improving on it, so a test that passes
/// here is evidence about production:
///
///   * [read] casts like the real one does, so a type mismatch throws rather
///     than quietly reading null;
///   * [listen] emits the current value once and closes, because that is what
///     the real implementation does — despite the name, it does not notify on
///     later writes.
final class MemoryPreferences implements PreferencesDataSource {
  /// Creates a store, optionally pre-seeded with [initial] values.
  MemoryPreferences({Map<String, Object?>? initial})
    : _values = {...?initial};

  final Map<String, Object?> _values;

  /// The stored values, for asserting on what a unit under test wrote.
  Map<String, Object?> get values => Map.unmodifiable(_values);

  @override
  Future<void> write<T>(String key, {required T value}) async {
    // The same type gate as the real store, so an unsupported type fails in a
    // test instead of at runtime on a device.
    if (value is! String &&
        value is! int &&
        value is! double &&
        value is! bool &&
        value is! List<String>) {
      throw ArgumentError.value(value, 'value', 'Unsupported preference type');
    }
    _values[key] = value;
  }

  @override
  T? read<T>(String key) => _values[key] as T?;

  @override
  Future<void> clearAll() async => _values.clear();

  @override
  Future<void> clear(String key) async => _values.remove(key);

  @override
  Future<void> reload() async {}

  @override
  Stream<T?> listen<T>(String key) async* {
    yield _values[key] as T?;
  }

  @override
  Future<void> writeAsync<T>(String key, {required T value}) =>
      write(key, value: value);

  @override
  Future<void> clearAsync(String key) => clear(key);
}
