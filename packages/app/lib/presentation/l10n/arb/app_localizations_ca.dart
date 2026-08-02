// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'd/MM/yyyy',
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
    return '$cost $currency (amb IVA)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (sense IVA)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'de $fromString a $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Configuració';

  @override
  String get openSourceLicenses => 'Llicències de codi obert';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Tots els drets reservats.';

  @override
  String get detailBrief =>
      'PowerBill és una eina potent per gestionar i analitzar el consum d\'energia. Proporciona informació detallada sobre els patrons de consum d\'energia, ajudant-te a prendre decisions informades sobre el teu consum energètic.';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraïnès';

  @override
  String get polish => 'Polonès';

  @override
  String get unitedKingdom => 'Regne Unit';

  @override
  String get valencian => 'Valencià';

  @override
  String get catalan => 'Català';

  @override
  String get asturian => 'Asturià';

  @override
  String get basque => 'Basc';

  @override
  String get galician => 'Gallec';

  @override
  String get usa => 'EUA';

  @override
  String get italy => 'Itàlia';

  @override
  String get spain => 'Espanya';

  @override
  String get germany => 'Alemanya';

  @override
  String get france => 'França';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rússia';

  @override
  String get japan => 'Japó';

  @override
  String get china => 'Xina';

  @override
  String get korea => 'Corea';

  @override
  String get india => 'Índia';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'Mèxic';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Xile';

  @override
  String get colombia => 'Colòmbia';

  @override
  String get peru => 'Perú';

  @override
  String get venezuela => 'Veneçuela';

  @override
  String get ecuador => 'Equador';

  @override
  String get bolivia => 'Bolívia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panamà';

  @override
  String get nicaragua => 'Nicaragua';

  @override
  String get honduras => 'Hondures';

  @override
  String get elSalvador => 'El Salvador';

  @override
  String get guatemala => 'Guatemala';

  @override
  String get belize => 'Belize';

  @override
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Rep. Dom.';

  @override
  String get puertoRico => 'P. Rico';

  @override
  String get haiti => 'Haití';

  @override
  String get jamaica => 'Jamaica';

  @override
  String get bahamas => 'Bahames';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. i Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suècia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlàndia';

  @override
  String get iceland => 'Islàndia';

  @override
  String get turkey => 'Turquia';

  @override
  String get belgium => 'Bèlgica';

  @override
  String get switzerland => 'Suïssa';

  @override
  String get poland => 'Polònia';

  @override
  String get canada => 'Canadà';

  @override
  String get thailand => 'Tailàndia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sud';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonèsia';

  @override
  String get netherlands => 'Països Baixos';

  @override
  String get changeLanguage => 'Canviar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Canviar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Canviar font';

  @override
  String get selectFont => 'Seleccionar font';

  @override
  String get colorBlindness => 'Mode daltonisme';

  @override
  String get selectColorBlindness => 'Seleccionar mode daltonisme';

  @override
  String get changeColorBlindness => 'Canviar mode daltonisme';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Canviar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Cap';

  @override
  String get protanopia => 'Protanòpia';

  @override
  String get deuteranopia => 'Deuteranòpia';

  @override
  String get tritanopia => 'Tritanòpia';

  @override
  String get achromatopsia => 'Acromatòpsia';

  @override
  String get achromatomaly => 'Acromatòpsia parcial';

  @override
  String get tritanomaly => 'Tritanomalia';

  @override
  String get deuteranomaly => 'Deuteranomalia';

  @override
  String get protanomaly => 'Protanomalia';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Notificacions dinàmiques';

  @override
  String get descriptionDynamicNotification =>
      'Activa les notificacions dinàmiques per rebre actualitzacions en temps real sobre quan el cost és més alt/baix. Mantén-te informat i pren decisions més intel·ligents sobre el teu consum d\'energia.';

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
  String get peakTime => 'Hora punta';

  @override
  String get detailPeakTime => 'El cost és més alt que el cost mitjà.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recollida de dades';

  @override
  String get accept => 'Acceptar';

  @override
  String get decline => 'Rebutjar';

  @override
  String get update => 'Actualitzar';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Previsió de consum energètic';

  @override
  String get chronologicalPrice => 'Preu cronològic';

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
  String get light => 'Clar';

  @override
  String get dark => 'Fosc';

  @override
  String get system => 'Sistema';
}

/// The translations for Catalan Valencian, as used in Spain (`ca_ES`).
class AppLocalizationsCaEs extends AppLocalizationsCa {
  AppLocalizationsCaEs() : super('ca_ES');

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'd/MM/yyyy',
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
    return '$cost $currency (amb IVA)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (sense IVA)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'de $fromString a $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Configuració';

  @override
  String get openSourceLicenses => 'Llicències de codi obert';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Tots els drets reservats.';

  @override
  String get detailBrief =>
      'PowerBill és una eina potent per gestionar i analitzar el consum d\'energia. Proporciona informació detallada sobre els patrons de consum d\'energia, ajudant-te a prendre decisions informades sobre el teu consum energètic.';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraïnès';

  @override
  String get polish => 'Polonès';

  @override
  String get unitedKingdom => 'Regne Unit';

  @override
  String get valencian => 'Valencià';

  @override
  String get catalan => 'Català';

  @override
  String get asturian => 'Asturià';

  @override
  String get basque => 'Basc';

  @override
  String get galician => 'Gallec';

  @override
  String get usa => 'EUA';

  @override
  String get italy => 'Itàlia';

  @override
  String get spain => 'Espanya';

  @override
  String get germany => 'Alemanya';

  @override
  String get france => 'França';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rússia';

  @override
  String get japan => 'Japó';

  @override
  String get china => 'Xina';

  @override
  String get korea => 'Corea';

  @override
  String get india => 'Índia';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'Mèxic';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Xile';

  @override
  String get colombia => 'Colòmbia';

  @override
  String get peru => 'Perú';

  @override
  String get venezuela => 'Veneçuela';

  @override
  String get ecuador => 'Equador';

  @override
  String get bolivia => 'Bolívia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panamà';

  @override
  String get nicaragua => 'Nicaragua';

  @override
  String get honduras => 'Hondures';

  @override
  String get elSalvador => 'El Salvador';

  @override
  String get guatemala => 'Guatemala';

  @override
  String get belize => 'Belize';

  @override
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Rep. Dom.';

  @override
  String get puertoRico => 'P. Rico';

  @override
  String get haiti => 'Haití';

  @override
  String get jamaica => 'Jamaica';

  @override
  String get bahamas => 'Bahames';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. i Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suècia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlàndia';

  @override
  String get iceland => 'Islàndia';

  @override
  String get turkey => 'Turquia';

  @override
  String get belgium => 'Bèlgica';

  @override
  String get switzerland => 'Suïssa';

  @override
  String get poland => 'Polònia';

  @override
  String get canada => 'Canadà';

  @override
  String get thailand => 'Tailàndia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sud';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonèsia';

  @override
  String get netherlands => 'Països Baixos';

  @override
  String get changeLanguage => 'Canviar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Canviar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Canviar font';

  @override
  String get selectFont => 'Seleccionar font';

  @override
  String get colorBlindness => 'Mode daltonisme';

  @override
  String get selectColorBlindness => 'Seleccionar mode daltonisme';

  @override
  String get changeColorBlindness => 'Canviar mode daltonisme';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Canviar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Cap';

  @override
  String get protanopia => 'Protanòpia';

  @override
  String get deuteranopia => 'Deuteranòpia';

  @override
  String get tritanopia => 'Tritanòpia';

  @override
  String get achromatopsia => 'Acromatòpsia';

  @override
  String get achromatomaly => 'Acromatòpsia parcial';

  @override
  String get tritanomaly => 'Tritanomalia';

  @override
  String get deuteranomaly => 'Deuteranomalia';

  @override
  String get protanomaly => 'Protanomalia';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Notificacions dinàmiques';

  @override
  String get descriptionDynamicNotification =>
      'Activa les notificacions dinàmiques per rebre actualitzacions en temps real sobre quan el cost és més alt/baix. Mantén-te informat i pren decisions més intel·ligents sobre el teu consum d\'energia.';

  @override
  String get peakTime => 'Hora punta';

  @override
  String get detailPeakTime => 'El cost és més alt que el cost mitjà.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recollida de dades';

  @override
  String get accept => 'Acceptar';

  @override
  String get decline => 'Rebutjar';

  @override
  String get update => 'Actualitzar';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Previsió de consum energètic';

  @override
  String get chronologicalPrice => 'Preu cronològic';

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
  String get light => 'Clar';

  @override
  String get dark => 'Fosc';

  @override
  String get system => 'Sistema';
}

/// The translations for Catalan Valencian (`ca_ES_valencia`).
class AppLocalizationsCaEsValencia extends AppLocalizationsCa {
  AppLocalizationsCaEsValencia() : super('ca_ES_valencia');

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'd/MM/yyyy',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String dayWithTime(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'h:mm:ss a',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String costWithTax(String cost, String currency) {
    return '$cost $currency (incl. impostos)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. impostos)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat(
      'h:mm a',
      localeName,
    );
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('h:mm a', localeName);
    final String toString = toDateFormat.format(to);

    return 'de $fromString a $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Configuració';

  @override
  String get openSourceLicenses => 'Llicències de codi obert';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Tots els drets reservats.';

  @override
  String get detailBrief =>
      'PowerBill és una eina potent per a gestionar i analitzar el teu consum d\'energia. Proporciona informació detallada sobre els teus patrons d\'ús, ajudant-te a prendre decisions informades.';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraïnès';

  @override
  String get polish => 'Polonès';

  @override
  String get unitedKingdom => 'Regne Unit';

  @override
  String get valencian => 'Valencià';

  @override
  String get catalan => 'Català';

  @override
  String get asturian => 'Asturià';

  @override
  String get basque => 'Basc';

  @override
  String get galician => 'Gallec';

  @override
  String get usa => 'EUA';

  @override
  String get italy => 'Itàlia';

  @override
  String get spain => 'Espanya';

  @override
  String get germany => 'Alemanya';

  @override
  String get france => 'França';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rússia';

  @override
  String get japan => 'Japó';

  @override
  String get china => 'Xina';

  @override
  String get korea => 'Corea';

  @override
  String get india => 'Índia';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'Mèxic';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Xile';

  @override
  String get colombia => 'Colòmbia';

  @override
  String get peru => 'Perú';

  @override
  String get venezuela => 'Veneçuela';

  @override
  String get ecuador => 'Equador';

  @override
  String get bolivia => 'Bolívia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panamà';

  @override
  String get nicaragua => 'Nicaragua';

  @override
  String get honduras => 'Hondures';

  @override
  String get elSalvador => 'El Salvador';

  @override
  String get guatemala => 'Guatemala';

  @override
  String get belize => 'Belize';

  @override
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Rep. Dom.';

  @override
  String get puertoRico => 'P. Rico';

  @override
  String get haiti => 'Haití';

  @override
  String get jamaica => 'Jamaica';

  @override
  String get bahamas => 'Bahames';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Trinitat i Tobago';

  @override
  String get guyana => 'Guaiana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suècia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlàndia';

  @override
  String get iceland => 'Islàndia';

  @override
  String get turkey => 'Turquia';

  @override
  String get belgium => 'Bèlgica';

  @override
  String get switzerland => 'Suïssa';

  @override
  String get poland => 'Polònia';

  @override
  String get canada => 'Canadà';

  @override
  String get thailand => 'Tailàndia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sud';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonèsia';

  @override
  String get netherlands => 'Països Baixos';

  @override
  String get changeLanguage => 'Canviar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Canviar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Tipografia';

  @override
  String get changeFont => 'Canviar tipografia';

  @override
  String get selectFont => 'Seleccionar tipografia';

  @override
  String get colorBlindness => 'Mode per a daltonisme';

  @override
  String get selectColorBlindness => 'Seleccionar mode per a daltonisme';

  @override
  String get changeColorBlindness => 'Canviar mode per a daltonisme';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Canviar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Cap';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Acromatòpsia';

  @override
  String get achromatomaly => 'Acromatomalia';

  @override
  String get tritanomaly => 'Tritanomalía';

  @override
  String get deuteranomaly => 'Deuteranomalía';

  @override
  String get protanomaly => 'Protanomalía';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Notificacions dinàmiques';

  @override
  String get descriptionDynamicNotification =>
      'Activa les notificacions dinàmiques per a rebre actualitzacions en temps real sobre quan el cost és més alt o més baix. Mantén-te informat i pren decisions intel·ligents sobre el teu consum d\'energia.';

  @override
  String get peakTime => 'Hora punta';

  @override
  String get detailPeakTime => 'El cost és superior al cost mitjà.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recollida de dades';

  @override
  String get accept => 'Acceptar';

  @override
  String get decline => 'Rebutjar';

  @override
  String get update => 'Actualitzar';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Previsió de consum energètic';

  @override
  String get chronologicalPrice => 'Preu cronològic';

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
  String get light => 'Clar';

  @override
  String get dark => 'Fosc';

  @override
  String get system => 'Sistema';
}
