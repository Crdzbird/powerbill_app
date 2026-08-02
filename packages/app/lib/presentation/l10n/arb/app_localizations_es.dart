// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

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
    return '$cost $currency (incl. impuesto)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. impuesto)';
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
  String get settings => 'Configuración';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Todos los derechos reservados.';

  @override
  String get detailBrief =>
      'PowerBill es una aplicación de gestión de facturas de energía que permite a los usuarios rastrear y administrar sus facturas de energía de manera eficiente.\nCon una interfaz fácil de usar';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraniano';

  @override
  String get polish => 'Polaco';

  @override
  String get unitedKingdom => 'Reino Unido';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalán';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Vasco';

  @override
  String get galician => 'Gallego';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'España';

  @override
  String get germany => 'Alemania';

  @override
  String get france => 'Francia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rusia';

  @override
  String get japan => 'Japón';

  @override
  String get china => 'China';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brazil';

  @override
  String get mexico => 'Mexico';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Colombia';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Ecuador';

  @override
  String get bolivia => 'Bolivia';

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
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Dom. Rep.';

  @override
  String get puertoRico => 'P. Rico';

  @override
  String get haiti => 'Haiti';

  @override
  String get jamaica => 'Jamaica';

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
  String get sweden => 'Suecia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islandia';

  @override
  String get turkey => 'Turquía';

  @override
  String get belgium => 'Bélgica';

  @override
  String get switzerland => 'Suiza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canadá';

  @override
  String get thailand => 'Tailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sur';

  @override
  String get taiwan => 'Taiwán';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Países Bajos';

  @override
  String get changeLanguage => 'Cambiar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Cambiar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Fuente';

  @override
  String get changeFont => 'Cambiar fuente';

  @override
  String get selectFont => 'Seleccionar fuente';

  @override
  String get colorBlindness => 'Modo de daltonismo';

  @override
  String get selectColorBlindness => 'Seleccionar modo de daltonismo';

  @override
  String get changeColorBlindness => 'Cambiar modo de daltonismo';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Cambiar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Ninguno';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Achromatopsia';

  @override
  String get achromatomaly => 'Achromatomaly';

  @override
  String get tritanomaly => 'Tritanomaly';

  @override
  String get deuteranomaly => 'Deuteranomaly';

  @override
  String get protanomaly => 'Protanomaly';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Notificaciones dinámicas';

  @override
  String get descriptionDynamicNotification =>
      'Las notificaciones dinámicas son una forma de recibir actualizaciones en tiempo real sobre eventos importantes relacionados con su factura de energía. Estas notificaciones pueden incluir alertas sobre cambios en las tarifas y otra información relevante que le ayude a administrar su consumo de energía de manera más efectiva.';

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
  String get peakTime => 'Hora pico';

  @override
  String get detailPeakTime => 'Costo es mayor que el promedio';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recogida de datos';

  @override
  String get accept => 'Aceptar';

  @override
  String get decline => 'Rechazar';

  @override
  String get update => 'Actualizar';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Previsión de consumo energético';

  @override
  String get chronologicalPrice => 'Precio cronológico';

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
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get system => 'Sistema';
}

/// The translations for Spanish Castilian, as used in Spain (`es_ES`).
class AppLocalizationsEsEs extends AppLocalizationsEs {
  AppLocalizationsEsEs() : super('es_ES');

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
    return '$cost $currency (incl. impuesto)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. impuesto)';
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
  String get settings => 'Configuración';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Todos los derechos reservados.';

  @override
  String get detailBrief =>
      'PowerBill es una aplicación de gestión de facturas de energía que permite a los usuarios rastrear y administrar sus facturas de energía de manera eficiente.\nCon una interfaz fácil de usar';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraniano';

  @override
  String get polish => 'Polaco';

  @override
  String get unitedKingdom => 'Reino Unido';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalán';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Vasco';

  @override
  String get galician => 'Gallego';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'España';

  @override
  String get germany => 'Alemania';

  @override
  String get france => 'Francia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rusia';

  @override
  String get japan => 'Japón';

  @override
  String get china => 'China';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brazil';

  @override
  String get mexico => 'Mexico';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Colombia';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Ecuador';

  @override
  String get bolivia => 'Bolivia';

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
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Dom. Rep.';

  @override
  String get puertoRico => 'P. Rico';

  @override
  String get haiti => 'Haiti';

  @override
  String get jamaica => 'Jamaica';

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
  String get sweden => 'Suecia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islandia';

  @override
  String get turkey => 'Turquía';

  @override
  String get belgium => 'Bélgica';

  @override
  String get switzerland => 'Suiza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canadá';

  @override
  String get thailand => 'Tailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sur';

  @override
  String get taiwan => 'Taiwán';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Países Bajos';

  @override
  String get changeLanguage => 'Cambiar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Cambiar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Fuente';

  @override
  String get changeFont => 'Cambiar fuente';

  @override
  String get selectFont => 'Seleccionar fuente';

  @override
  String get colorBlindness => 'Modo de daltonismo';

  @override
  String get selectColorBlindness => 'Seleccionar modo de daltonismo';

  @override
  String get changeColorBlindness => 'Cambiar modo de daltonismo';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Cambiar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Ninguno';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Achromatopsia';

  @override
  String get achromatomaly => 'Achromatomaly';

  @override
  String get tritanomaly => 'Tritanomaly';

  @override
  String get deuteranomaly => 'Deuteranomaly';

  @override
  String get protanomaly => 'Protanomaly';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Notificaciones dinámicas';

  @override
  String get descriptionDynamicNotification =>
      'Las notificaciones dinámicas son una forma de recibir actualizaciones en tiempo real sobre eventos importantes relacionados con su factura de energía. Estas notificaciones pueden incluir alertas sobre cambios en las tarifas y otra información relevante que le ayude a administrar su consumo de energía de manera más efectiva.';

  @override
  String get peakTime => 'Hora pico';

  @override
  String get detailPeakTime => 'Costo es mayor que el promedio';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recogida de datos';

  @override
  String get accept => 'Aceptar';

  @override
  String get decline => 'Rechazar';

  @override
  String get update => 'Actualizar';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Previsión de consumo energético';

  @override
  String get chronologicalPrice => 'Precio cronológico';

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
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get system => 'Sistema';
}

/// The translations for Spanish Castilian, as used in Nicaragua (`es_NI`).
class AppLocalizationsEsNi extends AppLocalizationsEs {
  AppLocalizationsEsNi() : super('es_NI');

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
    return '$cost $currency (incl. impuesto)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. impuesto)';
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
  String get settings => 'Configuración';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Todos los derechos reservados.';

  @override
  String get detailBrief =>
      'PowerBill es una aplicación de gestión de facturas de energía que permite a los usuarios rastrear y administrar sus facturas de energía de manera eficiente.\nCon una interfaz fácil de usar';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraniano';

  @override
  String get polish => 'Polaco';

  @override
  String get unitedKingdom => 'Reino Unido';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalán';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Vasco';

  @override
  String get galician => 'Gallego';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'España';

  @override
  String get germany => 'Alemania';

  @override
  String get france => 'Francia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rusia';

  @override
  String get japan => 'Japón';

  @override
  String get china => 'China';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brazil';

  @override
  String get mexico => 'Mexico';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Colombia';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Ecuador';

  @override
  String get bolivia => 'Bolivia';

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
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Dom. Rep.';

  @override
  String get puertoRico => 'P. Rico';

  @override
  String get haiti => 'Haiti';

  @override
  String get jamaica => 'Jamaica';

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
  String get sweden => 'Suecia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islandia';

  @override
  String get turkey => 'Turquía';

  @override
  String get belgium => 'Bélgica';

  @override
  String get switzerland => 'Suiza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canadá';

  @override
  String get thailand => 'Tailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sur';

  @override
  String get taiwan => 'Taiwán';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Países Bajos';

  @override
  String get changeLanguage => 'Cambiar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Cambiar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Fuente';

  @override
  String get changeFont => 'Cambiar fuente';

  @override
  String get selectFont => 'Seleccionar fuente';

  @override
  String get colorBlindness => 'Modo de daltonismo';

  @override
  String get selectColorBlindness => 'Seleccionar modo de daltonismo';

  @override
  String get changeColorBlindness => 'Cambiar modo de daltonismo';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Cambiar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Ninguno';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Achromatopsia';

  @override
  String get achromatomaly => 'Achromatomaly';

  @override
  String get tritanomaly => 'Tritanomaly';

  @override
  String get deuteranomaly => 'Deuteranomaly';

  @override
  String get protanomaly => 'Protanomaly';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Notificaciones dinámicas';

  @override
  String get descriptionDynamicNotification =>
      'Las notificaciones dinámicas son una forma de recibir actualizaciones en tiempo real sobre eventos importantes relacionados con su factura de energía. Estas notificaciones pueden incluir alertas sobre cambios en las tarifas y otra información relevante que le ayude a administrar su consumo de energía de manera más efectiva.';

  @override
  String get peakTime => 'Hora pico';

  @override
  String get detailPeakTime => 'Costo es mayor que el promedio';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recogida de datos';

  @override
  String get accept => 'Aceptar';

  @override
  String get decline => 'Rechazar';

  @override
  String get update => 'Actualizar';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Previsión de consumo energético';

  @override
  String get chronologicalPrice => 'Precio cronológico';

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
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get system => 'Sistema';
}
