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
    final intl.DateFormat todayDateFormat = intl.DateFormat.MMMEd(localeName);
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String dayWithTime(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat.jms(localeName);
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
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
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
  String get dayPrices => 'Ceny w ciągu dnia';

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
    return 'Około $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Szacunek przy założeniu około $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Oszczędza około $amount € wobec najdroższego przedziału';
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
      'Taryfa regulowana (PVPC) to cena płacona przez większość gospodarstw domowych. Rynek hurtowy to cena otrzymywana przez wytwórców. Waha się mocniej i może spaść poniżej zera przy dużej produkcji słonecznej.';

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
      'Matowi paski, żeby prześwitywało to, co za nimi. Wraca do pełnego krycia przy Ogranicz przezroczystość lub Zwiększ kontrast.';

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
  String get sectionAppearance => 'Wygląd';

  @override
  String get sectionNotifications => 'Powiadomienia';

  @override
  String get sectionPrivacy => 'Prywatność';

  @override
  String get sectionAbout => 'Informacje';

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
      'Jeśli się zgodzisz, liczymy, które ekrany są otwierane i jak często, powiązane z losowym identyfikatorem tej instalacji, nigdy z Tobą.';

  @override
  String get analyticsCrashes =>
      'Jeśli się zgodzisz, awaria aplikacji wyśle też raport z wersją aplikacji, językiem i serią cen, abyśmy mogli ją naprawić.';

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
  String get sectionSupport => 'Pomoc';

  @override
  String get rateApp => 'Oceń PowerBill';

  @override
  String get reportProblem => 'Zgłoś problem';

  @override
  String get reportEmailSubject => 'PowerBill: zgłoszenie problemu';

  @override
  String get reportEmailBody =>
      'Opisz, co się stało i czego oczekiwałeś zamiast tego.\n\n---\nPoniższe linie pomagają zidentyfikować wersję. Zostaw je, proszę.\n';

  @override
  String get reportEmailUnavailable =>
      'Na tym urządzeniu nie skonfigurowano żadnej aplikacji pocztowej.';

  @override
  String get discoverTitle => 'Co robi PowerBill';

  @override
  String get discoverSubtitle =>
      'Wszystko, co potrafi aplikacja, w jednym miejscu.';

  @override
  String get discoverEntry => 'Funkcje';

  @override
  String get discoverNowDetail =>
      'Cena w tej chwili i to, czy jest dziś niska, średnia czy wysoka.';

  @override
  String get discoverForecastDetail =>
      'Każda godzina doby na wykresie, z pełną listą poniżej.';

  @override
  String get discoverBestHoursDetail =>
      'Najtańsze okno na pralkę, zmywarkę lub suszarkę, i ile oszczędza.';

  @override
  String get discoverCompareDetail =>
      'Taryfa regulowana zestawiona z rynkiem hurtowym.';

  @override
  String get discoverHistoryDetail =>
      'Minione dni i miesiące, żeby zobaczyć, jak wypada dzisiaj.';

  @override
  String get discoverNotificationsDetail =>
      'Powiadomienia, gdy zaczyna się najtańsza godzina, gdy zaczyna się najlepszy przedział na długie pranie lub zanim cena mocno wzrośnie.';

  @override
  String get discoverWidgetDetail =>
      'Dzisiejsza cena na ekranie głównym, bez otwierania aplikacji.';

  @override
  String get discoverColorVisionDetail =>
      'Przebarwia progi cenowe dla ośmiu rodzajów widzenia barw i nigdy nie zostawia znaczenia samemu kolorowi.';

  @override
  String get discoverGlassDetail =>
      'Mleczne paski, przez które prześwitują ceny, na iOS.';

  @override
  String get discoverHapticsDetail =>
      'Przytrzymaj cenę, aby poczuć dzisiejszy poziom wystukany alfabetem Morse\'a.';

  @override
  String get bandHapticHint => 'Przytrzymaj, aby poczuć poziom';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band to $morse alfabetem Morse\'a';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Aktualna cena $price, $band jak na dziś';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'w średniej';

  @override
  String get a11yBandAbove => 'powyżej średniej';

  @override
  String get a11yChart =>
      'Wykres dzisiejszych cen godzina po godzinie. Przejrzyj listę poniżej dla każdej godziny.';

  @override
  String get a11yRefresh => 'Załaduj ponownie dzisiejsze ceny';

  @override
  String get bandHapticTitle => 'Poczuj cenę';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'najdroższa w ciągu dnia';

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

  @override
  String unitWithTax(String unit) {
    return '$unit (z VAT)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (bez VAT)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Dziś od $low do $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Teraz, $period';
  }

  @override
  String get pricesExcludeTax => 'Podane ceny nie zawierają podatku.';

  @override
  String get hapticTitle => 'Poczuć cenę?';

  @override
  String get hapticWhat =>
      'Przytrzymaj cenę na ekranie głównym, a PowerBill wystuka dzisiejszy poziom alfabetem Morse\'a, jedna litera, poniżej sekundy.';

  @override
  String get hapticWhy =>
      'Poziom niosą inaczej kolor, słowo i pasek, wszystko wymaga wzroku. To ta sama informacja dotykiem, do sprawdzenia już w drzwiach.';

  @override
  String get hapticEnable => 'Włącz';

  @override
  String get hapticSkip => 'Nie teraz';

  @override
  String get hapticSetting => 'Sygnał dotykowy ceny';

  @override
  String get alertCheapestHourTitle => 'Najtańsza godzina';

  @override
  String get alertCheapestHourBody => 'Zaczyna się najtańsza godzina dnia.';

  @override
  String get alertCheapestWindowTitle => 'Najlepszy przedział';

  @override
  String get alertCheapestWindowBody =>
      'Zaczyna się najlepszy czas na pralkę lub suszarkę.';

  @override
  String get alertPriceSpikeTitle => 'Cena zaraz wzrośnie';

  @override
  String get alertPriceSpikeBody =>
      'Cena mocno rośnie w ciągu najbliższej godziny.';

  @override
  String get alertBelowThresholdTitle => 'Poniżej twojej ceny';

  @override
  String get alertBelowThresholdBody =>
      'Cena spadła do ustawionej przez ciebie wartości.';

  @override
  String get alertThresholdDecrease => 'Obniż cenę';

  @override
  String get alertThresholdIncrease => 'Podnieś cenę';

  @override
  String get applianceAdd => 'Dodaj';

  @override
  String get applianceNewTitle => 'Dodaj urządzenie';

  @override
  String get applianceNameLabel => 'Nazwa';

  @override
  String get applianceWattsLabel => 'Waty';

  @override
  String applianceWattsRange(String min, String max) {
    return 'Od $min do $max W';
  }

  @override
  String get applianceRunLabel => 'Jak długo działa';

  @override
  String get applianceSave => 'Zapisz';

  @override
  String get widgetCheapestToday => 'Najtaniej dzisiaj';

  @override
  String get countdownStart => 'Śledź na ekranie blokady';

  @override
  String get countdownStop => 'Przestań śledzić';

  @override
  String get countdownWaiting => 'Tanie godziny nadchodzą';

  @override
  String get countdownRunning => 'Tanie godziny teraz';

  @override
  String get ranIt => 'Uruchomiłem';

  @override
  String get ranItDone => 'Zapisano';

  @override
  String get thisMonthTitle => 'W tym miesiącu';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uruchomienia',
      many: '$count uruchomień',
      few: '$count uruchomienia',
      one: '$count uruchomienie',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Kosztowały $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € mniej niż w najgorszych godzinach';
  }

  @override
  String get thisMonthBasis =>
      'W porównaniu z najdroższym oknem tej samej długości, każdego dnia';

  @override
  String get yourTariffTitle => 'Twoja taryfa';

  @override
  String get yourTariffInvite =>
      'Powiedz nam, ile płacisz, a porównamy to z PVPC.';

  @override
  String get yourTariffNotEnough => 'Za mało dni, aby porównać.';

  @override
  String get yourTariffAdd => 'Dodaj moją taryfę';

  @override
  String get yourTariffEdit => 'Edytuj';

  @override
  String yourTariffDearer(String gap) {
    return 'Twoja kosztuje $gap €/kWh więcej';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Twoja kosztuje $gap €/kWh mniej';
  }

  @override
  String get yourTariffLevel => 'Obie są na równi';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Twoja $mine, PVPC $market, za kWh bez podatku';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Przez $days dni, przy tym samym zużyciu w każdej godzinie';
  }

  @override
  String get yourTariffSheetTitle => 'Ile płacisz';

  @override
  String get yourTariffBanded => 'Trzy ceny według okresu';

  @override
  String get yourTariffBandedHint => 'Dla umowy 2.0TD';

  @override
  String get yourTariffFlat => 'Cena za kWh';

  @override
  String get yourTariffPunta => 'Szczyt (punta)';

  @override
  String get yourTariffLlano => 'Średnia (llano)';

  @override
  String get yourTariffValle => 'Dolina (valle)';

  @override
  String get yourTariffBeforeTax => 'Bez podatku';

  @override
  String get yourTariffForget => 'Zapomnij moją taryfę';

  @override
  String get chargeTitle => 'Ładowanie auta';

  @override
  String get chargeOpen => 'Zaplanuj ładowanie';

  @override
  String get chargeSubtitle =>
      'Najtańsze godziny przed twoim terminem, nawet jeśli nie są pod rząd.';

  @override
  String get chargeTarget => 'Potrzebna energia (kWh)';

  @override
  String get chargePower => 'Moc ładowarki (kW)';

  @override
  String get chargeReadyBy => 'Gotowe na';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Dostarcza $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return 'Średnio $price $unit';
  }

  @override
  String chargeShort(String energy) {
    return 'Brakuje $energy kWh do tego czasu';
  }

  @override
  String get sectionPrices => 'Ceny';

  @override
  String get seriesLabel => 'Seria PVPC';

  @override
  String get seriesMainland => 'Półwysep, Wyspy Kanaryjskie i Baleary';

  @override
  String get seriesMainlandHint =>
      'Jedna publikowana cena dla wszystkich trzech';

  @override
  String get seriesCeutaHint => 'Ma własną publikowaną cenę';

  @override
  String get generationTitle => 'Sieć dzisiaj';

  @override
  String generationRenewable(String share) {
    return '$share odnawialne';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams na kWh';
  }

  @override
  String get generationDaily =>
      'Dla całego dnia. Dane godzinowe nie są publikowane.';

  @override
  String get sharePlan => 'Udostępnij plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: od $from do $to, około $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Najtańsza godzina jutro';

  @override
  String get alertTomorrowHint => 'Wieczorem w dniu publikacji';

  @override
  String get digestTitle => 'Twój tydzień';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uruchomienia, $cost €.',
      many: '$count uruchomień, $cost €.',
      few: '$count uruchomienia, $cost €.',
      one: '$count uruchomienie, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days dni z rzędu.';
  }

  @override
  String get digestSwitch => 'Podsumowanie tygodnia';

  @override
  String get digestHint => 'W niedzielę wieczorem, co uruchomiłeś';

  @override
  String get updateTitle => 'Dostępna jest nowa wersja';

  @override
  String get updateBody =>
      'Ta wersja nie jest już najnowsza. Aktualizacja przynosi najnowsze poprawki i ulepszenia.';

  @override
  String updateVersion(String version) {
    return 'Wersja $version';
  }

  @override
  String get updateNow => 'Aktualizuj';

  @override
  String get updateLater => 'Później';

  @override
  String get tomorrowAverageLabel => 'Jutro średnio';

  @override
  String tomorrowPendingValue(String time) {
    return 'Po $time';
  }

  @override
  String get tomorrowPendingDetail => 'Gdy zostaną opublikowane ceny na jutro';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% taniej niż dziś';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% drożej niż dziś';
  }

  @override
  String get tomorrowLevel => 'Mniej więcej jak dziś';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Najtaniej: $period';
  }

  @override
  String get windowCostLabel => 'Kosztuje około';

  @override
  String get windowSavingLabel => 'Oszczędzasz około';

  @override
  String get windowSavingDetail => 'w porównaniu z najdroższym okresem';

  @override
  String get quietHoursTitle => 'Godziny ciszy';

  @override
  String get quietHoursHint =>
      'Alerty nadal przychodzą, bez dźwięku i wibracji';

  @override
  String get quietHoursFrom => 'Od';

  @override
  String get quietHoursUntil => 'Do';

  @override
  String get notificationShow => 'Pokaż';

  @override
  String startNowUntil(String end) {
    return 'Zacznij teraz, tanio do $end';
  }

  @override
  String get cheapestStillToCome => 'Najtańsza z pozostałych';

  @override
  String get pricesIncludeTax => 'Podane ceny zawierają podatek.';

  @override
  String get compareTaxNote =>
      'Ceny taryf zawierają podatek. Rynek hurtowy jest podany bez podatku.';

  @override
  String sameAsSourceToday(String source) {
    return 'Dziś te same ceny co $source';
  }
}

/// The translations for Polish, as used in Poland (`pl_PL`).
class AppLocalizationsPlPl extends AppLocalizationsPl {
  AppLocalizationsPlPl() : super('pl_PL');

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat.MMMEd(localeName);
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String dayWithTime(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat.jms(localeName);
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
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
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
  String get dayPrices => 'Ceny w ciągu dnia';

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
    return 'Około $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Szacunek przy założeniu około $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Oszczędza około $amount € wobec najdroższego przedziału';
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
      'Taryfa regulowana (PVPC) to cena płacona przez większość gospodarstw domowych. Rynek hurtowy to cena otrzymywana przez wytwórców. Waha się mocniej i może spaść poniżej zera przy dużej produkcji słonecznej.';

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
      'Matowi paski, żeby prześwitywało to, co za nimi. Wraca do pełnego krycia przy Ogranicz przezroczystość lub Zwiększ kontrast.';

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
  String get sectionAppearance => 'Wygląd';

  @override
  String get sectionNotifications => 'Powiadomienia';

  @override
  String get sectionPrivacy => 'Prywatność';

  @override
  String get sectionAbout => 'Informacje';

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
      'Jeśli się zgodzisz, liczymy, które ekrany są otwierane i jak często, powiązane z losowym identyfikatorem tej instalacji, nigdy z Tobą.';

  @override
  String get analyticsCrashes =>
      'Jeśli się zgodzisz, awaria aplikacji wyśle też raport z wersją aplikacji, językiem i serią cen, abyśmy mogli ją naprawić.';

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
  String get sectionSupport => 'Pomoc';

  @override
  String get rateApp => 'Oceń PowerBill';

  @override
  String get reportProblem => 'Zgłoś problem';

  @override
  String get reportEmailSubject => 'PowerBill: zgłoszenie problemu';

  @override
  String get reportEmailBody =>
      'Opisz, co się stało i czego oczekiwałeś zamiast tego.\n\n---\nPoniższe linie pomagają zidentyfikować wersję. Zostaw je, proszę.\n';

  @override
  String get reportEmailUnavailable =>
      'Na tym urządzeniu nie skonfigurowano żadnej aplikacji pocztowej.';

  @override
  String get discoverTitle => 'Co robi PowerBill';

  @override
  String get discoverSubtitle =>
      'Wszystko, co potrafi aplikacja, w jednym miejscu.';

  @override
  String get discoverEntry => 'Funkcje';

  @override
  String get discoverNowDetail =>
      'Cena w tej chwili i to, czy jest dziś niska, średnia czy wysoka.';

  @override
  String get discoverForecastDetail =>
      'Każda godzina doby na wykresie, z pełną listą poniżej.';

  @override
  String get discoverBestHoursDetail =>
      'Najtańsze okno na pralkę, zmywarkę lub suszarkę, i ile oszczędza.';

  @override
  String get discoverCompareDetail =>
      'Taryfa regulowana zestawiona z rynkiem hurtowym.';

  @override
  String get discoverHistoryDetail =>
      'Minione dni i miesiące, żeby zobaczyć, jak wypada dzisiaj.';

  @override
  String get discoverNotificationsDetail =>
      'Powiadomienia, gdy zaczyna się najtańsza godzina, gdy zaczyna się najlepszy przedział na długie pranie lub zanim cena mocno wzrośnie.';

  @override
  String get discoverWidgetDetail =>
      'Dzisiejsza cena na ekranie głównym, bez otwierania aplikacji.';

  @override
  String get discoverColorVisionDetail =>
      'Przebarwia progi cenowe dla ośmiu rodzajów widzenia barw i nigdy nie zostawia znaczenia samemu kolorowi.';

  @override
  String get discoverGlassDetail =>
      'Mleczne paski, przez które prześwitują ceny, na iOS.';

  @override
  String get discoverHapticsDetail =>
      'Przytrzymaj cenę, aby poczuć dzisiejszy poziom wystukany alfabetem Morse\'a.';

  @override
  String get bandHapticHint => 'Przytrzymaj, aby poczuć poziom';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band to $morse alfabetem Morse\'a';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Aktualna cena $price, $band jak na dziś';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'w średniej';

  @override
  String get a11yBandAbove => 'powyżej średniej';

  @override
  String get a11yChart =>
      'Wykres dzisiejszych cen godzina po godzinie. Przejrzyj listę poniżej dla każdej godziny.';

  @override
  String get a11yRefresh => 'Załaduj ponownie dzisiejsze ceny';

  @override
  String get bandHapticTitle => 'Poczuj cenę';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'najdroższa w ciągu dnia';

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

  @override
  String unitWithTax(String unit) {
    return '$unit (z VAT)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (bez VAT)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Dziś od $low do $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Teraz, $period';
  }

  @override
  String get pricesExcludeTax => 'Podane ceny nie zawierają podatku.';

  @override
  String get hapticTitle => 'Poczuć cenę?';

  @override
  String get hapticWhat =>
      'Przytrzymaj cenę na ekranie głównym, a PowerBill wystuka dzisiejszy poziom alfabetem Morse\'a, jedna litera, poniżej sekundy.';

  @override
  String get hapticWhy =>
      'Poziom niosą inaczej kolor, słowo i pasek, wszystko wymaga wzroku. To ta sama informacja dotykiem, do sprawdzenia już w drzwiach.';

  @override
  String get hapticEnable => 'Włącz';

  @override
  String get hapticSkip => 'Nie teraz';

  @override
  String get hapticSetting => 'Sygnał dotykowy ceny';

  @override
  String get alertCheapestHourTitle => 'Najtańsza godzina';

  @override
  String get alertCheapestHourBody => 'Zaczyna się najtańsza godzina dnia.';

  @override
  String get alertCheapestWindowTitle => 'Najlepszy przedział';

  @override
  String get alertCheapestWindowBody =>
      'Zaczyna się najlepszy czas na pralkę lub suszarkę.';

  @override
  String get alertPriceSpikeTitle => 'Cena zaraz wzrośnie';

  @override
  String get alertPriceSpikeBody =>
      'Cena mocno rośnie w ciągu najbliższej godziny.';

  @override
  String get alertBelowThresholdTitle => 'Poniżej twojej ceny';

  @override
  String get alertBelowThresholdBody =>
      'Cena spadła do ustawionej przez ciebie wartości.';

  @override
  String get alertThresholdDecrease => 'Obniż cenę';

  @override
  String get alertThresholdIncrease => 'Podnieś cenę';

  @override
  String get applianceAdd => 'Dodaj';

  @override
  String get applianceNewTitle => 'Dodaj urządzenie';

  @override
  String get applianceNameLabel => 'Nazwa';

  @override
  String get applianceWattsLabel => 'Waty';

  @override
  String applianceWattsRange(String min, String max) {
    return 'Od $min do $max W';
  }

  @override
  String get applianceRunLabel => 'Jak długo działa';

  @override
  String get applianceSave => 'Zapisz';

  @override
  String get widgetCheapestToday => 'Najtaniej dzisiaj';

  @override
  String get countdownStart => 'Śledź na ekranie blokady';

  @override
  String get countdownStop => 'Przestań śledzić';

  @override
  String get countdownWaiting => 'Tanie godziny nadchodzą';

  @override
  String get countdownRunning => 'Tanie godziny teraz';

  @override
  String get ranIt => 'Uruchomiłem';

  @override
  String get ranItDone => 'Zapisano';

  @override
  String get thisMonthTitle => 'W tym miesiącu';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uruchomienia',
      many: '$count uruchomień',
      few: '$count uruchomienia',
      one: '$count uruchomienie',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Kosztowały $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € mniej niż w najgorszych godzinach';
  }

  @override
  String get thisMonthBasis =>
      'W porównaniu z najdroższym oknem tej samej długości, każdego dnia';

  @override
  String get yourTariffTitle => 'Twoja taryfa';

  @override
  String get yourTariffInvite =>
      'Powiedz nam, ile płacisz, a porównamy to z PVPC.';

  @override
  String get yourTariffNotEnough => 'Za mało dni, aby porównać.';

  @override
  String get yourTariffAdd => 'Dodaj moją taryfę';

  @override
  String get yourTariffEdit => 'Edytuj';

  @override
  String yourTariffDearer(String gap) {
    return 'Twoja kosztuje $gap €/kWh więcej';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Twoja kosztuje $gap €/kWh mniej';
  }

  @override
  String get yourTariffLevel => 'Obie są na równi';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Twoja $mine, PVPC $market, za kWh bez podatku';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Przez $days dni, przy tym samym zużyciu w każdej godzinie';
  }

  @override
  String get yourTariffSheetTitle => 'Ile płacisz';

  @override
  String get yourTariffBanded => 'Trzy ceny według okresu';

  @override
  String get yourTariffBandedHint => 'Dla umowy 2.0TD';

  @override
  String get yourTariffFlat => 'Cena za kWh';

  @override
  String get yourTariffPunta => 'Szczyt (punta)';

  @override
  String get yourTariffLlano => 'Średnia (llano)';

  @override
  String get yourTariffValle => 'Dolina (valle)';

  @override
  String get yourTariffBeforeTax => 'Bez podatku';

  @override
  String get yourTariffForget => 'Zapomnij moją taryfę';

  @override
  String get chargeTitle => 'Ładowanie auta';

  @override
  String get chargeOpen => 'Zaplanuj ładowanie';

  @override
  String get chargeSubtitle =>
      'Najtańsze godziny przed twoim terminem, nawet jeśli nie są pod rząd.';

  @override
  String get chargeTarget => 'Potrzebna energia (kWh)';

  @override
  String get chargePower => 'Moc ładowarki (kW)';

  @override
  String get chargeReadyBy => 'Gotowe na';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Dostarcza $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return 'Średnio $price $unit';
  }

  @override
  String chargeShort(String energy) {
    return 'Brakuje $energy kWh do tego czasu';
  }

  @override
  String get sectionPrices => 'Ceny';

  @override
  String get seriesLabel => 'Seria PVPC';

  @override
  String get seriesMainland => 'Półwysep, Wyspy Kanaryjskie i Baleary';

  @override
  String get seriesMainlandHint =>
      'Jedna publikowana cena dla wszystkich trzech';

  @override
  String get seriesCeutaHint => 'Ma własną publikowaną cenę';

  @override
  String get generationTitle => 'Sieć dzisiaj';

  @override
  String generationRenewable(String share) {
    return '$share odnawialne';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams na kWh';
  }

  @override
  String get generationDaily =>
      'Dla całego dnia. Dane godzinowe nie są publikowane.';

  @override
  String get sharePlan => 'Udostępnij plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: od $from do $to, około $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Najtańsza godzina jutro';

  @override
  String get alertTomorrowHint => 'Wieczorem w dniu publikacji';

  @override
  String get digestTitle => 'Twój tydzień';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uruchomienia, $cost €.',
      many: '$count uruchomień, $cost €.',
      few: '$count uruchomienia, $cost €.',
      one: '$count uruchomienie, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days dni z rzędu.';
  }

  @override
  String get digestSwitch => 'Podsumowanie tygodnia';

  @override
  String get digestHint => 'W niedzielę wieczorem, co uruchomiłeś';

  @override
  String get updateTitle => 'Dostępna jest nowa wersja';

  @override
  String get updateBody =>
      'Ta wersja nie jest już najnowsza. Aktualizacja przynosi najnowsze poprawki i ulepszenia.';

  @override
  String updateVersion(String version) {
    return 'Wersja $version';
  }

  @override
  String get updateNow => 'Aktualizuj';

  @override
  String get updateLater => 'Później';

  @override
  String get tomorrowAverageLabel => 'Jutro średnio';

  @override
  String tomorrowPendingValue(String time) {
    return 'Po $time';
  }

  @override
  String get tomorrowPendingDetail => 'Gdy zostaną opublikowane ceny na jutro';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% taniej niż dziś';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% drożej niż dziś';
  }

  @override
  String get tomorrowLevel => 'Mniej więcej jak dziś';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Najtaniej: $period';
  }

  @override
  String get windowCostLabel => 'Kosztuje około';

  @override
  String get windowSavingLabel => 'Oszczędzasz około';

  @override
  String get windowSavingDetail => 'w porównaniu z najdroższym okresem';

  @override
  String get quietHoursTitle => 'Godziny ciszy';

  @override
  String get quietHoursHint =>
      'Alerty nadal przychodzą, bez dźwięku i wibracji';

  @override
  String get quietHoursFrom => 'Od';

  @override
  String get quietHoursUntil => 'Do';

  @override
  String get notificationShow => 'Pokaż';

  @override
  String startNowUntil(String end) {
    return 'Zacznij teraz, tanio do $end';
  }

  @override
  String get cheapestStillToCome => 'Najtańsza z pozostałych';

  @override
  String get pricesIncludeTax => 'Podane ceny zawierają podatek.';

  @override
  String get compareTaxNote =>
      'Ceny taryf zawierają podatek. Rynek hurtowy jest podany bez podatku.';

  @override
  String sameAsSourceToday(String source) {
    return 'Dziś te same ceny co $source';
  }
}
