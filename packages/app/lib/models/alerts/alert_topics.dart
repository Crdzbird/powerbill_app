import 'package:app/models/alerts/alert_kind.dart';

/// How a broadcast alert is addressed: `alerts.<kind>.<series>.<lang>`.
///
/// One topic per enabled broadcast kind, for the series this household is on
/// and the language the app is shown in, so the server can write each message
/// once per language and still send it only to the people who asked.
abstract final class AlertTopics {
  /// The languages the server writes alerts in, which are the app's own.
  static const Set<String> languages = {
    'ar',
    'ca',
    'de',
    'en',
    'es',
    'eu',
    'fr',
    'gl',
    'it',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sv',
    'uk',
    'zh',
  };

  /// The language used when the app's is not one of [languages], which is
  /// also the one the app itself falls back to.
  static const String fallbackLanguage = 'es';

  /// The topic language for a locale tag such as `ca-ES-valencia` or `en_GB`.
  static String languageOf(String tag) {
    final code = tag.split(RegExp('[_-]')).first.toLowerCase();
    return languages.contains(code) ? code : fallbackLanguage;
  }

  /// The topic for [kind], on [series], in [language].
  static String name(AlertKind kind, String series, String language) =>
      'alerts.${kind.wire}.$series.${languageOf(language)}';

  /// Every topic this device should be on: one per broadcast kind in
  /// [enabled]. Local kinds are left out, since nothing is sent for them.
  static Set<String> desired({
    required Iterable<AlertKind> enabled,
    required String series,
    required String language,
  }) => {
    for (final kind in enabled)
      if (kind.isBroadcast) name(kind, series, language),
  };
}
