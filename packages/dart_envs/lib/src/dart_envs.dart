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

  /// Notification ID for the application.
  String get notificationId => const String.fromEnvironment('notificationId');

  /// The notification channel for the application.
  String get notificationChannel =>
      const String.fromEnvironment('notificationChannel');

  /// The notification channel name for the application.
  String get notificationChannelDescription =>
      const String.fromEnvironment('notificationChannelDescription');

  /// The API key for onesignal.
  String get onesignalApiKey => const String.fromEnvironment('onesignalApiKey');

  /// Debug mode flag for the application.
  String get _debug =>
      const String.fromEnvironment('debug', defaultValue: 'false');

  /// The ad unit ID for iOS.
  String get iosAdUnitId => const String.fromEnvironment('iosAdUnitId');

  /// The ad unit ID for Android.
  String get androidAdUnitId => const String.fromEnvironment('androidAdUnitId');

  /// Whether the application is in debug mode.
  bool get debug => _debug == 'true';
}
