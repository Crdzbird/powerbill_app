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
  String get colorBlindness => 'Farbsehen';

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
  String get lowestFareNotification => 'Günstigste Stunde';

  @override
  String get descriptionLowestFareNotification =>
      'Wenn die günstigste Stunde des Tages beginnt.';

  @override
  String get aboveAvgNotification => 'Preis über dem Durchschnitt';

  @override
  String get descriptionAboveAvgNotification =>
      'Wenn der Preis über den Tagesdurchschnitt steigt.';

  @override
  String get notificationsUnavailable =>
      'Die Benachrichtigungseinstellungen konnten nicht erreicht werden. Sie werden beim nächsten Öffnen dieses Bildschirms erneut versucht.';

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
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Energieverbrauchsprognose';

  @override
  String get chronologicalPrice => 'Chronologischer Preis';

  @override
  String get history => 'Verlauf';

  @override
  String get historySubtitle =>
      'Vergangene Tage durchsehen. Tippen Sie auf einen Tag für die vollständige Aufschlüsselung.';

  @override
  String get monthAverage => 'Monatsdurchschnitt';

  @override
  String get cheapestDay => 'Günstigster Tag';

  @override
  String get dearestDay => 'Teuerster Tag';

  @override
  String get noHistoryForMonth =>
      'Für diesen Monat wurden keine Preise veröffentlicht.';

  @override
  String get previousMonth => 'Vorheriger Monat';

  @override
  String get nextMonth => 'Nächster Monat';

  @override
  String get todayBadge => 'Heute';

  @override
  String get cheaperLegend => 'Günstiger';

  @override
  String get dearerLegend => 'Teurer';

  @override
  String get bestHours => 'Beste Stunden';

  @override
  String get bestHoursSubtitle => 'Der günstigste Zeitpunkt dafür';

  @override
  String get compareSources => 'Vergleichen';

  @override
  String get compareSourcesSubtitle =>
      'Regulierter Tarif gegen Großhandelsmarkt';

  @override
  String get washingMachine => 'Waschmaschine';

  @override
  String get dishwasher => 'Spülmaschine';

  @override
  String get tumbleDryer => 'Wäschetrockner';

  @override
  String get waterHeater => 'Warmwasserbereiter';

  @override
  String get electricCar => 'Elektroauto';

  @override
  String recommendedSlot(String start) {
    return 'Start um $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start bis $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours Std.';
  }

  @override
  String estimatedCost(String cost) {
    return 'Etwa $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Schätzung, angenommen etwa $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Spart etwa $amount EUR gegenüber dem teuersten Zeitfenster';
  }

  @override
  String get otherGoodSlots => 'Andere gute Zeiten';

  @override
  String get tomorrowBadge => 'Morgen';

  @override
  String get paidToUse => 'Der Preis fällt in diesem Zeitfenster unter null';

  @override
  String get noWindowAvailable =>
      'Heute sind nicht mehr genügend Stunden veröffentlicht. Versuchen Sie ein kürzeres Programm oder schauen Sie wieder vorbei, sobald die Preise für morgen vorliegen.';

  @override
  String get noPricesYet =>
      'Noch keine Preise gespeichert. Stellen Sie eine Verbindung her und aktualisieren Sie.';

  @override
  String get averagePriceLabel => 'Durchschnitt';

  @override
  String get cheapestLabel => 'Günstigster';

  @override
  String get dearestLabel => 'Teuerster';

  @override
  String intervalsPublished(int count) {
    return '$count Intervalle';
  }

  @override
  String get regulatedTariff => 'Reguliert';

  @override
  String get wholesaleMarket => 'Großhandel';

  @override
  String get defaultSourceBadge => 'Standard';

  @override
  String get noDataPublished => 'Für diesen Tag wurde nichts veröffentlicht';

  @override
  String get compareExplainer =>
      'Der regulierte Tarif (PVPC) ist das, was die meisten Haushalte zahlen. Der Großhandelsmarkt ist das, was Erzeuger erhalten – er schwankt stärker und kann unter null fallen, wenn viel Solarstrom erzeugt wird.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get badRequest => 'Diese Anfrage war ungültig.';

  @override
  String get somethingWentWrong => 'Der Preisdienst war nicht erreichbar.';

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

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Mattiert Leisten und Blätter, sodass der Hintergrund durchscheint. Wird bei Transparenz reduzieren oder Kontrast erhöhen wieder deckend.';

  @override
  String get bandCheap => 'Günstig';

  @override
  String get bandAverage => 'Mittel';

  @override
  String get bandAbove => 'Teuer';

  @override
  String get bandTop => 'Spitze';

  @override
  String get widgetNoData => 'Noch keine Preise';

  @override
  String get windowNotification => 'Günstigstes Zeitfenster';

  @override
  String get descriptionWindowNotification =>
      'Wenn der günstigste Dreistundenblock bevorsteht.';

  @override
  String get freeNotification => 'Fast umsonst';

  @override
  String get descriptionFreeNotification =>
      'Wenn der Strom auf einen Cent je kWh oder weniger fällt.';

  @override
  String get unusualNotification => 'Ungewöhnlicher Tag';

  @override
  String get descriptionUnusualNotification =>
      'Wenn der Tag stark von den letzten dreißig abweicht.';

  @override
  String get spikeNotification => 'Preis steigt gleich';

  @override
  String get descriptionSpikeNotification =>
      'Wenn die nächste Stunde doppelt so viel kostet.';

  @override
  String get sectionAppearance => 'Darstellung';

  @override
  String get sectionNotifications => 'Benachrichtigungen';

  @override
  String get sectionPrivacy => 'Datenschutz';

  @override
  String get sectionAbout => 'Über';

  @override
  String get materialStandard => 'Standard';

  @override
  String get sectionMaterial => 'Material';

  @override
  String get nowLabel => 'Jetzt';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get privacyPolicyUnavailable =>
      'Die Datenschutzerklärung konnte nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get analyticsTitle => 'PowerBill verbessern helfen?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill hat keine Konten. Wir erfassen niemals deinen Namen, deine E-Mail-Adresse oder deinen Standort.';

  @override
  String get analyticsWhat =>
      'Wenn du zustimmst, zählen wir, welche Bildschirme geöffnet werden und wie oft — verknüpft mit einer zufälligen Kennung dieser Installation, nie mit dir.';

  @override
  String get analyticsWhy =>
      'Das zeigt uns, welche Teile der App sich zu verbessern lohnen. Nichts davon wird geteilt oder verkauft, und du kannst es jederzeit in den Einstellungen ändern.';

  @override
  String get analyticsAllow => 'Erlauben';

  @override
  String get analyticsDecline => 'Nein, danke';

  @override
  String get termsOfService => 'Nutzungsbedingungen';

  @override
  String get addWidget => 'Home-Bildschirm-Widget';

  @override
  String get addWidgetAction => 'Hinzufügen';

  @override
  String get addWidgetIosSteps =>
      'iOS erlaubt einer App nicht, ihr eigenes Widget hinzuzufügen. Halte den Home-Bildschirm gedrückt, tippe auf Bearbeiten, dann auf Widget hinzufügen, und wähle PowerBill.';

  @override
  String get gotIt => 'Verstanden';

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
  String get romania => 'Rumänien';

  @override
  String get saudiArabia => 'Saudi-Arabien';

  @override
  String costRenderedWithTax(String price) {
    return '$price (inkl. MwSt.)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (exkl. MwSt.)';
  }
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
  String get colorBlindness => 'Farbsehen';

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
  String get lowestFareNotification => 'Günstigste Stunde';

  @override
  String get descriptionLowestFareNotification =>
      'Wenn die günstigste Stunde des Tages beginnt.';

  @override
  String get aboveAvgNotification => 'Preis über dem Durchschnitt';

  @override
  String get descriptionAboveAvgNotification =>
      'Wenn der Preis über den Tagesdurchschnitt steigt.';

  @override
  String get notificationsUnavailable =>
      'Die Benachrichtigungseinstellungen konnten nicht erreicht werden. Sie werden beim nächsten Öffnen dieses Bildschirms erneut versucht.';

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
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Energieverbrauchsprognose';

  @override
  String get chronologicalPrice => 'Chronologischer Preis';

  @override
  String get history => 'Verlauf';

  @override
  String get historySubtitle =>
      'Vergangene Tage durchsehen. Tippen Sie auf einen Tag für die vollständige Aufschlüsselung.';

  @override
  String get monthAverage => 'Monatsdurchschnitt';

  @override
  String get cheapestDay => 'Günstigster Tag';

  @override
  String get dearestDay => 'Teuerster Tag';

  @override
  String get noHistoryForMonth =>
      'Für diesen Monat wurden keine Preise veröffentlicht.';

  @override
  String get previousMonth => 'Vorheriger Monat';

  @override
  String get nextMonth => 'Nächster Monat';

  @override
  String get todayBadge => 'Heute';

  @override
  String get cheaperLegend => 'Günstiger';

  @override
  String get dearerLegend => 'Teurer';

  @override
  String get bestHours => 'Beste Stunden';

  @override
  String get bestHoursSubtitle => 'Der günstigste Zeitpunkt dafür';

  @override
  String get compareSources => 'Vergleichen';

  @override
  String get compareSourcesSubtitle =>
      'Regulierter Tarif gegen Großhandelsmarkt';

  @override
  String get washingMachine => 'Waschmaschine';

  @override
  String get dishwasher => 'Spülmaschine';

  @override
  String get tumbleDryer => 'Wäschetrockner';

  @override
  String get waterHeater => 'Warmwasserbereiter';

  @override
  String get electricCar => 'Elektroauto';

  @override
  String recommendedSlot(String start) {
    return 'Start um $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start bis $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours Std.';
  }

  @override
  String estimatedCost(String cost) {
    return 'Etwa $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Schätzung, angenommen etwa $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Spart etwa $amount EUR gegenüber dem teuersten Zeitfenster';
  }

  @override
  String get otherGoodSlots => 'Andere gute Zeiten';

  @override
  String get tomorrowBadge => 'Morgen';

  @override
  String get paidToUse => 'Der Preis fällt in diesem Zeitfenster unter null';

  @override
  String get noWindowAvailable =>
      'Heute sind nicht mehr genügend Stunden veröffentlicht. Versuchen Sie ein kürzeres Programm oder schauen Sie wieder vorbei, sobald die Preise für morgen vorliegen.';

  @override
  String get noPricesYet =>
      'Noch keine Preise gespeichert. Stellen Sie eine Verbindung her und aktualisieren Sie.';

  @override
  String get averagePriceLabel => 'Durchschnitt';

  @override
  String get cheapestLabel => 'Günstigster';

  @override
  String get dearestLabel => 'Teuerster';

  @override
  String intervalsPublished(int count) {
    return '$count Intervalle';
  }

  @override
  String get regulatedTariff => 'Reguliert';

  @override
  String get wholesaleMarket => 'Großhandel';

  @override
  String get defaultSourceBadge => 'Standard';

  @override
  String get noDataPublished => 'Für diesen Tag wurde nichts veröffentlicht';

  @override
  String get compareExplainer =>
      'Der regulierte Tarif (PVPC) ist das, was die meisten Haushalte zahlen. Der Großhandelsmarkt ist das, was Erzeuger erhalten – er schwankt stärker und kann unter null fallen, wenn viel Solarstrom erzeugt wird.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get badRequest => 'Diese Anfrage war ungültig.';

  @override
  String get somethingWentWrong => 'Der Preisdienst war nicht erreichbar.';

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

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Mattiert Leisten und Blätter, sodass der Hintergrund durchscheint. Wird bei Transparenz reduzieren oder Kontrast erhöhen wieder deckend.';

  @override
  String get bandCheap => 'Günstig';

  @override
  String get bandAverage => 'Mittel';

  @override
  String get bandAbove => 'Teuer';

  @override
  String get bandTop => 'Spitze';

  @override
  String get widgetNoData => 'Noch keine Preise';

  @override
  String get windowNotification => 'Günstigstes Zeitfenster';

  @override
  String get descriptionWindowNotification =>
      'Wenn der günstigste Dreistundenblock bevorsteht.';

  @override
  String get freeNotification => 'Fast umsonst';

  @override
  String get descriptionFreeNotification =>
      'Wenn der Strom auf einen Cent je kWh oder weniger fällt.';

  @override
  String get unusualNotification => 'Ungewöhnlicher Tag';

  @override
  String get descriptionUnusualNotification =>
      'Wenn der Tag stark von den letzten dreißig abweicht.';

  @override
  String get spikeNotification => 'Preis steigt gleich';

  @override
  String get descriptionSpikeNotification =>
      'Wenn die nächste Stunde doppelt so viel kostet.';

  @override
  String get sectionAppearance => 'Darstellung';

  @override
  String get sectionNotifications => 'Benachrichtigungen';

  @override
  String get sectionPrivacy => 'Datenschutz';

  @override
  String get sectionAbout => 'Über';

  @override
  String get materialStandard => 'Standard';

  @override
  String get sectionMaterial => 'Material';

  @override
  String get nowLabel => 'Jetzt';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get privacyPolicyUnavailable =>
      'Die Datenschutzerklärung konnte nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get analyticsTitle => 'PowerBill verbessern helfen?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill hat keine Konten. Wir erfassen niemals deinen Namen, deine E-Mail-Adresse oder deinen Standort.';

  @override
  String get analyticsWhat =>
      'Wenn du zustimmst, zählen wir, welche Bildschirme geöffnet werden und wie oft — verknüpft mit einer zufälligen Kennung dieser Installation, nie mit dir.';

  @override
  String get analyticsWhy =>
      'Das zeigt uns, welche Teile der App sich zu verbessern lohnen. Nichts davon wird geteilt oder verkauft, und du kannst es jederzeit in den Einstellungen ändern.';

  @override
  String get analyticsAllow => 'Erlauben';

  @override
  String get analyticsDecline => 'Nein, danke';

  @override
  String get termsOfService => 'Nutzungsbedingungen';

  @override
  String get addWidget => 'Home-Bildschirm-Widget';

  @override
  String get addWidgetAction => 'Hinzufügen';

  @override
  String get addWidgetIosSteps =>
      'iOS erlaubt einer App nicht, ihr eigenes Widget hinzuzufügen. Halte den Home-Bildschirm gedrückt, tippe auf Bearbeiten, dann auf Widget hinzufügen, und wähle PowerBill.';

  @override
  String get gotIt => 'Verstanden';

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
  String get romania => 'Rumänien';

  @override
  String get saudiArabia => 'Saudi-Arabien';

  @override
  String costRenderedWithTax(String price) {
    return '$price (inkl. MwSt.)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (exkl. MwSt.)';
  }
}
