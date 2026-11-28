/// Firebase Crashlytics behind a datasource, and the log sink that feeds it.
library;

export 'package:firebase_crashlytics/firebase_crashlytics.dart'
    show FirebaseCrashlytics;

export 'src/crash_hooks.dart';
export 'src/crashlytics_datasource.dart';
export 'src/crashlytics_sink.dart';
