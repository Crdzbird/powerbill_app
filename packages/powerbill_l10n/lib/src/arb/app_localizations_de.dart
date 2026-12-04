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
    return '$cost $currency (inkl. MwSt.)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (exkl. MwSt.)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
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
  String get dayPrices => 'Die Preise des Tages';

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
    return 'Etwa $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Schätzung, angenommen etwa $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Spart etwa $amount € gegenüber dem teuersten Zeitfenster';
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
      'Der regulierte Tarif (PVPC) ist das, was die meisten Haushalte zahlen. Der Großhandelsmarkt ist das, was Erzeuger erhalten. Er schwankt stärker und kann unter null fallen, wenn viel Solarstrom erzeugt wird.';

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
      'Mattiert die Leisten, sodass der Hintergrund durchscheint. Wird bei Transparenz reduzieren oder Kontrast erhöhen wieder deckend.';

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
  String get sectionAppearance => 'Darstellung';

  @override
  String get sectionNotifications => 'Benachrichtigungen';

  @override
  String get sectionPrivacy => 'Datenschutz';

  @override
  String get sectionAbout => 'Über';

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
      'Wenn du zustimmst, zählen wir, welche Bildschirme geöffnet werden und wie oft, verknüpft mit einer zufälligen Kennung dieser Installation, nie mit dir.';

  @override
  String get analyticsCrashes =>
      'Wenn du zustimmst, sendet ein Absturz auch einen Bericht mit App-Version, Sprache und Preisreihe, damit wir ihn beheben können.';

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
  String get rateApp => 'PowerBill bewerten';

  @override
  String get reportProblem => 'Problem melden';

  @override
  String get reportEmailSubject => 'PowerBill: Problemmeldung';

  @override
  String get reportEmailBody =>
      'Beschreibe, was passiert ist und was du stattdessen erwartet hast.\n\n---\nDie Zeilen unten helfen, den Build zu identifizieren. Bitte lass sie stehen.\n';

  @override
  String get reportEmailUnavailable =>
      'Auf diesem Gerät ist keine E-Mail-App eingerichtet.';

  @override
  String get discoverTitle => 'Was PowerBill kann';

  @override
  String get discoverSubtitle => 'Alles, was die App kann, an einer Stelle.';

  @override
  String get discoverEntry => 'Funktionen';

  @override
  String get discoverNowDetail =>
      'Der Preis gerade jetzt, und ob er für heute niedrig, mittel oder hoch ist.';

  @override
  String get discoverForecastDetail =>
      'Jede Stunde des Tages als Diagramm, mit der vollständigen Liste darunter.';

  @override
  String get discoverBestHoursDetail =>
      'Das günstigste Zeitfenster für Waschmaschine, Spülmaschine oder Trockner, und was es spart.';

  @override
  String get discoverCompareDetail =>
      'Der regulierte Tarif dem Großhandelsmarkt gegenübergestellt.';

  @override
  String get discoverHistoryDetail =>
      'Vergangene Tage und Monate, damit du siehst, wo heute steht.';

  @override
  String get discoverNotificationsDetail =>
      'Hinweise, wenn die günstigste Stunde beginnt, wenn der beste Zeitraum für einen langen Waschgang startet oder bevor der Preis stark steigt.';

  @override
  String get discoverWidgetDetail =>
      'Der heutige Preis auf dem Home-Bildschirm, ohne die App zu öffnen.';

  @override
  String get discoverColorVisionDetail =>
      'Färbt die Preisstufen für acht Arten des Farbsehens um und überlässt der Farbe nie allein die Bedeutung.';

  @override
  String get discoverGlassDetail =>
      'Milchige Leisten, durch die die Preise scheinen, unter iOS.';

  @override
  String get discoverHapticsDetail =>
      'Halte den Preis gedrückt, um die heutige Stufe in Morsezeichen zu spüren.';

  @override
  String get bandHapticHint => 'Gedrückt halten, um die Stufe zu spüren';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band ist $morse im Morsecode';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Aktueller Preis $price, $band für heute';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'im Schnitt';

  @override
  String get a11yBandAbove => 'über dem Schnitt';

  @override
  String get a11yChart =>
      'Diagramm der heutigen Preise Stunde für Stunde. Geh die Liste darunter für jede Stunde durch.';

  @override
  String get a11yRefresh => 'Heutige Preise neu laden';

  @override
  String get bandHapticTitle => 'Den Preis fühlen';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'der teuerste des Tages';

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

  @override
  String unitWithTax(String unit) {
    return '$unit (inkl. MwSt.)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (exkl. MwSt.)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Heute von $low bis $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Jetzt, $period';
  }

  @override
  String get pricesExcludeTax =>
      'Die angezeigten Preise verstehen sich ohne Steuern.';

  @override
  String get hapticTitle => 'Den Preis fühlen?';

  @override
  String get hapticWhat =>
      'Halte den Preis auf der Startseite gedrückt, und PowerBill klopft das heutige Niveau in Morsezeichen, ein kurzer Buchstabe, unter einer Sekunde.';

  @override
  String get hapticWhy =>
      'Das Niveau steht sonst in einer Farbe, einem Wort und einem Balken, alles fürs Auge. Dies ist dieselbe Information über den Tastsinn, prüfbar noch an der Tür.';

  @override
  String get hapticEnable => 'Einschalten';

  @override
  String get hapticSkip => 'Jetzt nicht';

  @override
  String get hapticSetting => 'Haptischer Preishinweis';

  @override
  String get alertCheapestHourTitle => 'Günstigste Stunde';

  @override
  String get alertCheapestHourBody =>
      'Die günstigste Stunde des Tages beginnt jetzt.';

  @override
  String get alertCheapestWindowTitle => 'Bester Zeitraum';

  @override
  String get alertCheapestWindowBody =>
      'Der beste Zeitraum für Waschmaschine oder Trockner beginnt jetzt.';

  @override
  String get alertPriceSpikeTitle => 'Preis steigt gleich';

  @override
  String get alertPriceSpikeBody =>
      'Der Preis steigt in der nächsten Stunde stark an.';

  @override
  String get alertBelowThresholdTitle => 'Unter deinem Preis';

  @override
  String get alertBelowThresholdBody =>
      'Der Preis ist auf den von dir festgelegten Wert gefallen.';

  @override
  String get alertThresholdDecrease => 'Preis senken';

  @override
  String get alertThresholdIncrease => 'Preis erhöhen';

  @override
  String get applianceAdd => 'Hinzufügen';

  @override
  String get applianceNewTitle => 'Gerät hinzufügen';

  @override
  String get applianceNameLabel => 'Name';

  @override
  String get applianceWattsLabel => 'Watt';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min bis $max W';
  }

  @override
  String get applianceRunLabel => 'Wie lange es läuft';

  @override
  String get applianceSave => 'Speichern';

  @override
  String get widgetCheapestToday => 'Heute am günstigsten';

  @override
  String get countdownStart => 'Auf dem Sperrbildschirm verfolgen';

  @override
  String get countdownStop => 'Nicht mehr verfolgen';

  @override
  String get countdownWaiting => 'Günstige Stunden kommen';

  @override
  String get countdownRunning => 'Günstige Stunden jetzt';

  @override
  String get ranIt => 'Habe ich laufen lassen';

  @override
  String get ranItDone => 'Erfasst';

  @override
  String get thisMonthTitle => 'Diesen Monat';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Läufe erfasst',
      one: '$count Lauf erfasst',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Sie kosteten $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € weniger als zu den teuersten Stunden';
  }

  @override
  String get thisMonthBasis =>
      'Gegenüber dem teuersten Zeitfenster gleicher Länge, pro Tag';

  @override
  String get yourTariffTitle => 'Dein Tarif';

  @override
  String get yourTariffInvite =>
      'Sag uns, was du zahlst, und wir vergleichen es mit PVPC.';

  @override
  String get yourTariffNotEnough => 'Noch nicht genug Tage zum Vergleichen.';

  @override
  String get yourTariffAdd => 'Meinen Tarif hinzufügen';

  @override
  String get yourTariffEdit => 'Bearbeiten';

  @override
  String yourTariffDearer(String gap) {
    return 'Deiner kostet $gap €/kWh mehr';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Deiner kostet $gap €/kWh weniger';
  }

  @override
  String get yourTariffLevel => 'Beide sind gleichauf';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Deiner $mine, PVPC $market, pro kWh ohne Steuern';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Über $days Tage, bei gleichem Verbrauch in jeder Stunde';
  }

  @override
  String get yourTariffSheetTitle => 'Was du zahlst';

  @override
  String get yourTariffBanded => 'Drei Preise nach Zeitfenster';

  @override
  String get yourTariffBandedHint => 'Für einen 2.0TD-Vertrag';

  @override
  String get yourTariffFlat => 'Preis pro kWh';

  @override
  String get yourTariffPunta => 'Spitze (punta)';

  @override
  String get yourTariffLlano => 'Mittel (llano)';

  @override
  String get yourTariffValle => 'Schwachlast (valle)';

  @override
  String get yourTariffBeforeTax => 'Ohne Steuern';

  @override
  String get yourTariffForget => 'Meinen Tarif vergessen';

  @override
  String get chargeTitle => 'Auto laden';

  @override
  String get chargeOpen => 'Ladevorgang planen';

  @override
  String get chargeSubtitle =>
      'Die günstigsten Stunden vor deiner Frist, auch wenn sie nicht aufeinanderfolgen.';

  @override
  String get chargeTarget => 'Benötigte Energie (kWh)';

  @override
  String get chargePower => 'Ladeleistung (kW)';

  @override
  String get chargeReadyBy => 'Fertig um';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes Min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Liefert $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit im Schnitt';
  }

  @override
  String chargeShort(String energy) {
    return '$energy kWh fehlen bis dahin';
  }

  @override
  String get sectionPrices => 'Preise';

  @override
  String get seriesLabel => 'PVPC-Reihe';

  @override
  String get seriesMainland => 'Festland, Kanaren und Balearen';

  @override
  String get seriesMainlandHint => 'Ein veröffentlichter Preis für alle drei';

  @override
  String get seriesCeutaHint => 'Hat einen eigenen veröffentlichten Preis';

  @override
  String get generationTitle => 'Das Netz heute';

  @override
  String generationRenewable(String share) {
    return '$share erneuerbar';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams pro kWh';
  }

  @override
  String get generationDaily =>
      'Für den ganzen Tag. Stundenwerte werden nicht veröffentlicht.';

  @override
  String get sharePlan => 'Plan teilen';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: $from bis $to, etwa $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Die günstigste Stunde morgen';

  @override
  String get alertTomorrowHint => 'Am Abend der Veröffentlichung';

  @override
  String get digestTitle => 'Deine Woche';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Läufe, $cost €.',
      one: '$count Lauf, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days Tage in Folge.';
  }

  @override
  String get digestSwitch => 'Wochenrückblick';

  @override
  String get digestHint => 'Sonntagabends, was du hast laufen lassen';

  @override
  String get updateTitle => 'Eine neue Version ist verfügbar';

  @override
  String get updateBody =>
      'Diese Version ist nicht mehr die neueste. Mit dem Update erhältst du die aktuellen Korrekturen und Verbesserungen.';

  @override
  String updateVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updateNow => 'Aktualisieren';

  @override
  String get updateLater => 'Später';

  @override
  String get tomorrowAverageLabel => 'Morgen im Schnitt';

  @override
  String tomorrowPendingValue(String time) {
    return 'Ab $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Sobald die Preise für morgen veröffentlicht sind';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % günstiger als heute';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % teurer als heute';
  }

  @override
  String get tomorrowLevel => 'Etwa wie heute';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Am günstigsten: $period';
  }

  @override
  String get windowCostLabel => 'Kostet etwa';

  @override
  String get windowSavingLabel => 'Spart etwa';

  @override
  String get windowSavingDetail => 'gegenüber dem teuersten Zeitraum';

  @override
  String get quietHoursTitle => 'Ruhezeiten';

  @override
  String get quietHoursHint =>
      'Hinweise kommen trotzdem an, ohne Ton und Vibration';

  @override
  String get quietHoursFrom => 'Von';

  @override
  String get quietHoursUntil => 'Bis';

  @override
  String get notificationShow => 'Anzeigen';

  @override
  String startNowUntil(String end) {
    return 'Jetzt starten, günstig bis $end';
  }

  @override
  String get cheapestStillToCome => 'Günstigster ab jetzt';

  @override
  String get pricesIncludeTax =>
      'Die angezeigten Preise verstehen sich inklusive Steuern.';

  @override
  String get compareTaxNote =>
      'Tarifpreise inklusive Steuern. Der Großhandelsmarkt wird ohne Steuern angezeigt.';

  @override
  String sameAsSourceToday(String source) {
    return 'Heute dieselben Preise wie $source';
  }
}

/// The translations for German, as used in Germany (`de_DE`).
class AppLocalizationsDeDe extends AppLocalizationsDe {
  AppLocalizationsDeDe() : super('de_DE');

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
    return '$cost $currency (inkl. MwSt.)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (exkl. MwSt.)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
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
  String get dayPrices => 'Die Preise des Tages';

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
    return 'Etwa $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Schätzung, angenommen etwa $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Spart etwa $amount € gegenüber dem teuersten Zeitfenster';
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
      'Der regulierte Tarif (PVPC) ist das, was die meisten Haushalte zahlen. Der Großhandelsmarkt ist das, was Erzeuger erhalten. Er schwankt stärker und kann unter null fallen, wenn viel Solarstrom erzeugt wird.';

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
      'Mattiert die Leisten, sodass der Hintergrund durchscheint. Wird bei Transparenz reduzieren oder Kontrast erhöhen wieder deckend.';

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
  String get sectionAppearance => 'Darstellung';

  @override
  String get sectionNotifications => 'Benachrichtigungen';

  @override
  String get sectionPrivacy => 'Datenschutz';

  @override
  String get sectionAbout => 'Über';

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
      'Wenn du zustimmst, zählen wir, welche Bildschirme geöffnet werden und wie oft, verknüpft mit einer zufälligen Kennung dieser Installation, nie mit dir.';

  @override
  String get analyticsCrashes =>
      'Wenn du zustimmst, sendet ein Absturz auch einen Bericht mit App-Version, Sprache und Preisreihe, damit wir ihn beheben können.';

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
  String get rateApp => 'PowerBill bewerten';

  @override
  String get reportProblem => 'Problem melden';

  @override
  String get reportEmailSubject => 'PowerBill: Problemmeldung';

  @override
  String get reportEmailBody =>
      'Beschreibe, was passiert ist und was du stattdessen erwartet hast.\n\n---\nDie Zeilen unten helfen, den Build zu identifizieren. Bitte lass sie stehen.\n';

  @override
  String get reportEmailUnavailable =>
      'Auf diesem Gerät ist keine E-Mail-App eingerichtet.';

  @override
  String get discoverTitle => 'Was PowerBill kann';

  @override
  String get discoverSubtitle => 'Alles, was die App kann, an einer Stelle.';

  @override
  String get discoverEntry => 'Funktionen';

  @override
  String get discoverNowDetail =>
      'Der Preis gerade jetzt, und ob er für heute niedrig, mittel oder hoch ist.';

  @override
  String get discoverForecastDetail =>
      'Jede Stunde des Tages als Diagramm, mit der vollständigen Liste darunter.';

  @override
  String get discoverBestHoursDetail =>
      'Das günstigste Zeitfenster für Waschmaschine, Spülmaschine oder Trockner, und was es spart.';

  @override
  String get discoverCompareDetail =>
      'Der regulierte Tarif dem Großhandelsmarkt gegenübergestellt.';

  @override
  String get discoverHistoryDetail =>
      'Vergangene Tage und Monate, damit du siehst, wo heute steht.';

  @override
  String get discoverNotificationsDetail =>
      'Hinweise, wenn die günstigste Stunde beginnt, wenn der beste Zeitraum für einen langen Waschgang startet oder bevor der Preis stark steigt.';

  @override
  String get discoverWidgetDetail =>
      'Der heutige Preis auf dem Home-Bildschirm, ohne die App zu öffnen.';

  @override
  String get discoverColorVisionDetail =>
      'Färbt die Preisstufen für acht Arten des Farbsehens um und überlässt der Farbe nie allein die Bedeutung.';

  @override
  String get discoverGlassDetail =>
      'Milchige Leisten, durch die die Preise scheinen, unter iOS.';

  @override
  String get discoverHapticsDetail =>
      'Halte den Preis gedrückt, um die heutige Stufe in Morsezeichen zu spüren.';

  @override
  String get bandHapticHint => 'Gedrückt halten, um die Stufe zu spüren';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band ist $morse im Morsecode';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Aktueller Preis $price, $band für heute';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'im Schnitt';

  @override
  String get a11yBandAbove => 'über dem Schnitt';

  @override
  String get a11yChart =>
      'Diagramm der heutigen Preise Stunde für Stunde. Geh die Liste darunter für jede Stunde durch.';

  @override
  String get a11yRefresh => 'Heutige Preise neu laden';

  @override
  String get bandHapticTitle => 'Den Preis fühlen';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'der teuerste des Tages';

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

  @override
  String unitWithTax(String unit) {
    return '$unit (inkl. MwSt.)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (exkl. MwSt.)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Heute von $low bis $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Jetzt, $period';
  }

  @override
  String get pricesExcludeTax =>
      'Die angezeigten Preise verstehen sich ohne Steuern.';

  @override
  String get hapticTitle => 'Den Preis fühlen?';

  @override
  String get hapticWhat =>
      'Halte den Preis auf der Startseite gedrückt, und PowerBill klopft das heutige Niveau in Morsezeichen, ein kurzer Buchstabe, unter einer Sekunde.';

  @override
  String get hapticWhy =>
      'Das Niveau steht sonst in einer Farbe, einem Wort und einem Balken, alles fürs Auge. Dies ist dieselbe Information über den Tastsinn, prüfbar noch an der Tür.';

  @override
  String get hapticEnable => 'Einschalten';

  @override
  String get hapticSkip => 'Jetzt nicht';

  @override
  String get hapticSetting => 'Haptischer Preishinweis';

  @override
  String get alertCheapestHourTitle => 'Günstigste Stunde';

  @override
  String get alertCheapestHourBody =>
      'Die günstigste Stunde des Tages beginnt jetzt.';

  @override
  String get alertCheapestWindowTitle => 'Bester Zeitraum';

  @override
  String get alertCheapestWindowBody =>
      'Der beste Zeitraum für Waschmaschine oder Trockner beginnt jetzt.';

  @override
  String get alertPriceSpikeTitle => 'Preis steigt gleich';

  @override
  String get alertPriceSpikeBody =>
      'Der Preis steigt in der nächsten Stunde stark an.';

  @override
  String get alertBelowThresholdTitle => 'Unter deinem Preis';

  @override
  String get alertBelowThresholdBody =>
      'Der Preis ist auf den von dir festgelegten Wert gefallen.';

  @override
  String get alertThresholdDecrease => 'Preis senken';

  @override
  String get alertThresholdIncrease => 'Preis erhöhen';

  @override
  String get applianceAdd => 'Hinzufügen';

  @override
  String get applianceNewTitle => 'Gerät hinzufügen';

  @override
  String get applianceNameLabel => 'Name';

  @override
  String get applianceWattsLabel => 'Watt';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min bis $max W';
  }

  @override
  String get applianceRunLabel => 'Wie lange es läuft';

  @override
  String get applianceSave => 'Speichern';

  @override
  String get widgetCheapestToday => 'Heute am günstigsten';

  @override
  String get countdownStart => 'Auf dem Sperrbildschirm verfolgen';

  @override
  String get countdownStop => 'Nicht mehr verfolgen';

  @override
  String get countdownWaiting => 'Günstige Stunden kommen';

  @override
  String get countdownRunning => 'Günstige Stunden jetzt';

  @override
  String get ranIt => 'Habe ich laufen lassen';

  @override
  String get ranItDone => 'Erfasst';

  @override
  String get thisMonthTitle => 'Diesen Monat';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Läufe erfasst',
      one: '$count Lauf erfasst',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Sie kosteten $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € weniger als zu den teuersten Stunden';
  }

  @override
  String get thisMonthBasis =>
      'Gegenüber dem teuersten Zeitfenster gleicher Länge, pro Tag';

  @override
  String get yourTariffTitle => 'Dein Tarif';

  @override
  String get yourTariffInvite =>
      'Sag uns, was du zahlst, und wir vergleichen es mit PVPC.';

  @override
  String get yourTariffNotEnough => 'Noch nicht genug Tage zum Vergleichen.';

  @override
  String get yourTariffAdd => 'Meinen Tarif hinzufügen';

  @override
  String get yourTariffEdit => 'Bearbeiten';

  @override
  String yourTariffDearer(String gap) {
    return 'Deiner kostet $gap €/kWh mehr';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Deiner kostet $gap €/kWh weniger';
  }

  @override
  String get yourTariffLevel => 'Beide sind gleichauf';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Deiner $mine, PVPC $market, pro kWh ohne Steuern';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Über $days Tage, bei gleichem Verbrauch in jeder Stunde';
  }

  @override
  String get yourTariffSheetTitle => 'Was du zahlst';

  @override
  String get yourTariffBanded => 'Drei Preise nach Zeitfenster';

  @override
  String get yourTariffBandedHint => 'Für einen 2.0TD-Vertrag';

  @override
  String get yourTariffFlat => 'Preis pro kWh';

  @override
  String get yourTariffPunta => 'Spitze (punta)';

  @override
  String get yourTariffLlano => 'Mittel (llano)';

  @override
  String get yourTariffValle => 'Schwachlast (valle)';

  @override
  String get yourTariffBeforeTax => 'Ohne Steuern';

  @override
  String get yourTariffForget => 'Meinen Tarif vergessen';

  @override
  String get chargeTitle => 'Auto laden';

  @override
  String get chargeOpen => 'Ladevorgang planen';

  @override
  String get chargeSubtitle =>
      'Die günstigsten Stunden vor deiner Frist, auch wenn sie nicht aufeinanderfolgen.';

  @override
  String get chargeTarget => 'Benötigte Energie (kWh)';

  @override
  String get chargePower => 'Ladeleistung (kW)';

  @override
  String get chargeReadyBy => 'Fertig um';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes Min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Liefert $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit im Schnitt';
  }

  @override
  String chargeShort(String energy) {
    return '$energy kWh fehlen bis dahin';
  }

  @override
  String get sectionPrices => 'Preise';

  @override
  String get seriesLabel => 'PVPC-Reihe';

  @override
  String get seriesMainland => 'Festland, Kanaren und Balearen';

  @override
  String get seriesMainlandHint => 'Ein veröffentlichter Preis für alle drei';

  @override
  String get seriesCeutaHint => 'Hat einen eigenen veröffentlichten Preis';

  @override
  String get generationTitle => 'Das Netz heute';

  @override
  String generationRenewable(String share) {
    return '$share erneuerbar';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams pro kWh';
  }

  @override
  String get generationDaily =>
      'Für den ganzen Tag. Stundenwerte werden nicht veröffentlicht.';

  @override
  String get sharePlan => 'Plan teilen';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: $from bis $to, etwa $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Die günstigste Stunde morgen';

  @override
  String get alertTomorrowHint => 'Am Abend der Veröffentlichung';

  @override
  String get digestTitle => 'Deine Woche';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Läufe, $cost €.',
      one: '$count Lauf, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days Tage in Folge.';
  }

  @override
  String get digestSwitch => 'Wochenrückblick';

  @override
  String get digestHint => 'Sonntagabends, was du hast laufen lassen';

  @override
  String get updateTitle => 'Eine neue Version ist verfügbar';

  @override
  String get updateBody =>
      'Diese Version ist nicht mehr die neueste. Mit dem Update erhältst du die aktuellen Korrekturen und Verbesserungen.';

  @override
  String updateVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updateNow => 'Aktualisieren';

  @override
  String get updateLater => 'Später';

  @override
  String get tomorrowAverageLabel => 'Morgen im Schnitt';

  @override
  String tomorrowPendingValue(String time) {
    return 'Ab $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Sobald die Preise für morgen veröffentlicht sind';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % günstiger als heute';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % teurer als heute';
  }

  @override
  String get tomorrowLevel => 'Etwa wie heute';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Am günstigsten: $period';
  }

  @override
  String get windowCostLabel => 'Kostet etwa';

  @override
  String get windowSavingLabel => 'Spart etwa';

  @override
  String get windowSavingDetail => 'gegenüber dem teuersten Zeitraum';

  @override
  String get quietHoursTitle => 'Ruhezeiten';

  @override
  String get quietHoursHint =>
      'Hinweise kommen trotzdem an, ohne Ton und Vibration';

  @override
  String get quietHoursFrom => 'Von';

  @override
  String get quietHoursUntil => 'Bis';

  @override
  String get notificationShow => 'Anzeigen';

  @override
  String startNowUntil(String end) {
    return 'Jetzt starten, günstig bis $end';
  }

  @override
  String get cheapestStillToCome => 'Günstigster ab jetzt';

  @override
  String get pricesIncludeTax =>
      'Die angezeigten Preise verstehen sich inklusive Steuern.';

  @override
  String get compareTaxNote =>
      'Tarifpreise inklusive Steuern. Der Großhandelsmarkt wird ohne Steuern angezeigt.';

  @override
  String sameAsSourceToday(String source) {
    return 'Heute dieselben Preise wie $source';
  }
}
