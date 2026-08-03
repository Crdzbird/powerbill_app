import 'package:dart_envs/src/firebase_envs.dart';

/// Dart environment variables.
///
/// This library provides access to environment variables defined in the Dart
final class DartEnvs with FirebaseEnvs {
  /// Singleton instance of [DartEnvs].
  factory DartEnvs() => _self;

  DartEnvs._internal();

  static final DartEnvs _self = DartEnvs._internal();

  /// The base URL for the application.
  String get baseUrl => const String.fromEnvironment('baseUrl');

  /// The app's Ed25519 signing key, base64, for the API's appauth check.
  ///
  /// Empty when the build was not given one, which is supported rather than
  /// broken: the client then sends no signature headers. Never committed —
  /// the private half belongs to whoever runs the API.
  String get appPrivateKey => const String.fromEnvironment('appPrivateKey');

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















  /// Firebase app ID for Windows.
  String get appIdWindows => const String.fromEnvironment('appIdWindows');

  /// Firebase app ID for Linux.
  String get appIdLinux => const String.fromEnvironment('appIdLinux');

  /// Firebase measurement ID for web.
  String get measurementIdWeb =>
      const String.fromEnvironment('measurementIdWeb');

  /// Firebase measurement ID for iOS and macOS.
  String get measurementIdWindows =>
      const String.fromEnvironment('measurementIdWindows');

  /// Whether the application is in debug mode.
  bool get debug => _debug == 'true';
}
