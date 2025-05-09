import 'dart:ui';

import 'package:local_language/local_language.dart';

Locale localeResolution(
  List<Locale>? locales,
  Iterable<Locale> supportedLocales,
) => (locales ?? []).firstWhere(
  (locale) => supportedLocales.any(
    (supported) => supported.languageCode == locale.languageCode,
  ),
  orElse: () => Locale(LocalizationEnum.spain.locale.$1),
);
