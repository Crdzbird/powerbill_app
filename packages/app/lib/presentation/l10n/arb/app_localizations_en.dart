// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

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

    return '$costString $currency (incl. tax)';
  }

  @override
  String costWithTaxExempt(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (excl. tax)';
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

    return 'from $fromString to $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Settings';

  @override
  String get openSourceLicenses => 'Open Source Licenses';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. All rights reserved.';

  @override
  String get detailBrief =>
      'PowerBill is a powerful tool for managing and analyzing your energy consumption. It provides detailed insights into your energy usage patterns, helping you make informed decisions about your energy consumption.';

  @override
  String get language => 'Language';

  @override
  String get ukrainian => 'Ukraine';

  @override
  String get polish => 'Poland';

  @override
  String get unitedKingdom => 'United Kingdom';

  @override
  String get valencian => 'Valencian';

  @override
  String get catalan => 'Catalan';

  @override
  String get asturian => 'Asturian';

  @override
  String get basque => 'Basque';

  @override
  String get galician => 'Galician';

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
  String get changeLanguage => 'Change language';

  @override
  String get selectLanguage => 'Select language';

  @override
  String get theme => 'Theme';

  @override
  String get changeTheme => 'Change theme';

  @override
  String get selectTheme => 'Select theme';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Change font';

  @override
  String get selectFont => 'Select font';

  @override
  String get colorBlindness => 'Color blindness mode';

  @override
  String get selectColorBlindness => 'Select color blindness mode';

  @override
  String get changeColorBlindness => 'Change color blindness mode';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Change color';

  @override
  String get selectColor => 'Select color';

  @override
  String get none => 'None';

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
  String get dynamicNotification => 'Dynamic notifications';

  @override
  String get descriptionDynamicNotification =>
      'Enable dynamic notifications to receive real-time updates about what time the cost it\'s higger/lower. Stay informed and make smarter decisions about your energy usage.';

  @override
  String get peakTime => 'Peak time';

  @override
  String get detailPeakTime => 'Cost is higher than the average cost.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Data Collection and Usage';

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Decline';

  @override
  String get update => 'Update';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Energy consumption forecast';

  @override
  String get chronologicalPrice => 'Chronological price';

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
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';
}

/// The translations for English (`en_EN`).
class AppLocalizationsEnEn extends AppLocalizationsEn {
  AppLocalizationsEnEn() : super('en_EN');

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

    return '$costString $currency (incl. tax)';
  }

  @override
  String costWithTaxExempt(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (excl. tax)';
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

    return 'from $fromString to $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Settings';

  @override
  String get openSourceLicenses => 'Open Source Licenses';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. All rights reserved.';

  @override
  String get detailBrief =>
      'PowerBill is a powerful tool for managing and analyzing your energy consumption. It provides detailed insights into your energy usage patterns, helping you make informed decisions about your energy consumption.';

  @override
  String get language => 'Language';

  @override
  String get ukrainian => 'Ukraine';

  @override
  String get polish => 'Poland';

  @override
  String get unitedKingdom => 'United Kingdom';

  @override
  String get valencian => 'Valencian';

  @override
  String get catalan => 'Catalan';

  @override
  String get asturian => 'Asturian';

  @override
  String get basque => 'Basque';

  @override
  String get galician => 'Galician';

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
  String get changeLanguage => 'Change language';

  @override
  String get selectLanguage => 'Select language';

  @override
  String get theme => 'Theme';

  @override
  String get changeTheme => 'Change theme';

  @override
  String get selectTheme => 'Select theme';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Change font';

  @override
  String get selectFont => 'Select font';

  @override
  String get colorBlindness => 'Color blindness mode';

  @override
  String get selectColorBlindness => 'Select color blindness mode';

  @override
  String get changeColorBlindness => 'Change color blindness mode';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Change color';

  @override
  String get selectColor => 'Select color';

  @override
  String get none => 'None';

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
  String get dynamicNotification => 'Dynamic notifications';

  @override
  String get descriptionDynamicNotification =>
      'Enable dynamic notifications to receive real-time updates about what time the cost it\'s higger/lower. Stay informed and make smarter decisions about your energy usage.';

  @override
  String get peakTime => 'Peak time';

  @override
  String get detailPeakTime => 'Cost is higher than the average cost.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Data Collection and Usage';

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Decline';

  @override
  String get update => 'Update';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Energy consumption forecast';

  @override
  String get chronologicalPrice => 'Chronological price';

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
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';
}

/// The translations for English, as used in the United Kingdom (`en_GB`).
class AppLocalizationsEnGb extends AppLocalizationsEn {
  AppLocalizationsEnGb() : super('en_GB');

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

    return '$costString $currency (incl. VAT)';
  }

  @override
  String costWithTaxExempt(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (excl. VAT)';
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

    return 'from $fromString to $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Settings';

  @override
  String get openSourceLicenses => 'Open Source Licences';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. All rights reserved.';

  @override
  String get detailBrief =>
      'PowerBill is a powerful tool for managing and analysing your energy consumption. It provides detailed insights into your energy usage patterns, helping you make informed decisions about your energy consumption.';

  @override
  String get language => 'Language';

  @override
  String get ukrainian => 'Ukraine';

  @override
  String get polish => 'Poland';

  @override
  String get unitedKingdom => 'United Kingdom';

  @override
  String get valencian => 'Valencian';

  @override
  String get catalan => 'Catalan';

  @override
  String get asturian => 'Asturian';

  @override
  String get basque => 'Basque';

  @override
  String get galician => 'Galician';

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
  String get changeLanguage => 'Change language';

  @override
  String get selectLanguage => 'Select language';

  @override
  String get theme => 'Theme';

  @override
  String get changeTheme => 'Change theme';

  @override
  String get selectTheme => 'Select theme';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Change font';

  @override
  String get selectFont => 'Select font';

  @override
  String get colorBlindness => 'Colour blindness mode';

  @override
  String get selectColorBlindness => 'Select colour blindness mode';

  @override
  String get changeColorBlindness => 'Change colour blindness mode';

  @override
  String get color => 'Colour';

  @override
  String get changeColor => 'Change colour';

  @override
  String get selectColor => 'Select colour';

  @override
  String get none => 'None';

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
  String get dynamicNotification => 'Dynamic notifications';

  @override
  String get descriptionDynamicNotification =>
      'Enable dynamic notifications to receive real-time updates about what time the cost is higher/lower. Stay informed and make smarter decisions about your energy usage.';

  @override
  String get peakTime => 'Peak time';

  @override
  String get detailPeakTime => 'Cost is higher than the average cost.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Data Collection and Usage';

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Decline';

  @override
  String get update => 'Update';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Energy consumption forecast';

  @override
  String get chronologicalPrice => 'Chronological price';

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
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';
}
