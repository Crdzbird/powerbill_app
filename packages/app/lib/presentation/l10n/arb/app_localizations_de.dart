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
  String costWithTax(String cost, String currency) {
    return '$cost $currency (inkl. MwSt.)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (exkl. MwSt.)';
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
  String get lowestFareNotification => 'Cheapest hour';

  @override
  String get descriptionLowestFareNotification =>
      'Get notified when the cheapest hour of the day begins, so you can run the washing machine, the dishwasher or the car charger while power costs least.';

  @override
  String get aboveAvgNotification => 'Above average price';

  @override
  String get descriptionAboveAvgNotification =>
      'Get notified when the price rises above today\'s average, so you can put off anything that can wait.';

  @override
  String get notificationsUnavailable =>
      'Notification settings could not be reached. They will be retried the next time you open this screen.';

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
  String get history => 'History';

  @override
  String get historySubtitle =>
      'Browse past days. Tap one to see the full breakdown.';

  @override
  String get monthAverage => 'Month average';

  @override
  String get cheapestDay => 'Cheapest day';

  @override
  String get dearestDay => 'Priciest day';

  @override
  String get noHistoryForMonth => 'No prices published for this month.';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get todayBadge => 'Today';

  @override
  String get cheaperLegend => 'Cheaper';

  @override
  String get dearerLegend => 'Pricier';

  @override
  String get bestHours => 'Best hours';

  @override
  String get bestHoursSubtitle => 'The cheapest time to run it';

  @override
  String get compareSources => 'Compare';

  @override
  String get compareSourcesSubtitle => 'Regulated tariff vs wholesale market';

  @override
  String get washingMachine => 'Washing machine';

  @override
  String get dishwasher => 'Dishwasher';

  @override
  String get tumbleDryer => 'Tumble dryer';

  @override
  String get waterHeater => 'Water heater';

  @override
  String get electricCar => 'Electric car';

  @override
  String recommendedSlot(String start) {
    return 'Start at $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start to $end';
  }

  @override
  String durationHours(String hours) {
    return '${hours}h';
  }

  @override
  String estimatedCost(String cost) {
    return 'About $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimate, assuming about $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Saves about $amount EUR against the priciest slot';
  }

  @override
  String get otherGoodSlots => 'Other good times';

  @override
  String get tomorrowBadge => 'Tomorrow';

  @override
  String get paidToUse => 'Price goes negative in this window';

  @override
  String get noWindowAvailable =>
      'Not enough published hours left today for this one. Try a shorter load, or check back once tomorrow’s prices arrive.';

  @override
  String get noPricesYet => 'No prices cached yet. Reconnect and refresh.';

  @override
  String get averagePriceLabel => 'Average';

  @override
  String get cheapestLabel => 'Cheapest';

  @override
  String get dearestLabel => 'Priciest';

  @override
  String intervalsPublished(int count) {
    return '$count intervals';
  }

  @override
  String get regulatedTariff => 'Regulated';

  @override
  String get wholesaleMarket => 'Wholesale';

  @override
  String get defaultSourceBadge => 'Default';

  @override
  String get noDataPublished => 'Nothing published for this day';

  @override
  String get compareExplainer =>
      'The regulated tariff (PVPC) is what most homes pay. The wholesale market is what generators are paid — it moves further, and can go below zero when solar output is high.';

  @override
  String get retry => 'Retry';

  @override
  String get badRequest => 'That request was not valid.';

  @override
  String get somethingWentWrong => 'Could not reach the price service.';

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
  String costWithTax(String cost, String currency) {
    return '$cost $currency (inkl. MwSt.)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (exkl. MwSt.)';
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
