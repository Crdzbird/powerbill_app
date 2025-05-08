import 'dart:ui';

import 'package:local_language/local_language.dart';

extension LocaleExtension on Locale {
  LocalizationEnum get toLocaleEnum => LocalizationEnum.completeId(
    languageCode +
        (countryCode != null ? '_$countryCode' : '') +
        (scriptCode != null ? '_$scriptCode' : ''),
  );
  String get toLanguageTag =>
      languageCode +
      (countryCode != null ? '_$countryCode' : '') +
      (scriptCode != null ? '_$scriptCode' : '');
}
