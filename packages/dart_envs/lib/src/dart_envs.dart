import 'package:dart_envs/src/environment_envs.dart';
import 'package:dart_envs/src/firebase_envs.dart';

/// Dart environment variables.
///
/// This library provides access to environment variables defined in the Dart
final class DartEnvs with EnvironmentEnvs, FirebaseEnvs {
  /// Singleton instance of [DartEnvs].
  factory DartEnvs() => _self;

  DartEnvs._internal();

  static final DartEnvs _self = DartEnvs._internal();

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

  /// The numeric App Store id, for the "Rate PowerBill" fallback.
  ///
  /// Empty until the app has a listing, and empty is a meaningful value: with
  /// no id, iOS has nowhere to send someone, so the fallback is skipped rather
  /// than opening the store's "not found" page. Android never needs it — it
  /// resolves the listing from the package name.
  String get appStoreId => const String.fromEnvironment('appStoreId');

  /// Where "Report a problem" sends its mail.
  ///
  /// A define rather than a literal in the widget: it is a real person's
  /// address, it belongs to whoever runs the build, and a fork should not
  /// inherit it silently.
  String get supportEmail => const String.fromEnvironment('supportEmail');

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
