import 'package:daltonism/src/enum/daltonism_enum.dart';
import 'package:daltonism/src/enum/severity_enum.dart';

part 'daltonism.dart';

/// Minimal key-value storage interface that [Daltonism] depends on.
///
/// Implement this to plug in any persistence backend (SharedPreferences,
/// Hive, in-memory, etc.). The package ships with no concrete implementation
/// so it stays dependency-free.
///
/// ```dart
/// class SharedPrefsStorage implements DaltonismStorage {
///   final SharedPreferencesWithCache _prefs;
///   SharedPrefsStorage(this._prefs);
///
///   @override
///   Future<void> write(String key, String value) =>
///       _prefs.setString(key, value);
///
///   @override
///   String? read(String key) => _prefs.getString(key);
///
///   @override
///   Stream<String?> listen(String key) =>
///       Stream.value(_prefs.getString(key));
/// }
/// ```
abstract interface class DaltonismStorage {
  /// Persists [value] under [key].
  Future<void> write(String key, String value);

  /// Reads the value stored under [key], or `null` if absent.
  String? read(String key);

  /// Returns a stream of values for [key], emitting whenever it changes.
  Stream<String?> listen(String key);
}

/// Public API for managing color vision deficiency preferences.
sealed class DaltonismDatasource {
  Future<void> changeDaltonism(DaltonismEnum type);
  Future<void> changeSeverity(Severity severity);
  Future<void> changeCustomFactor(double factor);
  DaltonismEnum get daltonism;
  Severity get severity;
  double get customFactor;
  Stream<DaltonismEnum> get daltonismStream;
  Stream<Severity> get severityStream;
  Stream<double> get customFactorStream;
}
