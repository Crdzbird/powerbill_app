import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:local_crashlytics/src/crashlytics_datasource.dart';

/// Catches what nothing else caught, and reports it as a crash.
abstract final class CrashHooks {
  /// Sends framework errors and uncaught asynchronous errors to [crash].
  ///
  /// The framework's own handler still runs first, so a debug console keeps
  /// printing what it always printed.
  static void install(CrashlyticsDatasource crash) {
    final framework = FlutterError.onError;
    FlutterError.onError = (details) {
      framework?.call(details);
      unawaited(crash.recordFlutterError(details, fatal: true));
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      unawaited(crash.recordError(error, stack, fatal: true));
      return true;
    };
  }
}
