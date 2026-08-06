import 'package:dart_envs/dart_envs.dart';
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

sealed class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return _checked(_web);
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => _checked(_android),
      TargetPlatform.iOS => _checked(_ios),
      TargetPlatform.macOS => _checked(_macos),
      TargetPlatform.windows => _checked(_windows),
      _ =>
        throw UnsupportedError(
          'DefaultFirebaseOptions not supported for this platform.',
        ),
    };
  }

  /// Refuses to hand back options that were never supplied.
  ///
  /// Every field here comes from a `--dart-define`, so a build launched
  /// without them gets an object full of empty strings rather than nothing at
  /// all. That is worse than a missing value, because iOS and Android have
  /// already configured Firebase themselves from the bundled
  /// `GoogleService-Info.plist` and `google-services.json`. Handing the blank
  /// options to `Firebase.initializeApp` then asks for a *second* default app
  /// that disagrees with the first, and the failure comes back as
  ///
  ///     [core/duplicate-app] A Firebase App named "[DEFAULT]" already exists
  ///
  /// which sends whoever reads it looking for a double initialisation that is
  /// not there. The cause is three empty defines, so that is what this says.
  static FirebaseOptions _checked(FirebaseOptions options) {
    final missing = <String>[
      if (options.apiKey.isEmpty) 'apiKeyFirebase*',
      if (options.appId.isEmpty) 'appId*',
      if (options.projectId.isEmpty) 'projectId',
    ];
    if (missing.isEmpty) return options;

    throw StateError(
      'Firebase is not configured for $defaultTargetPlatform: '
      '${missing.join(', ')} came through empty. '
      'Pass them with --dart-define, as tool/release.sh and the IDE launch '
      'configurations do. This is not a duplicate-app problem.',
    );
  }

  static final FirebaseOptions _web = FirebaseOptions(
    apiKey: DartEnvs().apiKeyFirebaseWindowWeb,
    appId: DartEnvs().appIdWeb,
    messagingSenderId: DartEnvs().messagingSenderId,
    projectId: DartEnvs().projectId,
    authDomain: DartEnvs().authDomainWebWindows,
    storageBucket: DartEnvs().storageBucket,
    measurementId: DartEnvs().measurementIdWeb,
  );

  static final FirebaseOptions _android = FirebaseOptions(
    apiKey: DartEnvs().apiKeyFirebaseAndroid,
    appId: DartEnvs().appIdAndroid,
    messagingSenderId: DartEnvs().messagingSenderId,
    projectId: DartEnvs().projectId,
    storageBucket: DartEnvs().storageBucket,
  );

  static final FirebaseOptions _ios = FirebaseOptions(
    apiKey: DartEnvs().apiKeyFirebaseIosMac,
    appId: DartEnvs().appIdIos,
    messagingSenderId: DartEnvs().messagingSenderId,
    projectId: DartEnvs().projectId,
    storageBucket: DartEnvs().storageBucket,
    iosBundleId: DartEnvs().bundleIdIosMac,
  );

  static final FirebaseOptions _macos = FirebaseOptions(
    apiKey: DartEnvs().apiKeyFirebaseIosMac,
    appId: DartEnvs().appIdMacos,
    messagingSenderId: DartEnvs().messagingSenderId,
    projectId: DartEnvs().projectId,
    storageBucket: DartEnvs().storageBucket,
    iosBundleId: DartEnvs().bundleIdIosMac,
  );

  static final FirebaseOptions _windows = FirebaseOptions(
    apiKey: DartEnvs().apiKeyFirebaseWindowWeb,
    appId: DartEnvs().appIdWindows,
    messagingSenderId: DartEnvs().messagingSenderId,
    projectId: DartEnvs().projectId,
    authDomain: DartEnvs().authDomainWebWindows,
    storageBucket: DartEnvs().storageBucket,
    measurementId: DartEnvs().measurementIdWindows,
  );
}
