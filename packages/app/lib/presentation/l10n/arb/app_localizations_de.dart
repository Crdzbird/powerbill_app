// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'dd.MM.yyyy',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String dayWithTime(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'HH:mm:ss',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String costWithTax(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (inkl. MwSt.)';
  }

  @override
  String costWithTaxExempt(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (exkl. MwSt.)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('HH:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('HH:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'von $fromString bis $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Einstellungen';

  @override
  String get openSourceLicenses => 'Open-Source-Lizenzen';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Alle Rechte vorbehalten.';

  @override
  String get detailBrief =>
      'PowerBill ist ein leistungsstarkes Tool zur Verwaltung und Analyse Ihres Energieverbrauchs. Es bietet detaillierte Einblicke in Ihre Energieverbrauchsmuster und hilft Ihnen, fundierte Entscheidungen über Ihren Energieverbrauch zu treffen.';

  @override
  String get language => 'Sprache';

  @override
  String get ukrainian => 'Ukrainisch';

  @override
  String get polish => 'Polnisch';

  @override
  String get unitedKingdom => 'Vereinigtes Königreich';

  @override
  String get valencian => 'Valencianisch';

  @override
  String get catalan => 'Katalanisch';

  @override
  String get asturian => 'Asturianisch';

  @override
  String get basque => 'Baskisch';

  @override
  String get galician => 'Galizisch';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italien';

  @override
  String get spain => 'Spanien';

  @override
  String get germany => 'Deutschland';

  @override
  String get france => 'Frankreich';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Russland';

  @override
  String get japan => 'Japan';

  @override
  String get china => 'China';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'Indien';

  @override
  String get brazil => 'Brasilien';

  @override
  String get mexico => 'Mexiko';

  @override
  String get argentina => 'Argentinien';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Kolumbien';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Ecuador';

  @override
  String get bolivia => 'Bolivien';

  @override
  String get paraguay => 'Paraguay';

  @override
  String get uruguay => 'Uruguay';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panama';

  @override
  String get nicaragua => 'Nicaragua';

  @override
  String get honduras => 'Honduras';

  @override
  String get elSalvador => 'El Salvador';

  @override
  String get guatemala => 'Guatemala';

  @override
  String get belize => 'Belize';

  @override
  String get cuba => 'Kuba';

  @override
  String get dominicanRepublic => 'Dom. Rep.';

  @override
  String get puertoRico => 'Puerto Rico';

  @override
  String get haiti => 'Haiti';

  @override
  String get jamaica => 'Jamaika';

  @override
  String get bahamas => 'Bahamas';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr & Tob';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Schweden';

  @override
  String get norway => 'Norwegen';

  @override
  String get denmark => 'Dänemark';

  @override
  String get finland => 'Finnland';

  @override
  String get iceland => 'Island';

  @override
  String get turkey => 'Türkei';

  @override
  String get belgium => 'Belgien';

  @override
  String get switzerland => 'Schweiz';

  @override
  String get poland => 'Polen';

  @override
  String get canada => 'Kanada';

  @override
  String get thailand => 'Thailand';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Südkorea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesien';

  @override
  String get netherlands => 'Niederlande';

  @override
  String get changeLanguage => 'Sprache ändern';

  @override
  String get selectLanguage => 'Sprache auswählen';

  @override
  String get theme => 'Theme';

  @override
  String get changeTheme => 'Theme ändern';

  @override
  String get selectTheme => 'Theme auswählen';

  @override
  String get font => 'Schriftart';

  @override
  String get changeFont => 'Schriftart ändern';

  @override
  String get selectFont => 'Schriftart auswählen';

  @override
  String get colorBlindness => 'Farbenblindheitsmodus';

  @override
  String get selectColorBlindness => 'Farbenblindheitsmodus auswählen';

  @override
  String get changeColorBlindness => 'Farbenblindheitsmodus ändern';

  @override
  String get color => 'Farbe';

  @override
  String get changeColor => 'Farbe ändern';

  @override
  String get selectColor => 'Farbe auswählen';

  @override
  String get none => 'Keine';

  @override
  String get protanopia => 'Protanopie';

  @override
  String get deuteranopia => 'Deuteranopie';

  @override
  String get tritanopia => 'Tritanopie';

  @override
  String get achromatopsia => 'Achromatopsie';

  @override
  String get achromatomaly => 'Achromatomalie';

  @override
  String get tritanomaly => 'Tritanomalie';

  @override
  String get deuteranomaly => 'Deuteranomalie';

  @override
  String get protanomaly => 'Protanomalie';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Dynamische Benachrichtigungen';

  @override
  String get descriptionDynamicNotification =>
      'Aktivieren Sie dynamische Benachrichtigungen, um Echtzeit-Updates darüber zu erhalten, wann die Kosten höher/niedriger sind. Bleiben Sie informiert und treffen Sie klügere Entscheidungen bezüglich Ihres Energieverbrauchs.';

  @override
  String get peakTime => 'Spitzenzeit';

  @override
  String get detailPeakTime =>
      'Die Kosten sind höher als die durchschnittlichen Kosten.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Datenerfassung';

  @override
  String get accept => 'Akzeptieren';

  @override
  String get decline => 'Ablehnen';

  @override
  String get update => 'Aktualisieren';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Energieverbrauchsprognose';

  @override
  String get chronologicalPrice => 'Chronologischer Preis';

  @override
  String cost(double cost) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.currency(
      locale: localeName,
      decimalDigits: 2,
      name: 'EUR',
      symbol: '€',
      customPattern: '¤#0.00',
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString';
  }

  @override
  String get light => 'Hell';

  @override
  String get dark => 'Dunkel';

  @override
  String get system => 'System';
}

/// The translations for German, as used in Germany (`de_DE`).
class AppLocalizationsDeDe extends AppLocalizationsDe {
  AppLocalizationsDeDe() : super('de_DE');

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'dd.MM.yyyy',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String dayWithTime(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'HH:mm:ss',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String costWithTax(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (inkl. MwSt.)';
  }

  @override
  String costWithTaxExempt(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (exkl. MwSt.)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('HH:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('HH:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'von $fromString bis $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Einstellungen';

  @override
  String get openSourceLicenses => 'Open-Source-Lizenzen';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Alle Rechte vorbehalten.';

  @override
  String get detailBrief =>
      'PowerBill ist ein leistungsstarkes Tool zur Verwaltung und Analyse Ihres Energieverbrauchs. Es bietet detaillierte Einblicke in Ihre Energieverbrauchsmuster und hilft Ihnen, fundierte Entscheidungen über Ihren Energieverbrauch zu treffen.';

  @override
  String get language => 'Sprache';

  @override
  String get ukrainian => 'Ukrainisch';

  @override
  String get polish => 'Polnisch';

  @override
  String get unitedKingdom => 'Vereinigtes Königreich';

  @override
  String get valencian => 'Valencianisch';

  @override
  String get catalan => 'Katalanisch';

  @override
  String get asturian => 'Asturianisch';

  @override
  String get basque => 'Baskisch';

  @override
  String get galician => 'Galizisch';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italien';

  @override
  String get spain => 'Spanien';

  @override
  String get germany => 'Deutschland';

  @override
  String get france => 'Frankreich';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Russland';

  @override
  String get japan => 'Japan';

  @override
  String get china => 'China';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'Indien';

  @override
  String get brazil => 'Brasilien';

  @override
  String get mexico => 'Mexiko';

  @override
  String get argentina => 'Argentinien';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Kolumbien';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Ecuador';

  @override
  String get bolivia => 'Bolivien';

  @override
  String get paraguay => 'Paraguay';

  @override
  String get uruguay => 'Uruguay';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panama';

  @override
  String get nicaragua => 'Nicaragua';

  @override
  String get honduras => 'Honduras';

  @override
  String get elSalvador => 'El Salvador';

  @override
  String get guatemala => 'Guatemala';

  @override
  String get belize => 'Belize';

  @override
  String get cuba => 'Kuba';

  @override
  String get dominicanRepublic => 'Dom. Rep.';

  @override
  String get puertoRico => 'Puerto Rico';

  @override
  String get haiti => 'Haiti';

  @override
  String get jamaica => 'Jamaika';

  @override
  String get bahamas => 'Bahamas';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr & Tob';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Schweden';

  @override
  String get norway => 'Norwegen';

  @override
  String get denmark => 'Dänemark';

  @override
  String get finland => 'Finnland';

  @override
  String get iceland => 'Island';

  @override
  String get turkey => 'Türkei';

  @override
  String get belgium => 'Belgien';

  @override
  String get switzerland => 'Schweiz';

  @override
  String get poland => 'Polen';

  @override
  String get canada => 'Kanada';

  @override
  String get thailand => 'Thailand';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Südkorea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesien';

  @override
  String get netherlands => 'Niederlande';

  @override
  String get changeLanguage => 'Sprache ändern';

  @override
  String get selectLanguage => 'Sprache auswählen';

  @override
  String get theme => 'Theme';

  @override
  String get changeTheme => 'Theme ändern';

  @override
  String get selectTheme => 'Theme auswählen';

  @override
  String get font => 'Schriftart';

  @override
  String get changeFont => 'Schriftart ändern';

  @override
  String get selectFont => 'Schriftart auswählen';

  @override
  String get colorBlindness => 'Farbenblindheitsmodus';

  @override
  String get selectColorBlindness => 'Farbenblindheitsmodus auswählen';

  @override
  String get changeColorBlindness => 'Farbenblindheitsmodus ändern';

  @override
  String get color => 'Farbe';

  @override
  String get changeColor => 'Farbe ändern';

  @override
  String get selectColor => 'Farbe auswählen';

  @override
  String get none => 'Keine';

  @override
  String get protanopia => 'Protanopie';

  @override
  String get deuteranopia => 'Deuteranopie';

  @override
  String get tritanopia => 'Tritanopie';

  @override
  String get achromatopsia => 'Achromatopsie';

  @override
  String get achromatomaly => 'Achromatomalie';

  @override
  String get tritanomaly => 'Tritanomalie';

  @override
  String get deuteranomaly => 'Deuteranomalie';

  @override
  String get protanomaly => 'Protanomalie';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Dynamische Benachrichtigungen';

  @override
  String get descriptionDynamicNotification =>
      'Aktivieren Sie dynamische Benachrichtigungen, um Echtzeit-Updates darüber zu erhalten, wann die Kosten höher/niedriger sind. Bleiben Sie informiert und treffen Sie klügere Entscheidungen bezüglich Ihres Energieverbrauchs.';

  @override
  String get peakTime => 'Spitzenzeit';

  @override
  String get detailPeakTime =>
      'Die Kosten sind höher als die durchschnittlichen Kosten.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Datenerfassung';

  @override
  String get accept => 'Akzeptieren';

  @override
  String get decline => 'Ablehnen';

  @override
  String get update => 'Aktualisieren';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Energieverbrauchsprognose';

  @override
  String get chronologicalPrice => 'Chronologischer Preis';

  @override
  String cost(double cost) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.currency(
      locale: localeName,
      decimalDigits: 2,
      name: 'EUR',
      symbol: '€',
      customPattern: '¤#0.00',
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString';
  }

  @override
  String get light => 'Hell';

  @override
  String get dark => 'Dunkel';

  @override
  String get system => 'System';
}
