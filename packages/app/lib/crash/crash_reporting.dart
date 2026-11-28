import 'package:app/crash/app_bloc_observer.dart';
import 'package:birdy_logger/birdy_logger.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:local_crashlytics/local_crashlytics.dart';
import 'package:local_firebase/local_firebase.dart';

/// Wires crash reporting for the app's own isolate. Call once Firebase is
/// initialised and before anything that could throw.
///
/// Collection stays off here: the consent answer turns it on, through
/// `GdprCubit`, and a debug build never collects.
Future<CrashlyticsDatasource> startCrashReporting() async {
  final crash = LocalCrashlytics(FirebaseCrashlytics.instance);
  Bloc.observer = AppBlocObserver(crash);
  await _install(crash);
  return crash;
}

/// The same for the push handler's isolate, which shares nothing with the
/// app and has to initialise Firebase itself. Never throws: without Firebase
/// the alert still goes out, unreported.
Future<void> startBackgroundCrashReporting() async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
    await _install(LocalCrashlytics(FirebaseCrashlytics.instance));
  } on Object {
    return;
  }
}

/// The keys that do not change while the app runs.
Map<String, Object> get fixedCrashKeys => {
  'flavor': appFlavor ?? 'none',
  'app_version': '${appBuildName ?? ''}+${appBuildNumber ?? ''}',
};

Future<void> _install(CrashlyticsDatasource crash) async {
  CrashHooks.install(crash);
  BirdyLogger.use(
    kDebugMode ? const [ConsoleSink()] : [CrashlyticsSink(crash)],
  );
  await crash.setKeys(fixedCrashKeys);
}
