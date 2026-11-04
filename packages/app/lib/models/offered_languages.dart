import 'dart:ui';

import 'package:app/models/extensions/locale_extension.dart';
import 'package:local_language/local_language.dart';

/// The languages the language sheet offers: the ones the device asks for
/// first, best first, then every other language in [shipped].
///
/// A device locale finds its shipped translation by language and region, and
/// by language alone when it has no region or one the app does not ship, so
/// `en`, `en_US` and `en_GB` each land on an English translation. A device
/// language the app is not translated into is skipped rather than shown as a
/// row that would fall back to English.
///
/// Only the regional entries of [shipped] are offered, since those are what
/// a [LocalizationEnum] names. Each language appears once.
List<LocalizationEnum> offeredLanguages({
  required List<Locale> device,
  required List<Locale> shipped,
}) {
  final regional = shipped.where((l) => l.countryCode != null).toList();
  Locale? translationFor(Locale wanted) {
    final same = regional.where((l) => l.languageCode == wanted.languageCode);
    final exact = same.where((l) => l.countryCode == wanted.countryCode);
    return exact.firstOrNull ?? same.firstOrNull;
  }

  return [
    ...device.map(translationFor).nonNulls,
    ...regional,
  ].map((l) => l.toLocaleEnum).toSet().toList();
}
