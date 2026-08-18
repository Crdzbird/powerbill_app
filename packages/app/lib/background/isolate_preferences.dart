import 'dart:ui';

import 'package:app/models/price_series.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Reading what the app stored, from an isolate that shares nothing with it.
///
/// The widget refresh runs in a background isolate spawned by WorkManager: no
/// database handle, no providers, no widget tree, and no preferences object
/// either. Everything it needs is opened here and answered defensively, since
/// a worker that throws is retried by WorkManager and a crash loop woken by an
/// alarm is a battery complaint.
abstract final class IsolatePreferences {
  /// A handle on the same store the app writes to, or null.
  static Future<PreferencesDataSource?> open() async {
    try {
      return Preferences(
        await SharedPreferencesWithCache.create(
          cacheOptions: const SharedPreferencesWithCacheOptions(),
        ),
        SharedPreferencesAsync(),
      );
    } on Object {
      return null;
    }
  }

  /// The series the user picked, or the server's default.
  ///
  /// The widget shows the same prices the app does. Without this a household
  /// in Ceuta would read one price in the app and another on the home screen,
  /// with nothing on either to say which was theirs.
  static Future<SourceSelection> series() async {
    final preferences = await open();
    return preferences == null
        ? const ServerDefaultSource()
        : StoredSourceSelection(preferences);
  }

  /// The language the user picked, or the platform's.
  static Future<String> language() async {
    String? stored;
    try {
      final preferences = Preferences(
        await SharedPreferencesWithCache.create(
          cacheOptions: const SharedPreferencesWithCacheOptions(),
        ),
        SharedPreferencesAsync(),
      );
      stored = preferences.read<String>(PreferencesEnum.language.cachedName);
    } on Object {
      stored = null;
    }

    return (stored != null && stored.isNotEmpty)
        ? stored
        : PlatformDispatcher.instance.locale.languageCode;
  }
}
