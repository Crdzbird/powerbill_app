import 'package:dart_envs/dart_envs.dart';
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

sealed class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return _web;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => _android,
      TargetPlatform.iOS => _ios,
      TargetPlatform.macOS => _macos,
      TargetPlatform.windows => _windows,
      _ =>
        throw UnsupportedError(
          'DefaultFirebaseOptions not supported for this platform.',
        ),
    };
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
