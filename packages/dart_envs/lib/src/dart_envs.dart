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

  /// Firebase project ID.
  String get projectId => const String.fromEnvironment('projectId');

  /// Firebase bundle ID for Apple.
  String get bundleIdIosMac => const String.fromEnvironment('bundleIdIosMac');

  /// Firebase messaging sender ID.
  String get messagingSenderId =>
      const String.fromEnvironment('messagingSenderId');

  /// Firebase storage bucket.
  String get storageBucket => const String.fromEnvironment('storageBucket');

  /// Firebase API key for web and windows.
  String get apiKeyFirebaseWindowWeb =>
      const String.fromEnvironment('apiKeyFirebaseWindowWeb');

  /// Firebase API key for Android.
  String get apiKeyFirebaseAndroid =>
      const String.fromEnvironment('apiKeyFirebaseAndroid');

  /// Firebase API key for iOS and macOS.
  String get apiKeyFirebaseIosMac =>
      const String.fromEnvironment('apiKeyFirebaseIosMac');

  /// Firebase auth domain for web and windows.
  String get authDomainWebWindows =>
      const String.fromEnvironment('authDomainWebWindows');

  /// Firebase auth domain for iOS and macOS.
  String get appIdAndroid => const String.fromEnvironment('appIdAndroid');

  /// Firebase app ID for iOS and macOS.
  String get appIdIos => const String.fromEnvironment('appIdIos');

  /// Firebase app ID for web.
  String get appIdWeb => const String.fromEnvironment('appIdWeb');

  /// Firebase app ID for macOS.
  String get appIdMacos => const String.fromEnvironment('appIdMacos');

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

  String get homeWidgetGroupId =>
      const String.fromEnvironment('homeWidgetGroupId');

  /// Whether the application is in debug mode.
  bool get debug => _debug == 'true';
}
