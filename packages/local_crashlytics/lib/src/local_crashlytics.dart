part of 'crashlytics_datasource.dart';

/// [CrashlyticsDatasource] over the real Firebase Crashlytics.
final class LocalCrashlytics extends CrashlyticsDatasource {
  /// Reports through [crashlytics]. [debug] decides whether this is a debug
  /// build, which never collects.
  const factory LocalCrashlytics(
    FirebaseCrashlytics crashlytics, {
    bool debug,
  }) = LocalCrashlytics._;

  const LocalCrashlytics._(this._crashlytics, {this._debug = kDebugMode});

  final FirebaseCrashlytics _crashlytics;
  final bool _debug;

  @override
  Future<void> setCollection({required bool allowed}) =>
      _crashlytics.setCrashlyticsCollectionEnabled(allowed && !_debug);

  @override
  Future<void> log(String message) => _crashlytics.log(message);

  @override
  Future<void> recordError(
    Object error,
    StackTrace? stack, {
    bool fatal = false,
    String? reason,
  }) => _crashlytics.recordError(error, stack, fatal: fatal, reason: reason);

  @override
  Future<void> recordFlutterError(
    FlutterErrorDetails details, {
    bool fatal = false,
  }) => _crashlytics.recordFlutterError(details, fatal: fatal);

  @override
  Future<void> setKeys(Map<String, Object> keys) async {
    for (final MapEntry(:key, :value) in keys.entries) {
      await _crashlytics.setCustomKey(key, value);
    }
  }
}
