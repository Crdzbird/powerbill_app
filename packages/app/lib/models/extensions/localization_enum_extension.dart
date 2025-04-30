import 'package:flutter/material.dart';
import 'package:local_language/local_language.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';

extension LocalizationEnumExtension on LocalizationEnum {
  String toIntl(BuildContext context) => switch (this) {
    LocalizationEnum.usa => context.l10n.usa,
    LocalizationEnum.italy => context.l10n.italy,
    LocalizationEnum.france => context.l10n.france,
    LocalizationEnum.germany => context.l10n.germany,
    LocalizationEnum.spain => context.l10n.spain,
    LocalizationEnum.chile => context.l10n.portugal,
    LocalizationEnum.brazil => context.l10n.brazil,
    LocalizationEnum.japan => context.l10n.japan,
    LocalizationEnum.australia => context.l10n.korea,
    LocalizationEnum.china => context.l10n.china,
    LocalizationEnum.india => context.l10n.india,
    LocalizationEnum.russia => context.l10n.russia,
    LocalizationEnum.turkey => context.l10n.turkey,
    LocalizationEnum.argentina => context.l10n.argentina,
    LocalizationEnum.mexico => context.l10n.mexico,
    LocalizationEnum.netherlands => context.l10n.netherlands,
    LocalizationEnum.poland => context.l10n.poland,
    LocalizationEnum.canada => context.l10n.canada,
    LocalizationEnum.nicaragua => context.l10n.nicaragua,
    LocalizationEnum.honduras => context.l10n.honduras,
    LocalizationEnum.guatemala => context.l10n.guatemala,
    LocalizationEnum.elSalvador => context.l10n.elSalvador,
    LocalizationEnum.costaRica => context.l10n.costaRica,
    LocalizationEnum.colombia => context.l10n.colombia,
    LocalizationEnum.peru => context.l10n.peru,
    LocalizationEnum.panama => context.l10n.panama,
    LocalizationEnum.ecuador => context.l10n.ecuador,
    LocalizationEnum.uruguay => context.l10n.uruguay,
    LocalizationEnum.paraguay => context.l10n.paraguay,
    LocalizationEnum.bolivia => context.l10n.bolivia,
    LocalizationEnum.venezuela => context.l10n.venezuela,
    LocalizationEnum.dominicanRepublic => context.l10n.dominicanRepublic,
    LocalizationEnum.puertoRico => context.l10n.puertoRico,
    LocalizationEnum.sweden => context.l10n.sweden,
    LocalizationEnum.denmark => context.l10n.denmark,
    LocalizationEnum.norway => context.l10n.norway,
    LocalizationEnum.thailand => context.l10n.thailand,
    LocalizationEnum.vietnam => context.l10n.vietnam,
    LocalizationEnum.southKorea => context.l10n.southKorea,
    LocalizationEnum.taiwan => context.l10n.taiwan,
    LocalizationEnum.indonesia => context.l10n.indonesia,
  };

  (String flag, String locale) flagWithIntl(BuildContext context) => (
    locale.$2,
    toIntl(context),
  );
}
