import 'package:extensive_extensions/extensive_extensions.dart';

enum LocalizationEnum {
  usa(('en_EN', '🇺🇸')),
  italy(('it_IT', '🇮🇹')),
  brazil(('pt_BR', '🇧🇷')),
  portugal(('pt_PT', '🇵🇹')),
  spain(('es_ES', '🇪🇸')),
  france(('fr_FR', '🇫🇷')),
  germany(('de_DE', '🇩🇪')),
  japan(('ja_JP', '🇯🇵')),
  china(('zh_CN', '🇨🇳')),
  russia(('ru_RU', '🇷🇺')),
  india(('hi_IN', '🇮🇳')),
  indonesia(('id_ID', '🇮🇩')),
  turkey(('tr_TR', '🇹🇷')),
  mexico(('es_MX', '🇲🇽')),
  netherlands(('nl_NL', '🇳🇱')),
  poland(('pl_PL', '🇵🇱')),
  argentina(('es_AR', '🇦🇷')),
  canada(('en_CA', '🇨🇦')),
  australia(('en_AU', '🇦🇺')),
  southKorea(('ko_KR', '🇰🇷')),
  taiwan(('zh_TW', '🇹🇼')),
  thailand(('th_TH', '🇹🇭')),
  vietnam(('vi_VN', '🇻🇳')),
  sweden(('sv_SE', '🇸🇪')),
  denmark(('da_DK', '🇩🇰')),
  norway(('nb_NO', '🇳🇴')),
  nicaragua(('es_NI', '🇳🇮')),
  honduras(('es_HN', '🇭🇳')),
  guatemala(('es_GT', '🇬🇹')),
  elSalvador(('es_SV', '🇸🇻')),
  costaRica(('es_CR', '🇨🇷')),
  colombia(('es_CO', '🇨🇴')),
  chile(('es_CL', '🇨🇱')),
  peru(('es_PE', '🇵🇪')),
  panama(('es_PA', '🇵🇦')),
  ecuador(('es_EC', '🇪🇨')),
  uruguay(('es_UY', '🇺🇾')),
  paraguay(('es_PY', '🇵🇾')),
  bolivia(('es_BO', '🇧🇴')),
  venezuela(('es_VE', '🇻🇪')),
  dominicanRepublic(('es_DO', '🇩🇴')),
  puertoRico(('es_PR', '🇵🇷')),
  catalan(('ca_ES', '🇪🇸')),
  basque(('eu_ES', '🇪🇸')),
  galician(('gl_ES', '🇪🇸')),
  asturian(('ast_ES', '🇪🇸')),
  valencian(('ca_ES_valencia', '🇪🇸')),
  unitedKingdom(('en_GB', '🇬🇧')),
  polish(('pl_PL', '🇵🇱')),
  ukrainian(('uk_UA', '🇺🇦')),
  romania(('ro_RO', '🇷🇴')),
  saudiArabia(('ar_SA', '🇸🇦'));

  const LocalizationEnum(this.locale);

  factory LocalizationEnum.completeId(String id) {
    if (id.isUpperCaseOrNumeric) {
      return LocalizationEnum.filterAfterUnderscore(id);
    }
    final locale = LocalizationEnum.values.firstWhere(
      (element) => element.locale.$1 == id,
      orElse: () => LocalizationEnum.usa,
    );
    return locale;
  }

  factory LocalizationEnum.fromId(String id) {
    final locale = LocalizationEnum.values.firstWhere(
      (element) => element.locale.$1 == id,
      orElse: () => LocalizationEnum.usa,
    );
    return locale;
  }

  factory LocalizationEnum.filterAfterUnderscore(String id) {
    final locale = LocalizationEnum.values.firstWhere(
      (element) => element.locale.$1.split('_').last == id,
      orElse: () => LocalizationEnum.usa,
    );
    return locale;
  }

  factory LocalizationEnum.filterBeforeUnderscore(String id) {
    final locale = LocalizationEnum.values.firstWhere(
      (element) => element.locale.$1.split('_').first == id,
      orElse: () => LocalizationEnum.usa,
    );
    return locale;
  }

  final (String id, String emojiFlag) locale;
}
