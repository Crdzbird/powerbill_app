import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

part 'local_crashlytics.dart';
part 'memory_crashlytics.dart';
part 'reported_error.dart';

/// What the app sends to a crash reporter.
///
/// Nothing here identifies a person: there is no user id, only the custom
/// keys the app chooses, such as its version and language.
sealed class CrashlyticsDatasource {
  const CrashlyticsDatasource();

  /// Turns collection on when [allowed], and off otherwise. A debug build
  /// never collects, whatever it is told.
  Future<void> setCollection({required bool allowed});

  /// Adds [message] to the breadcrumbs sent with the next report.
  Future<void> log(String message);

  /// Reports [error], thrown at [stack], as a crash when [fatal].
  Future<void> recordError(
    Object error,
    StackTrace? stack, {
    bool fatal = false,
    String? reason,
  });

  /// Reports an error the Flutter framework caught, as a crash when [fatal].
  Future<void> recordFlutterError(
    FlutterErrorDetails details, {
    bool fatal = false,
  });

  /// Attaches each of [keys] to every report from now on.
  Future<void> setKeys(Map<String, Object> keys);
}
