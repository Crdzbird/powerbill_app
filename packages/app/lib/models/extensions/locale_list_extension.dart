import 'dart:ui';

import 'package:local_language/local_language.dart';

extension LocaleListExtension on List<Locale> {
  List<LocalizationEnum> get toLocaleEnumList =>
      where((locale) => locale.countryCode != null)
          .map(
            (locale) => LocalizationEnum.completeId(
              locale.countryCode ?? locale.languageCode,
            ),
          )
          .toList();
}
