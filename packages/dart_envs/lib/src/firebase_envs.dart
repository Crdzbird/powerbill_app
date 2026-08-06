/// The Firebase half of the build-time configuration.
///
/// Split out because it is a dozen keys that move together and belong to one
/// service — `DartEnvs` mixes it in, so nothing that reads them changes.
mixin FirebaseEnvs {
  /// Firebase app ID for macOS.
  /// Firebase app ID for web.
  /// Firebase app ID for iOS and macOS.
  /// Firebase auth domain for iOS and macOS.
  /// Firebase auth domain for web and windows.
  /// Firebase API key for iOS and macOS.
  /// Firebase API key for Android.
  /// Firebase API key for web and windows.
  /// Firebase storage bucket.
  /// Firebase messaging sender ID.
  /// Firebase bundle ID for Apple.
  /// Firebase project ID.
  String get projectId => const String.fromEnvironment('projectId');

  String get bundleIdIosMac => const String.fromEnvironment('bundleIdIosMac');

  String get messagingSenderId =>
      const String.fromEnvironment('messagingSenderId');

  String get storageBucket => const String.fromEnvironment('storageBucket');

  String get apiKeyFirebaseWindowWeb =>
      const String.fromEnvironment('apiKeyFirebaseWindowWeb');

  String get apiKeyFirebaseAndroid =>
      const String.fromEnvironment('apiKeyFirebaseAndroid');

  String get apiKeyFirebaseIosMac =>
      const String.fromEnvironment('apiKeyFirebaseIosMac');

  String get authDomainWebWindows =>
      const String.fromEnvironment('authDomainWebWindows');

  String get appIdAndroid => const String.fromEnvironment('appIdAndroid');

  String get appIdIos => const String.fromEnvironment('appIdIos');

  String get appIdWeb => const String.fromEnvironment('appIdWeb');

  String get appIdMacos => const String.fromEnvironment('appIdMacos');
}
