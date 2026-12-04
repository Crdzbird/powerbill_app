// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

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
    return '$cost $currency (incl. btw)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. btw)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'van $fromString tot $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Instellingen';

  @override
  String get openSourceLicenses => 'Opensourcelicenties';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Alle rechten voorbehouden.';

  @override
  String get detailBrief =>
      'PowerBill is een krachtig hulpmiddel om je energieverbruik te beheren en te analyseren. Het geeft gedetailleerd inzicht in je verbruikspatronen, zodat je weloverwogen keuzes kunt maken.';

  @override
  String get language => 'Taal';

  @override
  String get ukrainian => 'Oekraïne';

  @override
  String get polish => 'Polen';

  @override
  String get unitedKingdom => 'Verenigd Koninkrijk';

  @override
  String get valencian => 'Valenciaans';

  @override
  String get catalan => 'Catalaans';

  @override
  String get asturian => 'Asturisch';

  @override
  String get basque => 'Baskisch';

  @override
  String get galician => 'Galicisch';

  @override
  String get usa => 'VS';

  @override
  String get italy => 'Italië';

  @override
  String get spain => 'Spanje';

  @override
  String get germany => 'Duitsland';

  @override
  String get france => 'Frankrijk';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rusland';

  @override
  String get japan => 'Japan';

  @override
  String get china => 'China';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brazilië';

  @override
  String get mexico => 'Mexico';

  @override
  String get argentina => 'Argentinië';

  @override
  String get chile => 'Chili';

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
  String get haiti => 'Haïti';

  @override
  String get jamaica => 'Jamaica';

  @override
  String get bahamas => 'Bahama\'s';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. & Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Zweden';

  @override
  String get norway => 'Noorwegen';

  @override
  String get denmark => 'Denemarken';

  @override
  String get finland => 'Finland';

  @override
  String get iceland => 'IJsland';

  @override
  String get turkey => 'Turkije';

  @override
  String get belgium => 'België';

  @override
  String get switzerland => 'Zwitserland';

  @override
  String get poland => 'Polen';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thailand';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Zuid-Korea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesië';

  @override
  String get netherlands => 'Nederland';

  @override
  String get changeLanguage => 'Taal wijzigen';

  @override
  String get selectLanguage => 'Kies een taal';

  @override
  String get theme => 'Thema';

  @override
  String get changeTheme => 'Thema wijzigen';

  @override
  String get selectTheme => 'Kies een thema';

  @override
  String get font => 'Lettertype';

  @override
  String get changeFont => 'Lettertype wijzigen';

  @override
  String get selectFont => 'Kies een lettertype';

  @override
  String get colorBlindness => 'Kleurenzien';

  @override
  String get selectColorBlindness => 'Kies een modus voor kleurenblindheid';

  @override
  String get changeColorBlindness => 'Modus voor kleurenblindheid wijzigen';

  @override
  String get color => 'Kleur';

  @override
  String get changeColor => 'Kleur wijzigen';

  @override
  String get selectColor => 'Kies een kleur';

  @override
  String get none => 'Geen';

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
      'De meldingsinstellingen waren niet bereikbaar. Het wordt opnieuw geprobeerd wanneer je dit scherm weer opent.';

  @override
  String get peakTime => 'Piekuur';

  @override
  String get detailPeakTime => 'De kosten liggen boven het gemiddelde.';

  @override
  String get gdpr => 'AVG';

  @override
  String get dataCollection => 'Gegevensverzameling en -gebruik';

  @override
  String get accept => 'Accepteren';

  @override
  String get decline => 'Weigeren';

  @override
  String get update => 'Bijwerken';

  @override
  String get dayPrices => 'De prijzen van vandaag';

  @override
  String get chronologicalPrice => 'Prijs in de tijd';

  @override
  String get history => 'Geschiedenis';

  @override
  String get historySubtitle =>
      'Blader door eerdere dagen. Tik op een dag voor het volledige overzicht.';

  @override
  String get monthAverage => 'Maandgemiddelde';

  @override
  String get cheapestDay => 'Goedkoopste dag';

  @override
  String get dearestDay => 'Duurste dag';

  @override
  String get noHistoryForMonth => 'Geen prijzen gepubliceerd voor deze maand.';

  @override
  String get previousMonth => 'Vorige maand';

  @override
  String get nextMonth => 'Volgende maand';

  @override
  String get todayBadge => 'Vandaag';

  @override
  String get cheaperLegend => 'Goedkoper';

  @override
  String get dearerLegend => 'Duurder';

  @override
  String get bestHours => 'Beste uren';

  @override
  String get bestHoursSubtitle => 'Het goedkoopste moment om hem aan te zetten';

  @override
  String get compareSources => 'Vergelijken';

  @override
  String get compareSourcesSubtitle =>
      'Gereguleerd tarief tegenover groothandelsmarkt';

  @override
  String get washingMachine => 'Wasmachine';

  @override
  String get dishwasher => 'Vaatwasser';

  @override
  String get tumbleDryer => 'Droger';

  @override
  String get waterHeater => 'Boiler';

  @override
  String get electricCar => 'Elektrische auto';

  @override
  String recommendedSlot(String start) {
    return 'Start om $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start tot $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours u';
  }

  @override
  String estimatedCost(String cost) {
    return 'Ongeveer € $cost';
  }

  @override
  String assumesPower(String watts) {
    return 'Schatting, uitgaande van ongeveer $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Bespaart ongeveer € $amount ten opzichte van het duurste blok';
  }

  @override
  String get otherGoodSlots => 'Andere goede momenten';

  @override
  String get tomorrowBadge => 'Morgen';

  @override
  String get paidToUse => 'De prijs wordt negatief in dit blok';

  @override
  String get noWindowAvailable =>
      'Er zijn vandaag niet genoeg gepubliceerde uren meer hiervoor. Probeer een kortere belasting, of kijk opnieuw zodra de prijzen van morgen er zijn.';

  @override
  String get noPricesYet =>
      'Nog geen prijzen opgeslagen. Maak opnieuw verbinding en vernieuw.';

  @override
  String get averagePriceLabel => 'Gemiddeld';

  @override
  String get cheapestLabel => 'Goedkoopst';

  @override
  String get dearestLabel => 'Duurst';

  @override
  String intervalsPublished(int count) {
    return '$count intervallen';
  }

  @override
  String get regulatedTariff => 'Gereguleerd';

  @override
  String get wholesaleMarket => 'Groothandel';

  @override
  String get defaultSourceBadge => 'Standaard';

  @override
  String get noDataPublished => 'Niets gepubliceerd voor deze dag';

  @override
  String get compareExplainer =>
      'Het gereguleerde tarief (PVPC) is wat de meeste huishoudens betalen. De groothandelsmarkt is wat producenten krijgen. Die schommelt meer en kan onder nul zakken als er veel zonnestroom is.';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get badRequest => 'Dat verzoek was niet geldig.';

  @override
  String get somethingWentWrong => 'De prijsdienst was niet bereikbaar.';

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
  String get light => 'Licht';

  @override
  String get dark => 'Donker';

  @override
  String get system => 'Systeem';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Maakt de balken mat, zodat je ziet wat erachter zit. Valt terug op effen bij Verminder transparantie of Verhoog contrast.';

  @override
  String get bandCheap => 'Laag';

  @override
  String get bandAverage => 'Gemiddeld';

  @override
  String get bandAbove => 'Hoog';

  @override
  String get bandTop => 'Piek';

  @override
  String get widgetNoData => 'Nog geen prijzen';

  @override
  String get sectionAppearance => 'Weergave';

  @override
  String get sectionNotifications => 'Meldingen';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get sectionAbout => 'Over';

  @override
  String get nowLabel => 'Nu';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get privacyPolicyUnavailable =>
      'Het privacybeleid kon niet worden geladen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get analyticsTitle => 'PowerBill helpen verbeteren?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill heeft geen accounts. We verzamelen nooit je naam, e-mailadres of locatie.';

  @override
  String get analyticsWhat =>
      'Als je het toestaat, tellen we welke schermen worden geopend en hoe vaak, gekoppeld aan een willekeurige ID voor deze installatie, nooit aan jou.';

  @override
  String get analyticsCrashes =>
      'Als je het toestaat, stuurt een crash ook een rapport met de appversie, de taal en de prijsreeks, zodat we het kunnen oplossen.';

  @override
  String get analyticsWhy =>
      'Zo weten we welke delen van de app het verbeteren waard zijn. Niets wat je hier doet wordt gedeeld of verkocht, en je kunt je keuze altijd wijzigen in Instellingen.';

  @override
  String get analyticsAllow => 'Toestaan';

  @override
  String get analyticsDecline => 'Nee, bedankt';

  @override
  String get termsOfService => 'Servicevoorwaarden';

  @override
  String get addWidget => 'Widget op beginscherm';

  @override
  String get addWidgetAction => 'Toevoegen';

  @override
  String get addWidgetIosSteps =>
      'iOS laat een app niet zelf een widget toevoegen. Houd het beginscherm ingedrukt, tik op Wijzig, dan op Voeg widget toe, en kies PowerBill.';

  @override
  String get gotIt => 'Begrepen';

  @override
  String get sectionSupport => 'Ondersteuning';

  @override
  String get rateApp => 'Beoordeel PowerBill';

  @override
  String get reportProblem => 'Een probleem melden';

  @override
  String get reportEmailSubject => 'PowerBill: probleemmelding';

  @override
  String get reportEmailBody =>
      'Beschrijf wat er gebeurde, en wat je in plaats daarvan verwachtte.\n\n---\nDe regels hieronder helpen de versie te herkennen. Laat ze alsjeblieft staan.\n';

  @override
  String get reportEmailUnavailable =>
      'Er is geen e-mailapp ingesteld op dit apparaat.';

  @override
  String get discoverTitle => 'Wat PowerBill doet';

  @override
  String get discoverSubtitle => 'Alles wat de app kan, op één plek.';

  @override
  String get discoverEntry => 'Functies';

  @override
  String get discoverNowDetail =>
      'De prijs van dit moment, en of die voor vandaag goedkoop, gemiddeld of duur is.';

  @override
  String get discoverForecastDetail =>
      'Elk uur van de dag in een grafiek, met de volledige lijst eronder.';

  @override
  String get discoverBestHoursDetail =>
      'Het goedkoopste blok om de wasmachine, vaatwasser of droger te laten draaien, en wat dat bespaart.';

  @override
  String get discoverCompareDetail =>
      'Het gereguleerde tarief naast de groothandelsmarkt.';

  @override
  String get discoverHistoryDetail =>
      'Eerdere dagen en maanden, zodat je ziet hoe vandaag zich verhoudt.';

  @override
  String get discoverNotificationsDetail =>
      'Krijg een melding als het goedkoopste uur begint, als het beste blok voor een lange belasting start, of voordat de prijs flink stijgt.';

  @override
  String get discoverWidgetDetail =>
      'De prijs van vandaag op je beginscherm, zonder de app te openen.';

  @override
  String get discoverColorVisionDetail =>
      'Kleurt de prijsbanden opnieuw voor acht soorten kleurenzien, en laat de betekenis nooit alleen van kleur afhangen.';

  @override
  String get discoverGlassDetail =>
      'Matte balken waar de prijzen doorheen schijnen, op iOS.';

  @override
  String get discoverHapticsDetail =>
      'Houd de prijs ingedrukt om de band van vandaag in morse te voelen.';

  @override
  String get bandHapticHint => 'Houd ingedrukt om de band te voelen';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band is $morse in morse';
  }

  @override
  String get bandCheapLetter => 'L';

  @override
  String get bandAverageLetter => 'G';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Huidige prijs $price, $band voor vandaag';
  }

  @override
  String get a11yBandCheap => 'goedkoop';

  @override
  String get a11yBandAverage => 'gemiddeld';

  @override
  String get a11yBandAbove => 'boven gemiddeld';

  @override
  String get a11yChart =>
      'Grafiek van de prijzen van vandaag per uur. Veeg door de lijst hieronder voor elk uur.';

  @override
  String get a11yRefresh => 'Prijzen van vandaag opnieuw laden';

  @override
  String get bandHapticTitle => 'Voel de prijs';

  @override
  String get bandTopLetter => 'P';

  @override
  String get a11yBandTop => 'het duurste van de dag';

  @override
  String get romania => 'Roemenië';

  @override
  String get saudiArabia => 'Saudi-Arabië';

  @override
  String costRenderedWithTax(String price) {
    return '$price (incl. btw)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (excl. btw)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (incl. btw)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (excl. btw)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Vandaag loopt van $low tot $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Nu, $period';
  }

  @override
  String get pricesExcludeTax => 'De getoonde prijzen zijn exclusief btw.';

  @override
  String get hapticTitle => 'De prijs voelen?';

  @override
  String get hapticWhat =>
      'Houd de prijs op het dashboard ingedrukt en PowerBill tikt het niveau van vandaag in morse: één korte letter, in minder dan een seconde.';

  @override
  String get hapticWhy =>
      'Anders zit het niveau in een kleur, een woord en een balk, en die vragen allemaal om je ogen. Dit is hetzelfde gegeven via aanraking, zodat je het onderweg naar de deur kunt checken.';

  @override
  String get hapticEnable => 'Aanzetten';

  @override
  String get hapticSkip => 'Niet nu';

  @override
  String get hapticSetting => 'Haptisch prijssignaal';

  @override
  String get alertCheapestHourTitle => 'Goedkoopste uur';

  @override
  String get alertCheapestHourBody =>
      'Het goedkoopste uur van de dag begint nu.';

  @override
  String get alertCheapestWindowTitle => 'Goedkoopste blok';

  @override
  String get alertCheapestWindowBody =>
      'Het beste blok voor een wasmachine of droger begint nu.';

  @override
  String get alertPriceSpikeTitle => 'Prijs gaat stijgen';

  @override
  String get alertPriceSpikeBody => 'De prijs stijgt flink in het komende uur.';

  @override
  String get alertBelowThresholdTitle => 'Onder jouw prijs';

  @override
  String get alertBelowThresholdBody =>
      'De prijs is gedaald tot het bedrag dat je hebt ingesteld.';

  @override
  String get alertThresholdDecrease => 'Prijs verlagen';

  @override
  String get alertThresholdIncrease => 'Prijs verhogen';

  @override
  String get applianceAdd => 'Toevoegen';

  @override
  String get applianceNewTitle => 'Apparaat toevoegen';

  @override
  String get applianceNameLabel => 'Naam';

  @override
  String get applianceWattsLabel => 'Watt';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min tot $max W';
  }

  @override
  String get applianceRunLabel => 'Hoe lang het draait';

  @override
  String get applianceSave => 'Opslaan';

  @override
  String get widgetCheapestToday => 'Goedkoopst vandaag';

  @override
  String get countdownStart => 'Volgen op toegangsscherm';

  @override
  String get countdownStop => 'Stoppen met volgen';

  @override
  String get countdownWaiting => 'Goedkope uren komen eraan';

  @override
  String get countdownRunning => 'Nu goedkope uren';

  @override
  String get ranIt => 'Aangezet';

  @override
  String get ranItDone => 'Vastgelegd';

  @override
  String get thisMonthTitle => 'Deze maand';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer vastgelegd',
      one: '$count keer vastgelegd',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Samen € $cost';
  }

  @override
  String thisMonthSaved(String saved) {
    return '€ $saved minder dan in de duurste uren';
  }

  @override
  String get thisMonthBasis =>
      'Ten opzichte van het duurste blok van dezelfde lengte, per dag';

  @override
  String get yourTariffTitle => 'Jouw tarief';

  @override
  String get yourTariffInvite =>
      'Vertel de app wat je betaalt, dan vergelijkt hij het met PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Nog niet genoeg dagen opgeslagen om te vergelijken.';

  @override
  String get yourTariffAdd => 'Mijn tarief toevoegen';

  @override
  String get yourTariffEdit => 'Bewerken';

  @override
  String yourTariffDearer(String gap) {
    return 'Het jouwe kost $gap €/kWh meer';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Het jouwe kost $gap €/kWh minder';
  }

  @override
  String get yourTariffLevel => 'Ze zijn gelijk';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Jij $mine, PVPC $market, per kWh excl. btw';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Over $days dagen, uitgaande van hetzelfde verbruik elk uur';
  }

  @override
  String get yourTariffSheetTitle => 'Wat je betaalt';

  @override
  String get yourTariffBanded => 'Drie prijzen per periode';

  @override
  String get yourTariffBandedHint => 'Voor een 2.0TD-contract';

  @override
  String get yourTariffFlat => 'Prijs per kWh';

  @override
  String get yourTariffPunta => 'Piek (punta)';

  @override
  String get yourTariffLlano => 'Normaal (llano)';

  @override
  String get yourTariffValle => 'Dal (valle)';

  @override
  String get yourTariffBeforeTax => 'Excl. btw';

  @override
  String get yourTariffForget => 'Mijn tarief vergeten';

  @override
  String get chargeTitle => 'De auto laden';

  @override
  String get chargeOpen => 'Laadsessie plannen';

  @override
  String get chargeSubtitle =>
      'De goedkoopste uren voor je deadline, ook als ze niet aaneengesloten zijn.';

  @override
  String get chargeTarget => 'Benodigde energie (kWh)';

  @override
  String get chargePower => 'Laadvermogen (kW)';

  @override
  String get chargeReadyBy => 'Klaar om';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Levert $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return 'Gemiddeld $price $unit';
  }

  @override
  String chargeShort(String energy) {
    return 'Dan nog $energy kWh tekort';
  }

  @override
  String get sectionPrices => 'Prijzen';

  @override
  String get seriesLabel => 'PVPC-reeks';

  @override
  String get seriesMainland => 'Schiereiland, Canarische en Balearen';

  @override
  String get seriesMainlandHint => 'Eén gepubliceerde prijs voor alle drie';

  @override
  String get seriesCeutaHint => 'Een eigen gepubliceerde prijs';

  @override
  String get generationTitle => 'Het net vandaag';

  @override
  String generationRenewable(String share) {
    return '$share hernieuwbaar';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily =>
      'Voor de hele dag. Uurcijfers worden niet gepubliceerd.';

  @override
  String get sharePlan => 'Plan delen';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: $from tot $to, ongeveer € $cost';
  }

  @override
  String get alertTomorrowSwitch => 'Goedkoopste uur van morgen';

  @override
  String get alertTomorrowHint =>
      'Gemeld op de avond dat de volgende dag wordt gepubliceerd';

  @override
  String get digestTitle => 'Jouw week';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer, € $cost.',
      one: '$count keer, € $cost.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days dagen op rij.';
  }

  @override
  String get digestSwitch => 'Wekelijks overzicht';

  @override
  String get digestHint => 'Op zondagavond een blik op wat je hebt aangezet';

  @override
  String get updateTitle => 'Er is een nieuwe versie';

  @override
  String get updateBody =>
      'Deze versie is niet meer de nieuwste. Bijwerken brengt de laatste oplossingen en correcties.';

  @override
  String updateVersion(String version) {
    return 'Versie $version';
  }

  @override
  String get updateNow => 'Bijwerken';

  @override
  String get updateLater => 'Later';

  @override
  String get tomorrowAverageLabel => 'Morgen, gemiddeld';

  @override
  String tomorrowPendingValue(String time) {
    return 'Na $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Zodra de prijzen voor morgen zijn gepubliceerd';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% lager dan vandaag';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% hoger dan vandaag';
  }

  @override
  String get tomorrowLevel => 'Ongeveer gelijk aan vandaag';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Goedkoopst om $period';
  }

  @override
  String get windowCostLabel => 'Kost ongeveer';

  @override
  String get windowSavingLabel => 'Bespaart ongeveer';

  @override
  String get windowSavingDetail => 'ten opzichte van het duurste blok';

  @override
  String get quietHoursTitle => 'Stille uren';

  @override
  String get quietHoursHint =>
      'Meldingen komen nog steeds binnen, zonder geluid of trilling';

  @override
  String get quietHoursFrom => 'Van';

  @override
  String get quietHoursUntil => 'Tot';

  @override
  String get notificationShow => 'Tonen';

  @override
  String startNowUntil(String end) {
    return 'Start nu, goedkoop tot $end';
  }

  @override
  String get cheapestStillToCome => 'Goedkoopst nog te gaan';

  @override
  String get pricesIncludeTax => 'De getoonde prijzen zijn inclusief btw.';

  @override
  String get compareTaxNote =>
      'Tariefprijzen zijn inclusief btw. De groothandelsmarkt wordt exclusief btw getoond.';

  @override
  String sameAsSourceToday(String source) {
    return 'Vandaag dezelfde prijzen als $source';
  }
}

/// The translations for Dutch Flemish, as used in Netherlands (`nl_NL`).
class AppLocalizationsNlNl extends AppLocalizationsNl {
  AppLocalizationsNlNl() : super('nl_NL');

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
    return '$cost $currency (incl. btw)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. btw)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'van $fromString tot $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Instellingen';

  @override
  String get openSourceLicenses => 'Opensourcelicenties';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Alle rechten voorbehouden.';

  @override
  String get detailBrief =>
      'PowerBill is een krachtig hulpmiddel om je energieverbruik te beheren en te analyseren. Het geeft gedetailleerd inzicht in je verbruikspatronen, zodat je weloverwogen keuzes kunt maken.';

  @override
  String get language => 'Taal';

  @override
  String get ukrainian => 'Oekraïne';

  @override
  String get polish => 'Polen';

  @override
  String get unitedKingdom => 'Verenigd Koninkrijk';

  @override
  String get valencian => 'Valenciaans';

  @override
  String get catalan => 'Catalaans';

  @override
  String get asturian => 'Asturisch';

  @override
  String get basque => 'Baskisch';

  @override
  String get galician => 'Galicisch';

  @override
  String get usa => 'VS';

  @override
  String get italy => 'Italië';

  @override
  String get spain => 'Spanje';

  @override
  String get germany => 'Duitsland';

  @override
  String get france => 'Frankrijk';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rusland';

  @override
  String get japan => 'Japan';

  @override
  String get china => 'China';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brazilië';

  @override
  String get mexico => 'Mexico';

  @override
  String get argentina => 'Argentinië';

  @override
  String get chile => 'Chili';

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
  String get haiti => 'Haïti';

  @override
  String get jamaica => 'Jamaica';

  @override
  String get bahamas => 'Bahama\'s';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. & Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Zweden';

  @override
  String get norway => 'Noorwegen';

  @override
  String get denmark => 'Denemarken';

  @override
  String get finland => 'Finland';

  @override
  String get iceland => 'IJsland';

  @override
  String get turkey => 'Turkije';

  @override
  String get belgium => 'België';

  @override
  String get switzerland => 'Zwitserland';

  @override
  String get poland => 'Polen';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thailand';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Zuid-Korea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesië';

  @override
  String get netherlands => 'Nederland';

  @override
  String get changeLanguage => 'Taal wijzigen';

  @override
  String get selectLanguage => 'Kies een taal';

  @override
  String get theme => 'Thema';

  @override
  String get changeTheme => 'Thema wijzigen';

  @override
  String get selectTheme => 'Kies een thema';

  @override
  String get font => 'Lettertype';

  @override
  String get changeFont => 'Lettertype wijzigen';

  @override
  String get selectFont => 'Kies een lettertype';

  @override
  String get colorBlindness => 'Kleurenzien';

  @override
  String get selectColorBlindness => 'Kies een modus voor kleurenblindheid';

  @override
  String get changeColorBlindness => 'Modus voor kleurenblindheid wijzigen';

  @override
  String get color => 'Kleur';

  @override
  String get changeColor => 'Kleur wijzigen';

  @override
  String get selectColor => 'Kies een kleur';

  @override
  String get none => 'Geen';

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
      'De meldingsinstellingen waren niet bereikbaar. Het wordt opnieuw geprobeerd wanneer je dit scherm weer opent.';

  @override
  String get peakTime => 'Piekuur';

  @override
  String get detailPeakTime => 'De kosten liggen boven het gemiddelde.';

  @override
  String get gdpr => 'AVG';

  @override
  String get dataCollection => 'Gegevensverzameling en -gebruik';

  @override
  String get accept => 'Accepteren';

  @override
  String get decline => 'Weigeren';

  @override
  String get update => 'Bijwerken';

  @override
  String get dayPrices => 'De prijzen van vandaag';

  @override
  String get chronologicalPrice => 'Prijs in de tijd';

  @override
  String get history => 'Geschiedenis';

  @override
  String get historySubtitle =>
      'Blader door eerdere dagen. Tik op een dag voor het volledige overzicht.';

  @override
  String get monthAverage => 'Maandgemiddelde';

  @override
  String get cheapestDay => 'Goedkoopste dag';

  @override
  String get dearestDay => 'Duurste dag';

  @override
  String get noHistoryForMonth => 'Geen prijzen gepubliceerd voor deze maand.';

  @override
  String get previousMonth => 'Vorige maand';

  @override
  String get nextMonth => 'Volgende maand';

  @override
  String get todayBadge => 'Vandaag';

  @override
  String get cheaperLegend => 'Goedkoper';

  @override
  String get dearerLegend => 'Duurder';

  @override
  String get bestHours => 'Beste uren';

  @override
  String get bestHoursSubtitle => 'Het goedkoopste moment om hem aan te zetten';

  @override
  String get compareSources => 'Vergelijken';

  @override
  String get compareSourcesSubtitle =>
      'Gereguleerd tarief tegenover groothandelsmarkt';

  @override
  String get washingMachine => 'Wasmachine';

  @override
  String get dishwasher => 'Vaatwasser';

  @override
  String get tumbleDryer => 'Droger';

  @override
  String get waterHeater => 'Boiler';

  @override
  String get electricCar => 'Elektrische auto';

  @override
  String recommendedSlot(String start) {
    return 'Start om $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start tot $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours u';
  }

  @override
  String estimatedCost(String cost) {
    return 'Ongeveer € $cost';
  }

  @override
  String assumesPower(String watts) {
    return 'Schatting, uitgaande van ongeveer $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Bespaart ongeveer € $amount ten opzichte van het duurste blok';
  }

  @override
  String get otherGoodSlots => 'Andere goede momenten';

  @override
  String get tomorrowBadge => 'Morgen';

  @override
  String get paidToUse => 'De prijs wordt negatief in dit blok';

  @override
  String get noWindowAvailable =>
      'Er zijn vandaag niet genoeg gepubliceerde uren meer hiervoor. Probeer een kortere belasting, of kijk opnieuw zodra de prijzen van morgen er zijn.';

  @override
  String get noPricesYet =>
      'Nog geen prijzen opgeslagen. Maak opnieuw verbinding en vernieuw.';

  @override
  String get averagePriceLabel => 'Gemiddeld';

  @override
  String get cheapestLabel => 'Goedkoopst';

  @override
  String get dearestLabel => 'Duurst';

  @override
  String intervalsPublished(int count) {
    return '$count intervallen';
  }

  @override
  String get regulatedTariff => 'Gereguleerd';

  @override
  String get wholesaleMarket => 'Groothandel';

  @override
  String get defaultSourceBadge => 'Standaard';

  @override
  String get noDataPublished => 'Niets gepubliceerd voor deze dag';

  @override
  String get compareExplainer =>
      'Het gereguleerde tarief (PVPC) is wat de meeste huishoudens betalen. De groothandelsmarkt is wat producenten krijgen. Die schommelt meer en kan onder nul zakken als er veel zonnestroom is.';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get badRequest => 'Dat verzoek was niet geldig.';

  @override
  String get somethingWentWrong => 'De prijsdienst was niet bereikbaar.';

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
  String get light => 'Licht';

  @override
  String get dark => 'Donker';

  @override
  String get system => 'Systeem';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Maakt de balken mat, zodat je ziet wat erachter zit. Valt terug op effen bij Verminder transparantie of Verhoog contrast.';

  @override
  String get bandCheap => 'Laag';

  @override
  String get bandAverage => 'Gemiddeld';

  @override
  String get bandAbove => 'Hoog';

  @override
  String get bandTop => 'Piek';

  @override
  String get widgetNoData => 'Nog geen prijzen';

  @override
  String get sectionAppearance => 'Weergave';

  @override
  String get sectionNotifications => 'Meldingen';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get sectionAbout => 'Over';

  @override
  String get nowLabel => 'Nu';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get privacyPolicyUnavailable =>
      'Het privacybeleid kon niet worden geladen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get analyticsTitle => 'PowerBill helpen verbeteren?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill heeft geen accounts. We verzamelen nooit je naam, e-mailadres of locatie.';

  @override
  String get analyticsWhat =>
      'Als je het toestaat, tellen we welke schermen worden geopend en hoe vaak, gekoppeld aan een willekeurige ID voor deze installatie, nooit aan jou.';

  @override
  String get analyticsCrashes =>
      'Als je het toestaat, stuurt een crash ook een rapport met de appversie, de taal en de prijsreeks, zodat we het kunnen oplossen.';

  @override
  String get analyticsWhy =>
      'Zo weten we welke delen van de app het verbeteren waard zijn. Niets wat je hier doet wordt gedeeld of verkocht, en je kunt je keuze altijd wijzigen in Instellingen.';

  @override
  String get analyticsAllow => 'Toestaan';

  @override
  String get analyticsDecline => 'Nee, bedankt';

  @override
  String get termsOfService => 'Servicevoorwaarden';

  @override
  String get addWidget => 'Widget op beginscherm';

  @override
  String get addWidgetAction => 'Toevoegen';

  @override
  String get addWidgetIosSteps =>
      'iOS laat een app niet zelf een widget toevoegen. Houd het beginscherm ingedrukt, tik op Wijzig, dan op Voeg widget toe, en kies PowerBill.';

  @override
  String get gotIt => 'Begrepen';

  @override
  String get sectionSupport => 'Ondersteuning';

  @override
  String get rateApp => 'Beoordeel PowerBill';

  @override
  String get reportProblem => 'Een probleem melden';

  @override
  String get reportEmailSubject => 'PowerBill: probleemmelding';

  @override
  String get reportEmailBody =>
      'Beschrijf wat er gebeurde, en wat je in plaats daarvan verwachtte.\n\n---\nDe regels hieronder helpen de versie te herkennen. Laat ze alsjeblieft staan.\n';

  @override
  String get reportEmailUnavailable =>
      'Er is geen e-mailapp ingesteld op dit apparaat.';

  @override
  String get discoverTitle => 'Wat PowerBill doet';

  @override
  String get discoverSubtitle => 'Alles wat de app kan, op één plek.';

  @override
  String get discoverEntry => 'Functies';

  @override
  String get discoverNowDetail =>
      'De prijs van dit moment, en of die voor vandaag goedkoop, gemiddeld of duur is.';

  @override
  String get discoverForecastDetail =>
      'Elk uur van de dag in een grafiek, met de volledige lijst eronder.';

  @override
  String get discoverBestHoursDetail =>
      'Het goedkoopste blok om de wasmachine, vaatwasser of droger te laten draaien, en wat dat bespaart.';

  @override
  String get discoverCompareDetail =>
      'Het gereguleerde tarief naast de groothandelsmarkt.';

  @override
  String get discoverHistoryDetail =>
      'Eerdere dagen en maanden, zodat je ziet hoe vandaag zich verhoudt.';

  @override
  String get discoverNotificationsDetail =>
      'Krijg een melding als het goedkoopste uur begint, als het beste blok voor een lange belasting start, of voordat de prijs flink stijgt.';

  @override
  String get discoverWidgetDetail =>
      'De prijs van vandaag op je beginscherm, zonder de app te openen.';

  @override
  String get discoverColorVisionDetail =>
      'Kleurt de prijsbanden opnieuw voor acht soorten kleurenzien, en laat de betekenis nooit alleen van kleur afhangen.';

  @override
  String get discoverGlassDetail =>
      'Matte balken waar de prijzen doorheen schijnen, op iOS.';

  @override
  String get discoverHapticsDetail =>
      'Houd de prijs ingedrukt om de band van vandaag in morse te voelen.';

  @override
  String get bandHapticHint => 'Houd ingedrukt om de band te voelen';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band is $morse in morse';
  }

  @override
  String get bandCheapLetter => 'L';

  @override
  String get bandAverageLetter => 'G';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Huidige prijs $price, $band voor vandaag';
  }

  @override
  String get a11yBandCheap => 'goedkoop';

  @override
  String get a11yBandAverage => 'gemiddeld';

  @override
  String get a11yBandAbove => 'boven gemiddeld';

  @override
  String get a11yChart =>
      'Grafiek van de prijzen van vandaag per uur. Veeg door de lijst hieronder voor elk uur.';

  @override
  String get a11yRefresh => 'Prijzen van vandaag opnieuw laden';

  @override
  String get bandHapticTitle => 'Voel de prijs';

  @override
  String get bandTopLetter => 'P';

  @override
  String get a11yBandTop => 'het duurste van de dag';

  @override
  String get romania => 'Roemenië';

  @override
  String get saudiArabia => 'Saudi-Arabië';

  @override
  String costRenderedWithTax(String price) {
    return '$price (incl. btw)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (excl. btw)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (incl. btw)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (excl. btw)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Vandaag loopt van $low tot $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Nu, $period';
  }

  @override
  String get pricesExcludeTax => 'De getoonde prijzen zijn exclusief btw.';

  @override
  String get hapticTitle => 'De prijs voelen?';

  @override
  String get hapticWhat =>
      'Houd de prijs op het dashboard ingedrukt en PowerBill tikt het niveau van vandaag in morse: één korte letter, in minder dan een seconde.';

  @override
  String get hapticWhy =>
      'Anders zit het niveau in een kleur, een woord en een balk, en die vragen allemaal om je ogen. Dit is hetzelfde gegeven via aanraking, zodat je het onderweg naar de deur kunt checken.';

  @override
  String get hapticEnable => 'Aanzetten';

  @override
  String get hapticSkip => 'Niet nu';

  @override
  String get hapticSetting => 'Haptisch prijssignaal';

  @override
  String get alertCheapestHourTitle => 'Goedkoopste uur';

  @override
  String get alertCheapestHourBody =>
      'Het goedkoopste uur van de dag begint nu.';

  @override
  String get alertCheapestWindowTitle => 'Goedkoopste blok';

  @override
  String get alertCheapestWindowBody =>
      'Het beste blok voor een wasmachine of droger begint nu.';

  @override
  String get alertPriceSpikeTitle => 'Prijs gaat stijgen';

  @override
  String get alertPriceSpikeBody => 'De prijs stijgt flink in het komende uur.';

  @override
  String get alertBelowThresholdTitle => 'Onder jouw prijs';

  @override
  String get alertBelowThresholdBody =>
      'De prijs is gedaald tot het bedrag dat je hebt ingesteld.';

  @override
  String get alertThresholdDecrease => 'Prijs verlagen';

  @override
  String get alertThresholdIncrease => 'Prijs verhogen';

  @override
  String get applianceAdd => 'Toevoegen';

  @override
  String get applianceNewTitle => 'Apparaat toevoegen';

  @override
  String get applianceNameLabel => 'Naam';

  @override
  String get applianceWattsLabel => 'Watt';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min tot $max W';
  }

  @override
  String get applianceRunLabel => 'Hoe lang het draait';

  @override
  String get applianceSave => 'Opslaan';

  @override
  String get widgetCheapestToday => 'Goedkoopst vandaag';

  @override
  String get countdownStart => 'Volgen op toegangsscherm';

  @override
  String get countdownStop => 'Stoppen met volgen';

  @override
  String get countdownWaiting => 'Goedkope uren komen eraan';

  @override
  String get countdownRunning => 'Nu goedkope uren';

  @override
  String get ranIt => 'Aangezet';

  @override
  String get ranItDone => 'Vastgelegd';

  @override
  String get thisMonthTitle => 'Deze maand';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer vastgelegd',
      one: '$count keer vastgelegd',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Samen € $cost';
  }

  @override
  String thisMonthSaved(String saved) {
    return '€ $saved minder dan in de duurste uren';
  }

  @override
  String get thisMonthBasis =>
      'Ten opzichte van het duurste blok van dezelfde lengte, per dag';

  @override
  String get yourTariffTitle => 'Jouw tarief';

  @override
  String get yourTariffInvite =>
      'Vertel de app wat je betaalt, dan vergelijkt hij het met PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Nog niet genoeg dagen opgeslagen om te vergelijken.';

  @override
  String get yourTariffAdd => 'Mijn tarief toevoegen';

  @override
  String get yourTariffEdit => 'Bewerken';

  @override
  String yourTariffDearer(String gap) {
    return 'Het jouwe kost $gap €/kWh meer';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Het jouwe kost $gap €/kWh minder';
  }

  @override
  String get yourTariffLevel => 'Ze zijn gelijk';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Jij $mine, PVPC $market, per kWh excl. btw';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Over $days dagen, uitgaande van hetzelfde verbruik elk uur';
  }

  @override
  String get yourTariffSheetTitle => 'Wat je betaalt';

  @override
  String get yourTariffBanded => 'Drie prijzen per periode';

  @override
  String get yourTariffBandedHint => 'Voor een 2.0TD-contract';

  @override
  String get yourTariffFlat => 'Prijs per kWh';

  @override
  String get yourTariffPunta => 'Piek (punta)';

  @override
  String get yourTariffLlano => 'Normaal (llano)';

  @override
  String get yourTariffValle => 'Dal (valle)';

  @override
  String get yourTariffBeforeTax => 'Excl. btw';

  @override
  String get yourTariffForget => 'Mijn tarief vergeten';

  @override
  String get chargeTitle => 'De auto laden';

  @override
  String get chargeOpen => 'Laadsessie plannen';

  @override
  String get chargeSubtitle =>
      'De goedkoopste uren voor je deadline, ook als ze niet aaneengesloten zijn.';

  @override
  String get chargeTarget => 'Benodigde energie (kWh)';

  @override
  String get chargePower => 'Laadvermogen (kW)';

  @override
  String get chargeReadyBy => 'Klaar om';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Levert $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return 'Gemiddeld $price $unit';
  }

  @override
  String chargeShort(String energy) {
    return 'Dan nog $energy kWh tekort';
  }

  @override
  String get sectionPrices => 'Prijzen';

  @override
  String get seriesLabel => 'PVPC-reeks';

  @override
  String get seriesMainland => 'Schiereiland, Canarische en Balearen';

  @override
  String get seriesMainlandHint => 'Eén gepubliceerde prijs voor alle drie';

  @override
  String get seriesCeutaHint => 'Een eigen gepubliceerde prijs';

  @override
  String get generationTitle => 'Het net vandaag';

  @override
  String generationRenewable(String share) {
    return '$share hernieuwbaar';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily =>
      'Voor de hele dag. Uurcijfers worden niet gepubliceerd.';

  @override
  String get sharePlan => 'Plan delen';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: $from tot $to, ongeveer € $cost';
  }

  @override
  String get alertTomorrowSwitch => 'Goedkoopste uur van morgen';

  @override
  String get alertTomorrowHint =>
      'Gemeld op de avond dat de volgende dag wordt gepubliceerd';

  @override
  String get digestTitle => 'Jouw week';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer, € $cost.',
      one: '$count keer, € $cost.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days dagen op rij.';
  }

  @override
  String get digestSwitch => 'Wekelijks overzicht';

  @override
  String get digestHint => 'Op zondagavond een blik op wat je hebt aangezet';

  @override
  String get updateTitle => 'Er is een nieuwe versie';

  @override
  String get updateBody =>
      'Deze versie is niet meer de nieuwste. Bijwerken brengt de laatste oplossingen en correcties.';

  @override
  String updateVersion(String version) {
    return 'Versie $version';
  }

  @override
  String get updateNow => 'Bijwerken';

  @override
  String get updateLater => 'Later';

  @override
  String get tomorrowAverageLabel => 'Morgen, gemiddeld';

  @override
  String tomorrowPendingValue(String time) {
    return 'Na $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Zodra de prijzen voor morgen zijn gepubliceerd';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% lager dan vandaag';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% hoger dan vandaag';
  }

  @override
  String get tomorrowLevel => 'Ongeveer gelijk aan vandaag';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Goedkoopst om $period';
  }

  @override
  String get windowCostLabel => 'Kost ongeveer';

  @override
  String get windowSavingLabel => 'Bespaart ongeveer';

  @override
  String get windowSavingDetail => 'ten opzichte van het duurste blok';

  @override
  String get quietHoursTitle => 'Stille uren';

  @override
  String get quietHoursHint =>
      'Meldingen komen nog steeds binnen, zonder geluid of trilling';

  @override
  String get quietHoursFrom => 'Van';

  @override
  String get quietHoursUntil => 'Tot';

  @override
  String get notificationShow => 'Tonen';

  @override
  String startNowUntil(String end) {
    return 'Start nu, goedkoop tot $end';
  }

  @override
  String get cheapestStillToCome => 'Goedkoopst nog te gaan';

  @override
  String get pricesIncludeTax => 'De getoonde prijzen zijn inclusief btw.';

  @override
  String get compareTaxNote =>
      'Tariefprijzen zijn inclusief btw. De groothandelsmarkt wordt exclusief btw getoond.';

  @override
  String sameAsSourceToday(String source) {
    return 'Vandaag dezelfde prijzen als $source';
  }
}
