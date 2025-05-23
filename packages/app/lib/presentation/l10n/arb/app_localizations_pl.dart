// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'd.MM.yyyy',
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
  String costWithTax(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (z VAT)';
  }

  @override
  String costWithTaxExempt(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (bez VAT)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'od $fromString do $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Ustawienia';

  @override
  String get openSourceLicenses => 'Licencje Open Source';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Wszelkie prawa zastrzeżone.';

  @override
  String get detailBrief =>
      'PowerBill to potężne narzędzie do zarządzania i analizy zużycia energii. Dostarcza szczegółowych informacji o wzorcach zużycia energii, pomagając podejmować świadome decyzje dotyczące zużycia energii.';

  @override
  String get language => 'Język';

  @override
  String get ukrainian => 'Ukraiński';

  @override
  String get polish => 'Polski';

  @override
  String get unitedKingdom => 'Wielka Brytania';

  @override
  String get valencian => 'Walencjański';

  @override
  String get catalan => 'Kataloński';

  @override
  String get asturian => 'Asturyjski';

  @override
  String get basque => 'Baskijski';

  @override
  String get galician => 'Galicyjski';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Włochy';

  @override
  String get spain => 'Hiszpania';

  @override
  String get germany => 'Niemcy';

  @override
  String get france => 'Francja';

  @override
  String get portugal => 'Portugalia';

  @override
  String get russia => 'Rosja';

  @override
  String get japan => 'Japonia';

  @override
  String get china => 'Chiny';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'Indie';

  @override
  String get brazil => 'Brazylia';

  @override
  String get mexico => 'Meksyk';

  @override
  String get argentina => 'Argentyna';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Kolumbia';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Wenezuela';

  @override
  String get ecuador => 'Ekwador';

  @override
  String get bolivia => 'Boliwia';

  @override
  String get paraguay => 'Paragwaj';

  @override
  String get uruguay => 'Urugwaj';

  @override
  String get costaRica => 'Kostaryka';

  @override
  String get panama => 'Panama';

  @override
  String get nicaragua => 'Nikaragua';

  @override
  String get honduras => 'Honduras';

  @override
  String get elSalvador => 'Salwador';

  @override
  String get guatemala => 'Gwatemala';

  @override
  String get belize => 'Belize';

  @override
  String get cuba => 'Kuba';

  @override
  String get dominicanRepublic => 'Rep. Dom.';

  @override
  String get puertoRico => 'Portoryko';

  @override
  String get haiti => 'Haiti';

  @override
  String get jamaica => 'Jamajka';

  @override
  String get bahamas => 'Bahamy';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. i Tob.';

  @override
  String get guyana => 'Gujana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Szwecja';

  @override
  String get norway => 'Norwegia';

  @override
  String get denmark => 'Dania';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islandia';

  @override
  String get turkey => 'Turcja';

  @override
  String get belgium => 'Belgia';

  @override
  String get switzerland => 'Szwajcaria';

  @override
  String get poland => 'Polska';

  @override
  String get canada => 'Kanada';

  @override
  String get thailand => 'Tajlandia';

  @override
  String get vietnam => 'Wietnam';

  @override
  String get southKorea => 'Korea Południowa';

  @override
  String get taiwan => 'Tajwan';

  @override
  String get indonesia => 'Indonezja';

  @override
  String get netherlands => 'Holandia';

  @override
  String get changeLanguage => 'Zmień język';

  @override
  String get selectLanguage => 'Wybierz język';

  @override
  String get theme => 'Motyw';

  @override
  String get changeTheme => 'Zmień motyw';

  @override
  String get selectTheme => 'Wybierz motyw';

  @override
  String get font => 'Czcionka';

  @override
  String get changeFont => 'Zmień czcionkę';

  @override
  String get selectFont => 'Wybierz czcionkę';

  @override
  String get colorBlindness => 'Tryb daltonizmu';

  @override
  String get selectColorBlindness => 'Wybierz tryb daltonizmu';

  @override
  String get changeColorBlindness => 'Zmień tryb daltonizmu';

  @override
  String get color => 'Kolor';

  @override
  String get changeColor => 'Zmień kolor';

  @override
  String get selectColor => 'Wybierz kolor';

  @override
  String get none => 'Brak';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Achromatopsja';

  @override
  String get achromatomaly => 'Achromatomalia';

  @override
  String get tritanomaly => 'Tritanomalia';

  @override
  String get deuteranomaly => 'Deuteranomalia';

  @override
  String get protanomaly => 'Protanomalia';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polarny';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Dynamiczne powiadomienia';

  @override
  String get descriptionDynamicNotification =>
      'Włącz dynamiczne powiadomienia, aby otrzymywać aktualizacje w czasie rzeczywistym o tym, kiedy koszt jest wyższy/niższy. Bądź na bieżąco i podejmuj mądrzejsze decyzje dotyczące zużycia energii.';

  @override
  String get peakTime => 'Czas szczytu';

  @override
  String get detailPeakTime => 'Koszt jest wyższy niż średni koszt.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Zbieranie danych';

  @override
  String get accept => 'Zaakceptować';

  @override
  String get decline => 'Odrzucić';

  @override
  String get update => 'Aktualizować';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Prognoza zużycia energii';

  @override
  String get chronologicalPrice => 'Chronologiczna cena';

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
  String get light => 'Jasny';

  @override
  String get dark => 'Ciemny';

  @override
  String get system => 'System';
}

/// The translations for Polish, as used in Poland (`pl_PL`).
class AppLocalizationsPlPl extends AppLocalizationsPl {
  AppLocalizationsPlPl() : super('pl_PL');

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'd.MM.yyyy',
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
  String costWithTax(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (z VAT)';
  }

  @override
  String costWithTaxExempt(double cost, String currency) {
    final intl.NumberFormat costNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString $currency (bez VAT)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'od $fromString do $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Ustawienia';

  @override
  String get openSourceLicenses => 'Licencje Open Source';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Wszelkie prawa zastrzeżone.';

  @override
  String get detailBrief =>
      'PowerBill to potężne narzędzie do zarządzania i analizy zużycia energii. Dostarcza szczegółowych informacji o wzorcach zużycia energii, pomagając podejmować świadome decyzje dotyczące zużycia energii.';

  @override
  String get language => 'Język';

  @override
  String get ukrainian => 'Ukraiński';

  @override
  String get polish => 'Polski';

  @override
  String get unitedKingdom => 'Wielka Brytania';

  @override
  String get valencian => 'Walencjański';

  @override
  String get catalan => 'Kataloński';

  @override
  String get asturian => 'Asturyjski';

  @override
  String get basque => 'Baskijski';

  @override
  String get galician => 'Galicyjski';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Włochy';

  @override
  String get spain => 'Hiszpania';

  @override
  String get germany => 'Niemcy';

  @override
  String get france => 'Francja';

  @override
  String get portugal => 'Portugalia';

  @override
  String get russia => 'Rosja';

  @override
  String get japan => 'Japonia';

  @override
  String get china => 'Chiny';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'Indie';

  @override
  String get brazil => 'Brazylia';

  @override
  String get mexico => 'Meksyk';

  @override
  String get argentina => 'Argentyna';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Kolumbia';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Wenezuela';

  @override
  String get ecuador => 'Ekwador';

  @override
  String get bolivia => 'Boliwia';

  @override
  String get paraguay => 'Paragwaj';

  @override
  String get uruguay => 'Urugwaj';

  @override
  String get costaRica => 'Kostaryka';

  @override
  String get panama => 'Panama';

  @override
  String get nicaragua => 'Nikaragua';

  @override
  String get honduras => 'Honduras';

  @override
  String get elSalvador => 'Salwador';

  @override
  String get guatemala => 'Gwatemala';

  @override
  String get belize => 'Belize';

  @override
  String get cuba => 'Kuba';

  @override
  String get dominicanRepublic => 'Rep. Dom.';

  @override
  String get puertoRico => 'Portoryko';

  @override
  String get haiti => 'Haiti';

  @override
  String get jamaica => 'Jamajka';

  @override
  String get bahamas => 'Bahamy';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. i Tob.';

  @override
  String get guyana => 'Gujana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Szwecja';

  @override
  String get norway => 'Norwegia';

  @override
  String get denmark => 'Dania';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islandia';

  @override
  String get turkey => 'Turcja';

  @override
  String get belgium => 'Belgia';

  @override
  String get switzerland => 'Szwajcaria';

  @override
  String get poland => 'Polska';

  @override
  String get canada => 'Kanada';

  @override
  String get thailand => 'Tajlandia';

  @override
  String get vietnam => 'Wietnam';

  @override
  String get southKorea => 'Korea Południowa';

  @override
  String get taiwan => 'Tajwan';

  @override
  String get indonesia => 'Indonezja';

  @override
  String get netherlands => 'Holandia';

  @override
  String get changeLanguage => 'Zmień język';

  @override
  String get selectLanguage => 'Wybierz język';

  @override
  String get theme => 'Motyw';

  @override
  String get changeTheme => 'Zmień motyw';

  @override
  String get selectTheme => 'Wybierz motyw';

  @override
  String get font => 'Czcionka';

  @override
  String get changeFont => 'Zmień czcionkę';

  @override
  String get selectFont => 'Wybierz czcionkę';

  @override
  String get colorBlindness => 'Tryb daltonizmu';

  @override
  String get selectColorBlindness => 'Wybierz tryb daltonizmu';

  @override
  String get changeColorBlindness => 'Zmień tryb daltonizmu';

  @override
  String get color => 'Kolor';

  @override
  String get changeColor => 'Zmień kolor';

  @override
  String get selectColor => 'Wybierz kolor';

  @override
  String get none => 'Brak';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Achromatopsja';

  @override
  String get achromatomaly => 'Achromatomalia';

  @override
  String get tritanomaly => 'Tritanomalia';

  @override
  String get deuteranomaly => 'Deuteranomalia';

  @override
  String get protanomaly => 'Protanomalia';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polarny';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Dynamiczne powiadomienia';

  @override
  String get descriptionDynamicNotification =>
      'Włącz dynamiczne powiadomienia, aby otrzymywać aktualizacje w czasie rzeczywistym o tym, kiedy koszt jest wyższy/niższy. Bądź na bieżąco i podejmuj mądrzejsze decyzje dotyczące zużycia energii.';

  @override
  String get peakTime => 'Czas szczytu';

  @override
  String get detailPeakTime => 'Koszt jest wyższy niż średni koszt.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Zbieranie danych';

  @override
  String get accept => 'Zaakceptować';

  @override
  String get decline => 'Odrzucić';

  @override
  String get update => 'Aktualizować';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Prognoza zużycia energii';

  @override
  String get chronologicalPrice => 'Chronologiczna cena';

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
  String get light => 'Jasny';

  @override
  String get dark => 'Ciemny';

  @override
  String get system => 'System';
}
