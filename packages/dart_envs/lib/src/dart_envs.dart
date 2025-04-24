/// Dart environment variables.
///
/// This library provides access to environment variables defined in the Dart
final class DartEnvs {
  /// Singleton instance of [DartEnvs].
  factory DartEnvs() => _self;

  DartEnvs._internal();

  static final DartEnvs _self = DartEnvs._internal();

  /// The base URL for the application.
  String get baseUrl => const String.fromEnvironment('baseUrl');

  /// The database name for the application.
  String get databaseName => const String.fromEnvironment(
    'databaseName',
    defaultValue: 'powerbill.db',
  );

  /// The API key for onesignal.
  String get onesignalApiKey => const String.fromEnvironment('onesignalApiKey');
}
