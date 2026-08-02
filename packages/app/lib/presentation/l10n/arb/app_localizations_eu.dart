// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Basque (`eu`).
class AppLocalizationsEu extends AppLocalizations {
  AppLocalizationsEu([String locale = 'eu']) : super(locale);

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'yyyy/MM/d',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String dayWithTime(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'H:mm:ss',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String costWithTax(String cost, String currency) {
    return '$cost $currency (BEZa barne)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (BEZa gabe)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return '$fromString(e)tik $toString(e)ra';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Ezarpenak';

  @override
  String get openSourceLicenses => 'Kode irekiko lizentziak';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Eskubide guztiak erreserbatuta.';

  @override
  String get detailBrief =>
      'PowerBill energia-kontsumoa kudeatzeko eta aztertzeko tresna boteretsua da. Zure energia-kontsumo patroiei buruzko informazio zehatza eskaintzen du, zure energia-kontsumoari buruzko erabaki informatuak hartzen lagunduz.';

  @override
  String get language => 'Hizkuntza';

  @override
  String get ukrainian => 'Ukrainiera';

  @override
  String get polish => 'Poloniera';

  @override
  String get unitedKingdom => 'Erresuma Batua';

  @override
  String get valencian => 'Valentziako';

  @override
  String get catalan => 'Katalana';

  @override
  String get asturian => 'Asturiera';

  @override
  String get basque => 'Euskara';

  @override
  String get galician => 'Galiziera';

  @override
  String get usa => 'AEB';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'Espainia';

  @override
  String get germany => 'Alemania';

  @override
  String get france => 'Frantzia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Errusia';

  @override
  String get japan => 'Japonia';

  @override
  String get china => 'Txina';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'Mexiko';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Txile';

  @override
  String get colombia => 'Kolonbia';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Ekuador';

  @override
  String get bolivia => 'Bolivia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panama';

  @override
  String get nicaragua => 'Nikaragua';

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
  String get dominicanRepublic => 'Dom. Errep.';

  @override
  String get puertoRico => 'P. Riko';

  @override
  String get haiti => 'Haiti';

  @override
  String get jamaica => 'Jamaika';

  @override
  String get bahamas => 'Bahamak';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. eta Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suedia';

  @override
  String get norway => 'Norvegia';

  @override
  String get denmark => 'Danimarka';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islandia';

  @override
  String get turkey => 'Turkia';

  @override
  String get belgium => 'Belgika';

  @override
  String get switzerland => 'Suitza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Kanada';

  @override
  String get thailand => 'Thailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Hego Korea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Herbehereak';

  @override
  String get changeLanguage => 'Aldatu hizkuntza';

  @override
  String get selectLanguage => 'Hautatu hizkuntza';

  @override
  String get theme => 'Gaia';

  @override
  String get changeTheme => 'Aldatu gaia';

  @override
  String get selectTheme => 'Hautatu gaia';

  @override
  String get font => 'Letra-tipoa';

  @override
  String get changeFont => 'Aldatu letra-tipoa';

  @override
  String get selectFont => 'Hautatu letra-tipoa';

  @override
  String get colorBlindness => 'Daltonismo modua';

  @override
  String get selectColorBlindness => 'Hautatu daltonismo modua';

  @override
  String get changeColorBlindness => 'Aldatu daltonismo modua';

  @override
  String get color => 'Kolorea';

  @override
  String get changeColor => 'Aldatu kolorea';

  @override
  String get selectColor => 'Hautatu kolorea';

  @override
  String get none => 'Bat ere ez';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Akromatopsia';

  @override
  String get achromatomaly => 'Akromatopsia partziala';

  @override
  String get tritanomaly => 'Tritanomalia';

  @override
  String get deuteranomaly => 'Deuteranomalia';

  @override
  String get protanomaly => 'Protanomalia';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polarra';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Jakinarazpen dinamikoak';

  @override
  String get descriptionDynamicNotification =>
      'Aktibatu jakinarazpen dinamikoak denbora errealean kostua noiz den altuagoa/baxuagoa jakiteko. Egon informatuta eta hartu erabaki adimentsuagoak zure energia erabilerari buruz.';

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
  String get peakTime => 'Ordu gailurra';

  @override
  String get detailPeakTime => 'Kostua batez besteko kostua baino altuagoa da.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Datuen bilketa';

  @override
  String get accept => 'Onartu';

  @override
  String get decline => 'Ukatu';

  @override
  String get update => 'Eguneratu';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Energia kontsumoaren iragarpena';

  @override
  String get chronologicalPrice => 'Prezio kronologikoa';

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
  String get light => 'Argia';

  @override
  String get dark => 'Iluna';

  @override
  String get system => 'Sistema';
}

/// The translations for Basque, as used in Spain (`eu_ES`).
class AppLocalizationsEuEs extends AppLocalizationsEu {
  AppLocalizationsEuEs() : super('eu_ES');

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'yyyy/MM/d',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String dayWithTime(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'H:mm:ss',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String costWithTax(String cost, String currency) {
    return '$cost $currency (BEZa barne)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (BEZa gabe)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return '$fromString(e)tik $toString(e)ra';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Ezarpenak';

  @override
  String get openSourceLicenses => 'Kode irekiko lizentziak';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Eskubide guztiak erreserbatuta.';

  @override
  String get detailBrief =>
      'PowerBill energia-kontsumoa kudeatzeko eta aztertzeko tresna boteretsua da. Zure energia-kontsumo patroiei buruzko informazio zehatza eskaintzen du, zure energia-kontsumoari buruzko erabaki informatuak hartzen lagunduz.';

  @override
  String get language => 'Hizkuntza';

  @override
  String get ukrainian => 'Ukrainiera';

  @override
  String get polish => 'Poloniera';

  @override
  String get unitedKingdom => 'Erresuma Batua';

  @override
  String get valencian => 'Valentziako';

  @override
  String get catalan => 'Katalana';

  @override
  String get asturian => 'Asturiera';

  @override
  String get basque => 'Euskara';

  @override
  String get galician => 'Galiziera';

  @override
  String get usa => 'AEB';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'Espainia';

  @override
  String get germany => 'Alemania';

  @override
  String get france => 'Frantzia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Errusia';

  @override
  String get japan => 'Japonia';

  @override
  String get china => 'Txina';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'Mexiko';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Txile';

  @override
  String get colombia => 'Kolonbia';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Ekuador';

  @override
  String get bolivia => 'Bolivia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panama';

  @override
  String get nicaragua => 'Nikaragua';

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
  String get dominicanRepublic => 'Dom. Errep.';

  @override
  String get puertoRico => 'P. Riko';

  @override
  String get haiti => 'Haiti';

  @override
  String get jamaica => 'Jamaika';

  @override
  String get bahamas => 'Bahamak';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. eta Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suedia';

  @override
  String get norway => 'Norvegia';

  @override
  String get denmark => 'Danimarka';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islandia';

  @override
  String get turkey => 'Turkia';

  @override
  String get belgium => 'Belgika';

  @override
  String get switzerland => 'Suitza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Kanada';

  @override
  String get thailand => 'Thailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Hego Korea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Herbehereak';

  @override
  String get changeLanguage => 'Aldatu hizkuntza';

  @override
  String get selectLanguage => 'Hautatu hizkuntza';

  @override
  String get theme => 'Gaia';

  @override
  String get changeTheme => 'Aldatu gaia';

  @override
  String get selectTheme => 'Hautatu gaia';

  @override
  String get font => 'Letra-tipoa';

  @override
  String get changeFont => 'Aldatu letra-tipoa';

  @override
  String get selectFont => 'Hautatu letra-tipoa';

  @override
  String get colorBlindness => 'Daltonismo modua';

  @override
  String get selectColorBlindness => 'Hautatu daltonismo modua';

  @override
  String get changeColorBlindness => 'Aldatu daltonismo modua';

  @override
  String get color => 'Kolorea';

  @override
  String get changeColor => 'Aldatu kolorea';

  @override
  String get selectColor => 'Hautatu kolorea';

  @override
  String get none => 'Bat ere ez';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Akromatopsia';

  @override
  String get achromatomaly => 'Akromatopsia partziala';

  @override
  String get tritanomaly => 'Tritanomalia';

  @override
  String get deuteranomaly => 'Deuteranomalia';

  @override
  String get protanomaly => 'Protanomalia';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polarra';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Jakinarazpen dinamikoak';

  @override
  String get descriptionDynamicNotification =>
      'Aktibatu jakinarazpen dinamikoak denbora errealean kostua noiz den altuagoa/baxuagoa jakiteko. Egon informatuta eta hartu erabaki adimentsuagoak zure energia erabilerari buruz.';

  @override
  String get peakTime => 'Ordu gailurra';

  @override
  String get detailPeakTime => 'Kostua batez besteko kostua baino altuagoa da.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Datuen bilketa';

  @override
  String get accept => 'Onartu';

  @override
  String get decline => 'Ukatu';

  @override
  String get update => 'Eguneratu';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Energia kontsumoaren iragarpena';

  @override
  String get chronologicalPrice => 'Prezio kronologikoa';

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
  String get light => 'Argia';

  @override
  String get dark => 'Iluna';

  @override
  String get system => 'Sistema';
}
