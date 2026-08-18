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
///   * a string list is stored as `List<Object?>`, because that is what the
///     platform hands back whatever went in. It used to keep the very list it
///     was given, which made `read<List<String>>` succeed here and throw on a
///     device — a crash on the Best hours card that every test missed;
///   * [listen] emits the current value once and closes, because that is what
///     the real implementation does — despite the name, it does not notify on
///     later writes.
final class MemoryPreferences implements PreferencesDataSource {
  /// Creates a store, optionally pre-seeded with [initial] values.
  MemoryPreferences({Map<String, Object?>? initial}) : _values = {...?initial};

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
    // Widened deliberately. `SharedPreferences.get` returns `List<Object?>`
    // for a string list however it was written, and a fake that kept the
    // narrower type would let a broken cast pass here and fail on a device.
    _values[key] = value is List<String> ? List<Object?>.from(value) : value;
  }

  @override
  T? read<T>(String key) => _read<T>(_values[key]);

  /// The same widening the real store does on the way out.
  T? _read<T>(Object? stored) {
    if (stored is List && T == List<String>) return stored.cast<String>() as T;
    return stored as T?;
  }

  @override
  Future<void> clearAll() async => _values.clear();

  @override
  Future<void> clear(String key) async => _values.remove(key);

  @override
  Future<void> reload() async {}

  @override
  Stream<T?> listen<T>(String key) async* {
    yield _read<T>(_values[key]);
  }

  @override
  Future<void> writeAsync<T>(String key, {required T value}) =>
      write(key, value: value);

  @override
  Future<void> clearAsync(String key) => clear(key);
}
