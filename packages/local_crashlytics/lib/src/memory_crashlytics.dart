part of 'crashlytics_datasource.dart';

/// A [CrashlyticsDatasource] that keeps what it is sent, for tests.
final class MemoryCrashlytics extends CrashlyticsDatasource {
  /// Whether collection is on.
  bool collecting = false;

  /// Every breadcrumb, oldest first.
  final List<String> breadcrumbs = [];

  /// Every error reported, oldest first.
  final List<ReportedError> errors = [];

  /// The custom keys, latest value per key.
  final Map<String, Object> keys = {};

  @override
  Future<void> setCollection({required bool allowed}) async =>
      collecting = allowed;

  @override
  Future<void> log(String message) async => breadcrumbs.add(message);

  @override
  Future<void> recordError(
    Object error,
    StackTrace? stack, {
    bool fatal = false,
    String? reason,
  }) async => errors.add(ReportedError(error, fatal: fatal, reason: reason));

  @override
  Future<void> recordFlutterError(
    FlutterErrorDetails details, {
    bool fatal = false,
  }) async => errors.add(ReportedError(details.exception, fatal: fatal));

  @override
  Future<void> setKeys(Map<String, Object> keys) async =>
      this.keys.addAll(keys);
}
