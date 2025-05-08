import 'dart:ui';

import 'package:local_language/local_language.dart';
import 'package:power_bill/models/extensions/locale_extension.dart';

extension LocaleListExtension on List<Locale> {
  List<LocalizationEnum> get toLocaleEnumList =>
      where(
        (locale) =>
            locale.countryCode != null && locale.languageCode.isNotEmpty,
      ).toSet().map((locale) => locale.toLocaleEnum).toList();
}
