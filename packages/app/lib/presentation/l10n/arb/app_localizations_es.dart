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
  String costWithTax(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (incl. impuesto)';
  }

  @override
  String costWithTaxExempt(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (excl. impuesto)';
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
  String get usa => 'USA';

  @override
  String get italy => 'Italy';

  @override
  String get spain => 'Spain';

  @override
  String get germany => 'Germany';

  @override
  String get france => 'France';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Russia';

  @override
  String get japan => 'Japan';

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
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Sweden';

  @override
  String get norway => 'Norway';

  @override
  String get denmark => 'Denmark';

  @override
  String get finland => 'Finland';

  @override
  String get iceland => 'Iceland';

  @override
  String get turkey => 'Turkey';

  @override
  String get netehrlands => 'Netherlands';

  @override
  String get belgium => 'Belgium';

  @override
  String get switzerland => 'Switzerland';

  @override
  String get poland => 'Poland';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thailand';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'South Korea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Netherlands';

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
  String costWithTax(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (incl. impuesto)';
  }

  @override
  String costWithTaxExempt(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (excl. impuesto)';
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
  String get usa => 'USA';

  @override
  String get italy => 'Italy';

  @override
  String get spain => 'Spain';

  @override
  String get germany => 'Germany';

  @override
  String get france => 'France';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Russia';

  @override
  String get japan => 'Japan';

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
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Sweden';

  @override
  String get norway => 'Norway';

  @override
  String get denmark => 'Denmark';

  @override
  String get finland => 'Finland';

  @override
  String get iceland => 'Iceland';

  @override
  String get turkey => 'Turkey';

  @override
  String get netehrlands => 'Netherlands';

  @override
  String get belgium => 'Belgium';

  @override
  String get switzerland => 'Switzerland';

  @override
  String get poland => 'Poland';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thailand';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'South Korea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Netherlands';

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
}
