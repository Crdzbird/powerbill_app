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
  String costWithTax(String cost, String currency) {
    return '$cost $currency (z VAT)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (bez VAT)';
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
  String get colorBlindness => 'Widzenie barw';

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
  String get lowestFareNotification => 'Najtańsza godzina';

  @override
  String get descriptionLowestFareNotification =>
      'Gdy zaczyna się najtańsza godzina dnia.';

  @override
  String get aboveAvgNotification => 'Cena powyżej średniej';

  @override
  String get descriptionAboveAvgNotification =>
      'Gdy cena przekracza dzisiejszą średnią.';

  @override
  String get notificationsUnavailable =>
      'Nie udało się połączyć z ustawieniami powiadomień. Próba zostanie powtórzona przy następnym otwarciu tego ekranu.';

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
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Prognoza zużycia energii';

  @override
  String get chronologicalPrice => 'Chronologiczna cena';

  @override
  String get history => 'Historia';

  @override
  String get historySubtitle =>
      'Przeglądaj minione dni. Dotknij dnia, aby zobaczyć pełne zestawienie.';

  @override
  String get monthAverage => 'Średnia miesiąca';

  @override
  String get cheapestDay => 'Najtańszy dzień';

  @override
  String get dearestDay => 'Najdroższy dzień';

  @override
  String get noHistoryForMonth => 'Brak opublikowanych cen dla tego miesiąca.';

  @override
  String get previousMonth => 'Poprzedni miesiąc';

  @override
  String get nextMonth => 'Następny miesiąc';

  @override
  String get todayBadge => 'Dziś';

  @override
  String get cheaperLegend => 'Taniej';

  @override
  String get dearerLegend => 'Drożej';

  @override
  String get bestHours => 'Najlepsze godziny';

  @override
  String get bestHoursSubtitle => 'Najtańszy moment na uruchomienie';

  @override
  String get compareSources => 'Porównaj';

  @override
  String get compareSourcesSubtitle => 'Taryfa regulowana a rynek hurtowy';

  @override
  String get washingMachine => 'Pralka';

  @override
  String get dishwasher => 'Zmywarka';

  @override
  String get tumbleDryer => 'Suszarka bębnowa';

  @override
  String get waterHeater => 'Podgrzewacz wody';

  @override
  String get electricCar => 'Samochód elektryczny';

  @override
  String recommendedSlot(String start) {
    return 'Zacznij o $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'od $start do $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Około $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Szacunek przy założeniu około $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Oszczędza około $amount EUR wobec najdroższego przedziału';
  }

  @override
  String get otherGoodSlots => 'Inne dobre pory';

  @override
  String get tomorrowBadge => 'Jutro';

  @override
  String get paidToUse => 'Cena spada poniżej zera w tym przedziale';

  @override
  String get noWindowAvailable =>
      'Nie zostało dziś dość opublikowanych godzin na to zadanie. Spróbuj krótszego programu lub wróć, gdy pojawią się jutrzejsze ceny.';

  @override
  String get noPricesYet => 'Brak zapisanych cen. Połącz się i odśwież.';

  @override
  String get averagePriceLabel => 'Średnia';

  @override
  String get cheapestLabel => 'Najtańsza';

  @override
  String get dearestLabel => 'Najdroższa';

  @override
  String intervalsPublished(int count) {
    return 'Przedziały: $count';
  }

  @override
  String get regulatedTariff => 'Regulowana';

  @override
  String get wholesaleMarket => 'Hurtowy';

  @override
  String get defaultSourceBadge => 'Domyślne';

  @override
  String get noDataPublished => 'Brak danych opublikowanych dla tego dnia';

  @override
  String get compareExplainer =>
      'Taryfa regulowana (PVPC) to cena płacona przez większość gospodarstw domowych. Rynek hurtowy to cena otrzymywana przez wytwórców — waha się mocniej i może spaść poniżej zera przy dużej produkcji słonecznej.';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get badRequest => 'To żądanie było nieprawidłowe.';

  @override
  String get somethingWentWrong => 'Nie udało się połączyć z usługą cen.';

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

  @override
  String get liquidGlass => 'Płynne szkło';

  @override
  String get descriptionLiquidGlass =>
      'Matowi paski i arkusze, żeby prześwitywało to, co za nimi. Wraca do pełnego krycia przy Ogranicz przezroczystość lub Zwiększ kontrast.';

  @override
  String get bandCheap => 'Tanio';

  @override
  String get bandAverage => 'Średnio';

  @override
  String get bandAbove => 'Drogo';

  @override
  String get bandTop => 'Szczyt';

  @override
  String get widgetNoData => 'Brak cen';

  @override
  String get windowNotification => 'Najtańsze okno';

  @override
  String get descriptionWindowNotification =>
      'Gdy zbliża się najtańszy trzygodzinny blok.';

  @override
  String get freeNotification => 'Prawie za darmo';

  @override
  String get descriptionFreeNotification =>
      'Gdy prąd spada do grosza za kWh lub mniej.';

  @override
  String get unusualNotification => 'Nietypowy dzień';

  @override
  String get descriptionUnusualNotification =>
      'Gdy dzień mocno odbiega od ostatnich trzydziestu.';

  @override
  String get spikeNotification => 'Cena zaraz skoczy';

  @override
  String get descriptionSpikeNotification =>
      'Gdy następna godzina kosztuje dwa razy tyle.';

  @override
  String get sectionAppearance => 'Wygląd';

  @override
  String get sectionNotifications => 'Powiadomienia';

  @override
  String get sectionPrivacy => 'Prywatność';

  @override
  String get sectionAbout => 'Informacje';

  @override
  String get materialStandard => 'Standardowy';

  @override
  String get sectionMaterial => 'Materiał';

  @override
  String get nowLabel => 'Teraz';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get privacyPolicyUnavailable =>
      'Nie udało się wczytać polityki prywatności. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get analyticsTitle => 'Pomożesz ulepszyć PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill nie ma kont. Nigdy nie zbieramy Twojego imienia, adresu e-mail ani lokalizacji.';

  @override
  String get analyticsWhat =>
      'Jeśli się zgodzisz, liczymy, które ekrany są otwierane i jak często — powiązane z losowym identyfikatorem tej instalacji, nigdy z Tobą.';

  @override
  String get analyticsWhy =>
      'To mówi nam, które części aplikacji warto ulepszyć. Nic z tego nie jest udostępniane ani sprzedawane, a zdanie możesz zmienić w Ustawieniach.';

  @override
  String get analyticsAllow => 'Zezwól';

  @override
  String get analyticsDecline => 'Nie, dziękuję';

  @override
  String get termsOfService => 'Warunki korzystania';

  @override
  String get addWidget => 'Widżet na ekranie głównym';

  @override
  String get addWidgetAction => 'Dodaj';

  @override
  String get addWidgetIosSteps =>
      'iOS nie pozwala aplikacji dodać własnego widżetu. Naciśnij i przytrzymaj ekran główny, dotknij Edytuj, potem Dodaj widżet i wybierz PowerBill.';

  @override
  String get gotIt => 'Rozumiem';

  @override
  String get sectionSupport => 'Support';

  @override
  String get rateApp => 'Rate PowerBill';

  @override
  String get reportProblem => 'Report a problem';

  @override
  String get reportEmailSubject => 'PowerBill — problem report';

  @override
  String get reportEmailBody =>
      'Describe what happened, and what you expected instead.\n\n———\nThe lines below help identify the build. Please keep them.\n';

  @override
  String get reportEmailUnavailable => 'No email app is set up on this device.';

  @override
  String get discoverTitle => 'What PowerBill does';

  @override
  String get discoverSubtitle => 'Everything the app can do, in one place.';

  @override
  String get discoverEntry => 'Features';

  @override
  String get discoverNowDetail =>
      'The price right now, and whether that is cheap, average or dear for today.';

  @override
  String get discoverForecastDetail =>
      'Every hour of the day as a chart, with the full list underneath.';

  @override
  String get discoverBestHoursDetail =>
      'The cheapest window to run a washing machine, dishwasher or dryer, and what it saves.';

  @override
  String get discoverCompareDetail =>
      'The regulated tariff against the wholesale market, side by side.';

  @override
  String get discoverHistoryDetail =>
      'Past days and months, so you can see how today compares.';

  @override
  String get discoverNotificationsDetail =>
      'Get told when the cheapest hour starts, or when the price climbs above average.';

  @override
  String get discoverWidgetDetail =>
      'Today\'s price on your home screen, without opening the app.';

  @override
  String get discoverColorVisionDetail =>
      'Recolours the price bands for eight kinds of colour vision, and never uses colour alone.';

  @override
  String get discoverGlassDetail =>
      'Frosted bars that let the prices show through, on iOS.';

  @override
  String get discoverHapticsDetail =>
      'Press and hold the price to feel today\'s band tapped out in Morse.';

  @override
  String get bandHapticHint => 'Hold to feel the band';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band is $morse in Morse';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Current price $price, $band for today';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'average';

  @override
  String get a11yBandAbove => 'above average';

  @override
  String get a11yChart =>
      'Chart of today\'s prices by hour. Swipe through the list below for each hour.';

  @override
  String get a11yRefresh => 'Reload today\'s prices';

  @override
  String get bandHapticTitle => 'Feel the price';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'the dearest of the day';

  @override
  String get romania => 'Rumunia';

  @override
  String get saudiArabia => 'Arabia Saudyjska';

  @override
  String costRenderedWithTax(String price) {
    return '$price (z VAT)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (bez VAT)';
  }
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
  String costWithTax(String cost, String currency) {
    return '$cost $currency (z VAT)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (bez VAT)';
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
  String get colorBlindness => 'Widzenie barw';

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
  String get lowestFareNotification => 'Najtańsza godzina';

  @override
  String get descriptionLowestFareNotification =>
      'Gdy zaczyna się najtańsza godzina dnia.';

  @override
  String get aboveAvgNotification => 'Cena powyżej średniej';

  @override
  String get descriptionAboveAvgNotification =>
      'Gdy cena przekracza dzisiejszą średnią.';

  @override
  String get notificationsUnavailable =>
      'Nie udało się połączyć z ustawieniami powiadomień. Próba zostanie powtórzona przy następnym otwarciu tego ekranu.';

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
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Prognoza zużycia energii';

  @override
  String get chronologicalPrice => 'Chronologiczna cena';

  @override
  String get history => 'Historia';

  @override
  String get historySubtitle =>
      'Przeglądaj minione dni. Dotknij dnia, aby zobaczyć pełne zestawienie.';

  @override
  String get monthAverage => 'Średnia miesiąca';

  @override
  String get cheapestDay => 'Najtańszy dzień';

  @override
  String get dearestDay => 'Najdroższy dzień';

  @override
  String get noHistoryForMonth => 'Brak opublikowanych cen dla tego miesiąca.';

  @override
  String get previousMonth => 'Poprzedni miesiąc';

  @override
  String get nextMonth => 'Następny miesiąc';

  @override
  String get todayBadge => 'Dziś';

  @override
  String get cheaperLegend => 'Taniej';

  @override
  String get dearerLegend => 'Drożej';

  @override
  String get bestHours => 'Najlepsze godziny';

  @override
  String get bestHoursSubtitle => 'Najtańszy moment na uruchomienie';

  @override
  String get compareSources => 'Porównaj';

  @override
  String get compareSourcesSubtitle => 'Taryfa regulowana a rynek hurtowy';

  @override
  String get washingMachine => 'Pralka';

  @override
  String get dishwasher => 'Zmywarka';

  @override
  String get tumbleDryer => 'Suszarka bębnowa';

  @override
  String get waterHeater => 'Podgrzewacz wody';

  @override
  String get electricCar => 'Samochód elektryczny';

  @override
  String recommendedSlot(String start) {
    return 'Zacznij o $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'od $start do $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Około $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Szacunek przy założeniu około $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Oszczędza około $amount EUR wobec najdroższego przedziału';
  }

  @override
  String get otherGoodSlots => 'Inne dobre pory';

  @override
  String get tomorrowBadge => 'Jutro';

  @override
  String get paidToUse => 'Cena spada poniżej zera w tym przedziale';

  @override
  String get noWindowAvailable =>
      'Nie zostało dziś dość opublikowanych godzin na to zadanie. Spróbuj krótszego programu lub wróć, gdy pojawią się jutrzejsze ceny.';

  @override
  String get noPricesYet => 'Brak zapisanych cen. Połącz się i odśwież.';

  @override
  String get averagePriceLabel => 'Średnia';

  @override
  String get cheapestLabel => 'Najtańsza';

  @override
  String get dearestLabel => 'Najdroższa';

  @override
  String intervalsPublished(int count) {
    return 'Przedziały: $count';
  }

  @override
  String get regulatedTariff => 'Regulowana';

  @override
  String get wholesaleMarket => 'Hurtowy';

  @override
  String get defaultSourceBadge => 'Domyślne';

  @override
  String get noDataPublished => 'Brak danych opublikowanych dla tego dnia';

  @override
  String get compareExplainer =>
      'Taryfa regulowana (PVPC) to cena płacona przez większość gospodarstw domowych. Rynek hurtowy to cena otrzymywana przez wytwórców — waha się mocniej i może spaść poniżej zera przy dużej produkcji słonecznej.';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get badRequest => 'To żądanie było nieprawidłowe.';

  @override
  String get somethingWentWrong => 'Nie udało się połączyć z usługą cen.';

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

  @override
  String get liquidGlass => 'Płynne szkło';

  @override
  String get descriptionLiquidGlass =>
      'Matowi paski i arkusze, żeby prześwitywało to, co za nimi. Wraca do pełnego krycia przy Ogranicz przezroczystość lub Zwiększ kontrast.';

  @override
  String get bandCheap => 'Tanio';

  @override
  String get bandAverage => 'Średnio';

  @override
  String get bandAbove => 'Drogo';

  @override
  String get bandTop => 'Szczyt';

  @override
  String get widgetNoData => 'Brak cen';

  @override
  String get windowNotification => 'Najtańsze okno';

  @override
  String get descriptionWindowNotification =>
      'Gdy zbliża się najtańszy trzygodzinny blok.';

  @override
  String get freeNotification => 'Prawie za darmo';

  @override
  String get descriptionFreeNotification =>
      'Gdy prąd spada do grosza za kWh lub mniej.';

  @override
  String get unusualNotification => 'Nietypowy dzień';

  @override
  String get descriptionUnusualNotification =>
      'Gdy dzień mocno odbiega od ostatnich trzydziestu.';

  @override
  String get spikeNotification => 'Cena zaraz skoczy';

  @override
  String get descriptionSpikeNotification =>
      'Gdy następna godzina kosztuje dwa razy tyle.';

  @override
  String get sectionAppearance => 'Wygląd';

  @override
  String get sectionNotifications => 'Powiadomienia';

  @override
  String get sectionPrivacy => 'Prywatność';

  @override
  String get sectionAbout => 'Informacje';

  @override
  String get materialStandard => 'Standardowy';

  @override
  String get sectionMaterial => 'Materiał';

  @override
  String get nowLabel => 'Teraz';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get privacyPolicyUnavailable =>
      'Nie udało się wczytać polityki prywatności. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get analyticsTitle => 'Pomożesz ulepszyć PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill nie ma kont. Nigdy nie zbieramy Twojego imienia, adresu e-mail ani lokalizacji.';

  @override
  String get analyticsWhat =>
      'Jeśli się zgodzisz, liczymy, które ekrany są otwierane i jak często — powiązane z losowym identyfikatorem tej instalacji, nigdy z Tobą.';

  @override
  String get analyticsWhy =>
      'To mówi nam, które części aplikacji warto ulepszyć. Nic z tego nie jest udostępniane ani sprzedawane, a zdanie możesz zmienić w Ustawieniach.';

  @override
  String get analyticsAllow => 'Zezwól';

  @override
  String get analyticsDecline => 'Nie, dziękuję';

  @override
  String get termsOfService => 'Warunki korzystania';

  @override
  String get addWidget => 'Widżet na ekranie głównym';

  @override
  String get addWidgetAction => 'Dodaj';

  @override
  String get addWidgetIosSteps =>
      'iOS nie pozwala aplikacji dodać własnego widżetu. Naciśnij i przytrzymaj ekran główny, dotknij Edytuj, potem Dodaj widżet i wybierz PowerBill.';

  @override
  String get gotIt => 'Rozumiem';

  @override
  String get sectionSupport => 'Support';

  @override
  String get rateApp => 'Rate PowerBill';

  @override
  String get reportProblem => 'Report a problem';

  @override
  String get reportEmailSubject => 'PowerBill — problem report';

  @override
  String get reportEmailBody =>
      'Describe what happened, and what you expected instead.\n\n———\nThe lines below help identify the build. Please keep them.\n';

  @override
  String get reportEmailUnavailable => 'No email app is set up on this device.';

  @override
  String get discoverTitle => 'What PowerBill does';

  @override
  String get discoverSubtitle => 'Everything the app can do, in one place.';

  @override
  String get discoverEntry => 'Features';

  @override
  String get discoverNowDetail =>
      'The price right now, and whether that is cheap, average or dear for today.';

  @override
  String get discoverForecastDetail =>
      'Every hour of the day as a chart, with the full list underneath.';

  @override
  String get discoverBestHoursDetail =>
      'The cheapest window to run a washing machine, dishwasher or dryer, and what it saves.';

  @override
  String get discoverCompareDetail =>
      'The regulated tariff against the wholesale market, side by side.';

  @override
  String get discoverHistoryDetail =>
      'Past days and months, so you can see how today compares.';

  @override
  String get discoverNotificationsDetail =>
      'Get told when the cheapest hour starts, or when the price climbs above average.';

  @override
  String get discoverWidgetDetail =>
      'Today\'s price on your home screen, without opening the app.';

  @override
  String get discoverColorVisionDetail =>
      'Recolours the price bands for eight kinds of colour vision, and never uses colour alone.';

  @override
  String get discoverGlassDetail =>
      'Frosted bars that let the prices show through, on iOS.';

  @override
  String get discoverHapticsDetail =>
      'Press and hold the price to feel today\'s band tapped out in Morse.';

  @override
  String get bandHapticHint => 'Hold to feel the band';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band is $morse in Morse';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Current price $price, $band for today';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'average';

  @override
  String get a11yBandAbove => 'above average';

  @override
  String get a11yChart =>
      'Chart of today\'s prices by hour. Swipe through the list below for each hour.';

  @override
  String get a11yRefresh => 'Reload today\'s prices';

  @override
  String get bandHapticTitle => 'Feel the price';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'the dearest of the day';

  @override
  String get romania => 'Rumunia';

  @override
  String get saudiArabia => 'Arabia Saudyjska';

  @override
  String costRenderedWithTax(String price) {
    return '$price (z VAT)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (bez VAT)';
  }
}
