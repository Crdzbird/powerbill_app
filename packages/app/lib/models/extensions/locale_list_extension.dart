import 'dart:ui';

import 'package:local_language/local_language.dart';

extension LocaleListExtension on List<Locale> {
  List<LocalizationEnum> get toLocaleEnumList =>
      where(
            (locale) =>
                locale.countryCode != null && locale.languageCode.isNotEmpty,
          )
          .toSet()
          .map(
            (locale) => LocalizationEnum.completeId(
              locale.languageCode +
                  (locale.countryCode != null ? '_${locale.countryCode}' : '') +
                  (locale.scriptCode != null ? '_${locale.scriptCode}' : ''),
            ),
          )
          .toList();
}
