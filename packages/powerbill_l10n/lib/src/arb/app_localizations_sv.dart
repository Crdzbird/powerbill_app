// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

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
    return '$cost $currency (inkl. moms)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (exkl. moms)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'från $fromString till $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Inställningar';

  @override
  String get openSourceLicenses => 'Licenser för öppen källkod';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Med ensamrätt.';

  @override
  String get detailBrief =>
      'PowerBill är ett kraftfullt verktyg för att följa och analysera din elförbrukning. Det visar dina förbrukningsmönster i detalj och hjälper dig att fatta välgrundade beslut.';

  @override
  String get language => 'Språk';

  @override
  String get ukrainian => 'Ukraina';

  @override
  String get polish => 'Polen';

  @override
  String get unitedKingdom => 'Storbritannien';

  @override
  String get valencian => 'Valencianska';

  @override
  String get catalan => 'Katalanska';

  @override
  String get asturian => 'Asturiska';

  @override
  String get basque => 'Baskiska';

  @override
  String get galician => 'Galiciska';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italien';

  @override
  String get spain => 'Spanien';

  @override
  String get germany => 'Tyskland';

  @override
  String get france => 'Frankrike';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Ryssland';

  @override
  String get japan => 'Japan';

  @override
  String get china => 'Kina';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'Indien';

  @override
  String get brazil => 'Brasilien';

  @override
  String get mexico => 'Mexiko';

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
  String get cuba => 'Kuba';

  @override
  String get dominicanRepublic => 'Dom. rep.';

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
  String get trinidadAndTobago => 'Tr. o. Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Sverige';

  @override
  String get norway => 'Norge';

  @override
  String get denmark => 'Danmark';

  @override
  String get finland => 'Finland';

  @override
  String get iceland => 'Island';

  @override
  String get turkey => 'Turkiet';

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
  String get southKorea => 'Sydkorea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesien';

  @override
  String get netherlands => 'Nederländerna';

  @override
  String get changeLanguage => 'Byt språk';

  @override
  String get selectLanguage => 'Välj språk';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Byt tema';

  @override
  String get selectTheme => 'Välj tema';

  @override
  String get font => 'Typsnitt';

  @override
  String get changeFont => 'Byt typsnitt';

  @override
  String get selectFont => 'Välj typsnitt';

  @override
  String get colorBlindness => 'Färgseende';

  @override
  String get selectColorBlindness => 'Välj läge för färgblindhet';

  @override
  String get changeColorBlindness => 'Byt läge för färgblindhet';

  @override
  String get color => 'Färg';

  @override
  String get changeColor => 'Byt färg';

  @override
  String get selectColor => 'Välj färg';

  @override
  String get none => 'Ingen';

  @override
  String get protanopia => 'Protanopi';

  @override
  String get deuteranopia => 'Deuteranopi';

  @override
  String get tritanopia => 'Tritanopi';

  @override
  String get achromatopsia => 'Akromatopsi';

  @override
  String get achromatomaly => 'Akromatomali';

  @override
  String get tritanomaly => 'Tritanomali';

  @override
  String get deuteranomaly => 'Deuteranomali';

  @override
  String get protanomaly => 'Protanomali';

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
      'Det gick inte att nå aviseringsinställningarna. Vi försöker igen nästa gång du öppnar den här skärmen.';

  @override
  String get peakTime => 'Topptid';

  @override
  String get detailPeakTime => 'Priset är högre än snittet.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Insamling och användning av data';

  @override
  String get accept => 'Godkänn';

  @override
  String get decline => 'Avböj';

  @override
  String get update => 'Uppdatera';

  @override
  String get dayPrices => 'Dagens priser';

  @override
  String get chronologicalPrice => 'Pris per timme';

  @override
  String get history => 'Historik';

  @override
  String get historySubtitle =>
      'Bläddra bland tidigare dagar. Tryck på en för hela uppdelningen.';

  @override
  String get monthAverage => 'Månadssnitt';

  @override
  String get cheapestDay => 'Billigaste dagen';

  @override
  String get dearestDay => 'Dyraste dagen';

  @override
  String get noHistoryForMonth =>
      'Inga priser publicerade för den här månaden.';

  @override
  String get previousMonth => 'Föregående månad';

  @override
  String get nextMonth => 'Nästa månad';

  @override
  String get todayBadge => 'I dag';

  @override
  String get cheaperLegend => 'Billigare';

  @override
  String get dearerLegend => 'Dyrare';

  @override
  String get bestHours => 'Bästa timmarna';

  @override
  String get bestHoursSubtitle => 'Billigaste tiden att köra den';

  @override
  String get compareSources => 'Jämför';

  @override
  String get compareSourcesSubtitle => 'Reglerat pris mot spotmarknaden';

  @override
  String get washingMachine => 'Tvättmaskin';

  @override
  String get dishwasher => 'Diskmaskin';

  @override
  String get tumbleDryer => 'Torktumlare';

  @override
  String get waterHeater => 'Varmvattenberedare';

  @override
  String get electricCar => 'Elbil';

  @override
  String recommendedSlot(String start) {
    return 'Starta $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start till $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours tim';
  }

  @override
  String estimatedCost(String cost) {
    return 'Cirka $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Uppskattning, utifrån cirka $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Sparar cirka $amount € jämfört med det dyraste passet';
  }

  @override
  String get otherGoodSlots => 'Andra bra tider';

  @override
  String get tomorrowBadge => 'I morgon';

  @override
  String get paidToUse => 'Priset går under noll i det här passet';

  @override
  String get noWindowAvailable =>
      'Det finns inte tillräckligt många publicerade timmar kvar i dag för det här. Testa ett kortare program, eller återkom när morgondagens priser kommit.';

  @override
  String get noPricesYet =>
      'Inga priser sparade än. Anslut igen och uppdatera.';

  @override
  String get averagePriceLabel => 'Snitt';

  @override
  String get cheapestLabel => 'Billigast';

  @override
  String get dearestLabel => 'Dyrast';

  @override
  String intervalsPublished(int count) {
    return '$count intervall';
  }

  @override
  String get regulatedTariff => 'Reglerat';

  @override
  String get wholesaleMarket => 'Spotmarknad';

  @override
  String get defaultSourceBadge => 'Standard';

  @override
  String get noDataPublished => 'Inget publicerat för den här dagen';

  @override
  String get compareExplainer =>
      'Det reglerade priset (PVPC) är vad de flesta hushåll betalar. Spotmarknaden är vad producenterna får: den rör sig mer och kan gå under noll när solkraften producerar mycket.';

  @override
  String get retry => 'Försök igen';

  @override
  String get badRequest => 'Förfrågan var inte giltig.';

  @override
  String get somethingWentWrong => 'Kunde inte nå pristjänsten.';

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
  String get light => 'Ljust';

  @override
  String get dark => 'Mörkt';

  @override
  String get system => 'System';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Gör fälten frostade så att det bakom skiner igenom. Blir solitt igen med Minska transparens eller Öka kontrast.';

  @override
  String get bandCheap => 'Lågt';

  @override
  String get bandAverage => 'Medel';

  @override
  String get bandAbove => 'Högt';

  @override
  String get bandTop => 'Topp';

  @override
  String get widgetNoData => 'Inga priser än';

  @override
  String get sectionAppearance => 'Utseende';

  @override
  String get sectionNotifications => 'Aviseringar';

  @override
  String get sectionPrivacy => 'Integritet';

  @override
  String get sectionAbout => 'Om';

  @override
  String get nowLabel => 'Nu';

  @override
  String get privacyPolicy => 'Integritetspolicy';

  @override
  String get privacyPolicyUnavailable =>
      'Integritetspolicyn kunde inte laddas. Kontrollera anslutningen och försök igen.';

  @override
  String get analyticsTitle => 'Vill du hjälpa till att förbättra PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill har inga konton. Vi samlar aldrig in ditt namn, din e-postadress eller din plats.';

  @override
  String get analyticsWhat =>
      'Om du tillåter det räknar vi vilka skärmar som öppnas och hur ofta, kopplat till en slumpmässig identifierare för den här installationen, aldrig till dig.';

  @override
  String get analyticsCrashes =>
      'Om du tillåter det skickar en krasch också en rapport med appversion, språk och prisserie, så att vi kan åtgärda den.';

  @override
  String get analyticsWhy =>
      'Det visar oss vilka delar av appen som är värda att förbättra. Inget du gör här delas eller säljs, och du kan ändra dig i Inställningar när som helst.';

  @override
  String get analyticsAllow => 'Tillåt';

  @override
  String get analyticsDecline => 'Nej tack';

  @override
  String get termsOfService => 'Användarvillkor';

  @override
  String get addWidget => 'Widget på hemskärmen';

  @override
  String get addWidgetAction => 'Lägg till';

  @override
  String get addWidgetIosSteps =>
      'iOS låter inte en app lägga till sin egen widget. Tryck och håll på hemskärmen, tryck på Redigera, sedan Lägg till widget, och välj PowerBill.';

  @override
  String get gotIt => 'Uppfattat';

  @override
  String get sectionSupport => 'Support';

  @override
  String get rateApp => 'Betygsätt PowerBill';

  @override
  String get reportProblem => 'Rapportera ett problem';

  @override
  String get reportEmailSubject => 'PowerBill: problemrapport';

  @override
  String get reportEmailBody =>
      'Beskriv vad som hände, och vad du förväntade dig i stället.\n\n---\nRaderna nedan hjälper till att identifiera bygget. Behåll dem gärna.\n';

  @override
  String get reportEmailUnavailable =>
      'Ingen e-postapp är konfigurerad på den här enheten.';

  @override
  String get discoverTitle => 'Det här gör PowerBill';

  @override
  String get discoverSubtitle => 'Allt appen kan, samlat på ett ställe.';

  @override
  String get discoverEntry => 'Funktioner';

  @override
  String get discoverNowDetail =>
      'Priset just nu, och om det är lågt, normalt eller högt för i dag.';

  @override
  String get discoverForecastDetail =>
      'Varje timme på dygnet som diagram, med hela listan under.';

  @override
  String get discoverBestHoursDetail =>
      'Billigaste passet för tvättmaskin, diskmaskin eller torktumlare, och vad det sparar.';

  @override
  String get discoverCompareDetail =>
      'Det reglerade priset mot spotmarknaden, sida vid sida.';

  @override
  String get discoverHistoryDetail =>
      'Tidigare dagar och månader, så att du ser hur i dag står sig.';

  @override
  String get discoverNotificationsDetail =>
      'Aviseringar när dygnets billigaste timme börjar, när bästa passet för ett långt program börjar, eller innan priset stiger kraftigt.';

  @override
  String get discoverWidgetDetail =>
      'Dagens pris på hemskärmen, utan att öppna appen.';

  @override
  String get discoverColorVisionDetail =>
      'Färgar om prisnivåerna för åtta sorters färgseende, och låter aldrig färgen ensam bära betydelsen.';

  @override
  String get discoverGlassDetail =>
      'Frostade fält som låter priserna skina igenom, på iOS.';

  @override
  String get discoverHapticsDetail =>
      'Håll in priset för att känna dagens nivå knackad i morse.';

  @override
  String get bandHapticHint => 'Håll in för att känna nivån';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band är $morse i morse';
  }

  @override
  String get bandCheapLetter => 'L';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Aktuellt pris $price, $band för i dag';
  }

  @override
  String get a11yBandCheap => 'lågt';

  @override
  String get a11yBandAverage => 'normalt';

  @override
  String get a11yBandAbove => 'över snittet';

  @override
  String get a11yChart =>
      'Diagram över dagens priser timme för timme. Svep genom listan nedanför för varje timme.';

  @override
  String get a11yRefresh => 'Ladda om dagens priser';

  @override
  String get bandHapticTitle => 'Känn priset';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'dygnets dyraste';

  @override
  String get romania => 'Rumänien';

  @override
  String get saudiArabia => 'Saudiarabien';

  @override
  String costRenderedWithTax(String price) {
    return '$price (inkl. moms)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (exkl. moms)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (inkl. moms)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (exkl. moms)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'I dag från $low till $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Nu, $period';
  }

  @override
  String get pricesExcludeTax => 'Priserna visas exklusive moms.';

  @override
  String get hapticTitle => 'Känna priset?';

  @override
  String get hapticWhat =>
      'Håll in priset på startskärmen så knackar PowerBill ut dagens nivå i morse, en enda bokstav, under en sekund.';

  @override
  String get hapticWhy =>
      'Nivån bärs annars av en färg, ett ord och en stapel, allt kräver ögon. Det här är samma sak genom känseln, att kolla i dörren.';

  @override
  String get hapticEnable => 'Slå på';

  @override
  String get hapticSkip => 'Inte nu';

  @override
  String get hapticSetting => 'Haptisk prissignal';

  @override
  String get alertCheapestHourTitle => 'Billigaste timmen';

  @override
  String get alertCheapestHourBody => 'Dygnets billigaste timme börjar nu.';

  @override
  String get alertCheapestWindowTitle => 'Bästa passet';

  @override
  String get alertCheapestWindowBody =>
      'Bästa tiden för tvätt eller torktumlare börjar nu.';

  @override
  String get alertPriceSpikeTitle => 'Priset stiger snart';

  @override
  String get alertPriceSpikeBody => 'Priset stiger kraftigt under nästa timme.';

  @override
  String get alertBelowThresholdTitle => 'Under ditt pris';

  @override
  String get alertBelowThresholdBody =>
      'Priset har sjunkit till beloppet du valde.';

  @override
  String get alertThresholdDecrease => 'Sänk priset';

  @override
  String get alertThresholdIncrease => 'Höj priset';

  @override
  String get applianceAdd => 'Lägg till';

  @override
  String get applianceNewTitle => 'Lägg till en apparat';

  @override
  String get applianceNameLabel => 'Namn';

  @override
  String get applianceWattsLabel => 'Watt';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min till $max W';
  }

  @override
  String get applianceRunLabel => 'Hur länge den går';

  @override
  String get applianceSave => 'Spara';

  @override
  String get widgetCheapestToday => 'Billigast idag';

  @override
  String get countdownStart => 'Följ på låsskärmen';

  @override
  String get countdownStop => 'Sluta följa';

  @override
  String get countdownWaiting => 'Billiga timmar kommer';

  @override
  String get countdownRunning => 'Billiga timmar nu';

  @override
  String get ranIt => 'Jag körde den';

  @override
  String get ranItDone => 'Registrerat';

  @override
  String get thisMonthTitle => 'Den här månaden';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count körningar registrerade',
      one: '$count körning registrerad',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'De kostade $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € mindre än de dyraste timmarna';
  }

  @override
  String get thisMonthBasis =>
      'Mot det dyraste tidsfönstret av samma längd, varje dag';

  @override
  String get yourTariffTitle => 'Ditt avtal';

  @override
  String get yourTariffInvite =>
      'Berätta vad du betalar så jämför vi med PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Inte tillräckligt många dagar att jämföra ännu.';

  @override
  String get yourTariffAdd => 'Lägg till mitt avtal';

  @override
  String get yourTariffEdit => 'Ändra';

  @override
  String yourTariffDearer(String gap) {
    return 'Ditt kostar $gap €/kWh mer';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Ditt kostar $gap €/kWh mindre';
  }

  @override
  String get yourTariffLevel => 'De två är jämna';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Ditt $mine, PVPC $market, per kWh före skatt';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Över $days dagar, med samma förbrukning varje timme';
  }

  @override
  String get yourTariffSheetTitle => 'Vad du betalar';

  @override
  String get yourTariffBanded => 'Tre priser per period';

  @override
  String get yourTariffBandedHint => 'För ett 2.0TD-avtal';

  @override
  String get yourTariffFlat => 'Pris per kWh';

  @override
  String get yourTariffPunta => 'Topp (punta)';

  @override
  String get yourTariffLlano => 'Mellan (llano)';

  @override
  String get yourTariffValle => 'Låg (valle)';

  @override
  String get yourTariffBeforeTax => 'Före skatt';

  @override
  String get yourTariffForget => 'Glöm mitt avtal';

  @override
  String get chargeTitle => 'Ladda bilen';

  @override
  String get chargeOpen => 'Planera en laddning';

  @override
  String get chargeSubtitle =>
      'De billigaste timmarna före din deadline, även om de inte följer på varandra.';

  @override
  String get chargeTarget => 'Energi som behövs (kWh)';

  @override
  String get chargePower => 'Laddarens effekt (kW)';

  @override
  String get chargeReadyBy => 'Klar till';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Ger $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit i snitt';
  }

  @override
  String chargeShort(String energy) {
    return '$energy kWh saknas till dess';
  }

  @override
  String get sectionPrices => 'Priser';

  @override
  String get seriesLabel => 'PVPC-serie';

  @override
  String get seriesMainland => 'Fastlandet, Kanarieöarna och Balearerna';

  @override
  String get seriesMainlandHint => 'Ett publicerat pris för alla tre';

  @override
  String get seriesCeutaHint => 'Har ett eget publicerat pris';

  @override
  String get generationTitle => 'Elnätet idag';

  @override
  String generationRenewable(String share) {
    return '$share förnybart';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily => 'För hela dagen. Timvärden publiceras inte.';

  @override
  String get sharePlan => 'Dela planen';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: $from till $to, cirka $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Billigaste timmen i morgon';

  @override
  String get alertTomorrowHint => 'Kvällen då de publiceras';

  @override
  String get digestTitle => 'Din vecka';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count körningar, $cost €.',
      one: '$count körning, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days dagar i rad.';
  }

  @override
  String get digestSwitch => 'Veckosammanfattning';

  @override
  String get digestHint => 'På söndagskvällen, vad du har kört';

  @override
  String get updateTitle => 'En ny version finns tillgänglig';

  @override
  String get updateBody =>
      'Den här versionen är inte längre den senaste. Uppdateringen ger de senaste rättningarna och förbättringarna.';

  @override
  String updateVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updateNow => 'Uppdatera';

  @override
  String get updateLater => 'Senare';

  @override
  String get tomorrowAverageLabel => 'I morgon, i snitt';

  @override
  String tomorrowPendingValue(String time) {
    return 'Efter $time';
  }

  @override
  String get tomorrowPendingDetail => 'När morgondagens priser publiceras';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % billigare än i dag';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % dyrare än i dag';
  }

  @override
  String get tomorrowLevel => 'Ungefär som i dag';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Billigast: $period';
  }

  @override
  String get windowCostLabel => 'Kostar ungefär';

  @override
  String get windowSavingLabel => 'Sparar ungefär';

  @override
  String get windowSavingDetail => 'jämfört med den dyraste perioden';

  @override
  String get quietHoursTitle => 'Tysta timmar';

  @override
  String get quietHoursHint =>
      'Aviseringar kommer fortfarande, utan ljud eller vibration';

  @override
  String get quietHoursFrom => 'Från';

  @override
  String get quietHoursUntil => 'Till';

  @override
  String get notificationShow => 'Visa';

  @override
  String startNowUntil(String end) {
    return 'Starta nu, billigt till $end';
  }

  @override
  String get cheapestStillToCome => 'Billigast framöver';

  @override
  String get pricesIncludeTax => 'Priserna visas inklusive moms.';

  @override
  String get compareTaxNote =>
      'Tariffpriserna visas inklusive moms. Spotmarknaden visas exklusive moms.';

  @override
  String sameAsSourceToday(String source) {
    return 'Samma priser som $source i dag';
  }
}

/// The translations for Swedish, as used in Sweden (`sv_SE`).
class AppLocalizationsSvSe extends AppLocalizationsSv {
  AppLocalizationsSvSe() : super('sv_SE');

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
    return '$cost $currency (inkl. moms)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (exkl. moms)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'från $fromString till $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Inställningar';

  @override
  String get openSourceLicenses => 'Licenser för öppen källkod';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Med ensamrätt.';

  @override
  String get detailBrief =>
      'PowerBill är ett kraftfullt verktyg för att följa och analysera din elförbrukning. Det visar dina förbrukningsmönster i detalj och hjälper dig att fatta välgrundade beslut.';

  @override
  String get language => 'Språk';

  @override
  String get ukrainian => 'Ukraina';

  @override
  String get polish => 'Polen';

  @override
  String get unitedKingdom => 'Storbritannien';

  @override
  String get valencian => 'Valencianska';

  @override
  String get catalan => 'Katalanska';

  @override
  String get asturian => 'Asturiska';

  @override
  String get basque => 'Baskiska';

  @override
  String get galician => 'Galiciska';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italien';

  @override
  String get spain => 'Spanien';

  @override
  String get germany => 'Tyskland';

  @override
  String get france => 'Frankrike';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Ryssland';

  @override
  String get japan => 'Japan';

  @override
  String get china => 'Kina';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'Indien';

  @override
  String get brazil => 'Brasilien';

  @override
  String get mexico => 'Mexiko';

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
  String get cuba => 'Kuba';

  @override
  String get dominicanRepublic => 'Dom. rep.';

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
  String get trinidadAndTobago => 'Tr. o. Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Sverige';

  @override
  String get norway => 'Norge';

  @override
  String get denmark => 'Danmark';

  @override
  String get finland => 'Finland';

  @override
  String get iceland => 'Island';

  @override
  String get turkey => 'Turkiet';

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
  String get southKorea => 'Sydkorea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesien';

  @override
  String get netherlands => 'Nederländerna';

  @override
  String get changeLanguage => 'Byt språk';

  @override
  String get selectLanguage => 'Välj språk';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Byt tema';

  @override
  String get selectTheme => 'Välj tema';

  @override
  String get font => 'Typsnitt';

  @override
  String get changeFont => 'Byt typsnitt';

  @override
  String get selectFont => 'Välj typsnitt';

  @override
  String get colorBlindness => 'Färgseende';

  @override
  String get selectColorBlindness => 'Välj läge för färgblindhet';

  @override
  String get changeColorBlindness => 'Byt läge för färgblindhet';

  @override
  String get color => 'Färg';

  @override
  String get changeColor => 'Byt färg';

  @override
  String get selectColor => 'Välj färg';

  @override
  String get none => 'Ingen';

  @override
  String get protanopia => 'Protanopi';

  @override
  String get deuteranopia => 'Deuteranopi';

  @override
  String get tritanopia => 'Tritanopi';

  @override
  String get achromatopsia => 'Akromatopsi';

  @override
  String get achromatomaly => 'Akromatomali';

  @override
  String get tritanomaly => 'Tritanomali';

  @override
  String get deuteranomaly => 'Deuteranomali';

  @override
  String get protanomaly => 'Protanomali';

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
      'Det gick inte att nå aviseringsinställningarna. Vi försöker igen nästa gång du öppnar den här skärmen.';

  @override
  String get peakTime => 'Topptid';

  @override
  String get detailPeakTime => 'Priset är högre än snittet.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Insamling och användning av data';

  @override
  String get accept => 'Godkänn';

  @override
  String get decline => 'Avböj';

  @override
  String get update => 'Uppdatera';

  @override
  String get dayPrices => 'Dagens priser';

  @override
  String get chronologicalPrice => 'Pris per timme';

  @override
  String get history => 'Historik';

  @override
  String get historySubtitle =>
      'Bläddra bland tidigare dagar. Tryck på en för hela uppdelningen.';

  @override
  String get monthAverage => 'Månadssnitt';

  @override
  String get cheapestDay => 'Billigaste dagen';

  @override
  String get dearestDay => 'Dyraste dagen';

  @override
  String get noHistoryForMonth =>
      'Inga priser publicerade för den här månaden.';

  @override
  String get previousMonth => 'Föregående månad';

  @override
  String get nextMonth => 'Nästa månad';

  @override
  String get todayBadge => 'I dag';

  @override
  String get cheaperLegend => 'Billigare';

  @override
  String get dearerLegend => 'Dyrare';

  @override
  String get bestHours => 'Bästa timmarna';

  @override
  String get bestHoursSubtitle => 'Billigaste tiden att köra den';

  @override
  String get compareSources => 'Jämför';

  @override
  String get compareSourcesSubtitle => 'Reglerat pris mot spotmarknaden';

  @override
  String get washingMachine => 'Tvättmaskin';

  @override
  String get dishwasher => 'Diskmaskin';

  @override
  String get tumbleDryer => 'Torktumlare';

  @override
  String get waterHeater => 'Varmvattenberedare';

  @override
  String get electricCar => 'Elbil';

  @override
  String recommendedSlot(String start) {
    return 'Starta $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start till $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours tim';
  }

  @override
  String estimatedCost(String cost) {
    return 'Cirka $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Uppskattning, utifrån cirka $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Sparar cirka $amount € jämfört med det dyraste passet';
  }

  @override
  String get otherGoodSlots => 'Andra bra tider';

  @override
  String get tomorrowBadge => 'I morgon';

  @override
  String get paidToUse => 'Priset går under noll i det här passet';

  @override
  String get noWindowAvailable =>
      'Det finns inte tillräckligt många publicerade timmar kvar i dag för det här. Testa ett kortare program, eller återkom när morgondagens priser kommit.';

  @override
  String get noPricesYet =>
      'Inga priser sparade än. Anslut igen och uppdatera.';

  @override
  String get averagePriceLabel => 'Snitt';

  @override
  String get cheapestLabel => 'Billigast';

  @override
  String get dearestLabel => 'Dyrast';

  @override
  String intervalsPublished(int count) {
    return '$count intervall';
  }

  @override
  String get regulatedTariff => 'Reglerat';

  @override
  String get wholesaleMarket => 'Spotmarknad';

  @override
  String get defaultSourceBadge => 'Standard';

  @override
  String get noDataPublished => 'Inget publicerat för den här dagen';

  @override
  String get compareExplainer =>
      'Det reglerade priset (PVPC) är vad de flesta hushåll betalar. Spotmarknaden är vad producenterna får: den rör sig mer och kan gå under noll när solkraften producerar mycket.';

  @override
  String get retry => 'Försök igen';

  @override
  String get badRequest => 'Förfrågan var inte giltig.';

  @override
  String get somethingWentWrong => 'Kunde inte nå pristjänsten.';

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
  String get light => 'Ljust';

  @override
  String get dark => 'Mörkt';

  @override
  String get system => 'System';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Gör fälten frostade så att det bakom skiner igenom. Blir solitt igen med Minska transparens eller Öka kontrast.';

  @override
  String get bandCheap => 'Lågt';

  @override
  String get bandAverage => 'Medel';

  @override
  String get bandAbove => 'Högt';

  @override
  String get bandTop => 'Topp';

  @override
  String get widgetNoData => 'Inga priser än';

  @override
  String get sectionAppearance => 'Utseende';

  @override
  String get sectionNotifications => 'Aviseringar';

  @override
  String get sectionPrivacy => 'Integritet';

  @override
  String get sectionAbout => 'Om';

  @override
  String get nowLabel => 'Nu';

  @override
  String get privacyPolicy => 'Integritetspolicy';

  @override
  String get privacyPolicyUnavailable =>
      'Integritetspolicyn kunde inte laddas. Kontrollera anslutningen och försök igen.';

  @override
  String get analyticsTitle => 'Vill du hjälpa till att förbättra PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill har inga konton. Vi samlar aldrig in ditt namn, din e-postadress eller din plats.';

  @override
  String get analyticsWhat =>
      'Om du tillåter det räknar vi vilka skärmar som öppnas och hur ofta, kopplat till en slumpmässig identifierare för den här installationen, aldrig till dig.';

  @override
  String get analyticsCrashes =>
      'Om du tillåter det skickar en krasch också en rapport med appversion, språk och prisserie, så att vi kan åtgärda den.';

  @override
  String get analyticsWhy =>
      'Det visar oss vilka delar av appen som är värda att förbättra. Inget du gör här delas eller säljs, och du kan ändra dig i Inställningar när som helst.';

  @override
  String get analyticsAllow => 'Tillåt';

  @override
  String get analyticsDecline => 'Nej tack';

  @override
  String get termsOfService => 'Användarvillkor';

  @override
  String get addWidget => 'Widget på hemskärmen';

  @override
  String get addWidgetAction => 'Lägg till';

  @override
  String get addWidgetIosSteps =>
      'iOS låter inte en app lägga till sin egen widget. Tryck och håll på hemskärmen, tryck på Redigera, sedan Lägg till widget, och välj PowerBill.';

  @override
  String get gotIt => 'Uppfattat';

  @override
  String get sectionSupport => 'Support';

  @override
  String get rateApp => 'Betygsätt PowerBill';

  @override
  String get reportProblem => 'Rapportera ett problem';

  @override
  String get reportEmailSubject => 'PowerBill: problemrapport';

  @override
  String get reportEmailBody =>
      'Beskriv vad som hände, och vad du förväntade dig i stället.\n\n---\nRaderna nedan hjälper till att identifiera bygget. Behåll dem gärna.\n';

  @override
  String get reportEmailUnavailable =>
      'Ingen e-postapp är konfigurerad på den här enheten.';

  @override
  String get discoverTitle => 'Det här gör PowerBill';

  @override
  String get discoverSubtitle => 'Allt appen kan, samlat på ett ställe.';

  @override
  String get discoverEntry => 'Funktioner';

  @override
  String get discoverNowDetail =>
      'Priset just nu, och om det är lågt, normalt eller högt för i dag.';

  @override
  String get discoverForecastDetail =>
      'Varje timme på dygnet som diagram, med hela listan under.';

  @override
  String get discoverBestHoursDetail =>
      'Billigaste passet för tvättmaskin, diskmaskin eller torktumlare, och vad det sparar.';

  @override
  String get discoverCompareDetail =>
      'Det reglerade priset mot spotmarknaden, sida vid sida.';

  @override
  String get discoverHistoryDetail =>
      'Tidigare dagar och månader, så att du ser hur i dag står sig.';

  @override
  String get discoverNotificationsDetail =>
      'Aviseringar när dygnets billigaste timme börjar, när bästa passet för ett långt program börjar, eller innan priset stiger kraftigt.';

  @override
  String get discoverWidgetDetail =>
      'Dagens pris på hemskärmen, utan att öppna appen.';

  @override
  String get discoverColorVisionDetail =>
      'Färgar om prisnivåerna för åtta sorters färgseende, och låter aldrig färgen ensam bära betydelsen.';

  @override
  String get discoverGlassDetail =>
      'Frostade fält som låter priserna skina igenom, på iOS.';

  @override
  String get discoverHapticsDetail =>
      'Håll in priset för att känna dagens nivå knackad i morse.';

  @override
  String get bandHapticHint => 'Håll in för att känna nivån';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band är $morse i morse';
  }

  @override
  String get bandCheapLetter => 'L';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Aktuellt pris $price, $band för i dag';
  }

  @override
  String get a11yBandCheap => 'lågt';

  @override
  String get a11yBandAverage => 'normalt';

  @override
  String get a11yBandAbove => 'över snittet';

  @override
  String get a11yChart =>
      'Diagram över dagens priser timme för timme. Svep genom listan nedanför för varje timme.';

  @override
  String get a11yRefresh => 'Ladda om dagens priser';

  @override
  String get bandHapticTitle => 'Känn priset';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'dygnets dyraste';

  @override
  String get romania => 'Rumänien';

  @override
  String get saudiArabia => 'Saudiarabien';

  @override
  String costRenderedWithTax(String price) {
    return '$price (inkl. moms)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (exkl. moms)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (inkl. moms)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (exkl. moms)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'I dag från $low till $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Nu, $period';
  }

  @override
  String get pricesExcludeTax => 'Priserna visas exklusive moms.';

  @override
  String get hapticTitle => 'Känna priset?';

  @override
  String get hapticWhat =>
      'Håll in priset på startskärmen så knackar PowerBill ut dagens nivå i morse, en enda bokstav, under en sekund.';

  @override
  String get hapticWhy =>
      'Nivån bärs annars av en färg, ett ord och en stapel, allt kräver ögon. Det här är samma sak genom känseln, att kolla i dörren.';

  @override
  String get hapticEnable => 'Slå på';

  @override
  String get hapticSkip => 'Inte nu';

  @override
  String get hapticSetting => 'Haptisk prissignal';

  @override
  String get alertCheapestHourTitle => 'Billigaste timmen';

  @override
  String get alertCheapestHourBody => 'Dygnets billigaste timme börjar nu.';

  @override
  String get alertCheapestWindowTitle => 'Bästa passet';

  @override
  String get alertCheapestWindowBody =>
      'Bästa tiden för tvätt eller torktumlare börjar nu.';

  @override
  String get alertPriceSpikeTitle => 'Priset stiger snart';

  @override
  String get alertPriceSpikeBody => 'Priset stiger kraftigt under nästa timme.';

  @override
  String get alertBelowThresholdTitle => 'Under ditt pris';

  @override
  String get alertBelowThresholdBody =>
      'Priset har sjunkit till beloppet du valde.';

  @override
  String get alertThresholdDecrease => 'Sänk priset';

  @override
  String get alertThresholdIncrease => 'Höj priset';

  @override
  String get applianceAdd => 'Lägg till';

  @override
  String get applianceNewTitle => 'Lägg till en apparat';

  @override
  String get applianceNameLabel => 'Namn';

  @override
  String get applianceWattsLabel => 'Watt';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min till $max W';
  }

  @override
  String get applianceRunLabel => 'Hur länge den går';

  @override
  String get applianceSave => 'Spara';

  @override
  String get widgetCheapestToday => 'Billigast idag';

  @override
  String get countdownStart => 'Följ på låsskärmen';

  @override
  String get countdownStop => 'Sluta följa';

  @override
  String get countdownWaiting => 'Billiga timmar kommer';

  @override
  String get countdownRunning => 'Billiga timmar nu';

  @override
  String get ranIt => 'Jag körde den';

  @override
  String get ranItDone => 'Registrerat';

  @override
  String get thisMonthTitle => 'Den här månaden';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count körningar registrerade',
      one: '$count körning registrerad',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'De kostade $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € mindre än de dyraste timmarna';
  }

  @override
  String get thisMonthBasis =>
      'Mot det dyraste tidsfönstret av samma längd, varje dag';

  @override
  String get yourTariffTitle => 'Ditt avtal';

  @override
  String get yourTariffInvite =>
      'Berätta vad du betalar så jämför vi med PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Inte tillräckligt många dagar att jämföra ännu.';

  @override
  String get yourTariffAdd => 'Lägg till mitt avtal';

  @override
  String get yourTariffEdit => 'Ändra';

  @override
  String yourTariffDearer(String gap) {
    return 'Ditt kostar $gap €/kWh mer';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Ditt kostar $gap €/kWh mindre';
  }

  @override
  String get yourTariffLevel => 'De två är jämna';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Ditt $mine, PVPC $market, per kWh före skatt';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Över $days dagar, med samma förbrukning varje timme';
  }

  @override
  String get yourTariffSheetTitle => 'Vad du betalar';

  @override
  String get yourTariffBanded => 'Tre priser per period';

  @override
  String get yourTariffBandedHint => 'För ett 2.0TD-avtal';

  @override
  String get yourTariffFlat => 'Pris per kWh';

  @override
  String get yourTariffPunta => 'Topp (punta)';

  @override
  String get yourTariffLlano => 'Mellan (llano)';

  @override
  String get yourTariffValle => 'Låg (valle)';

  @override
  String get yourTariffBeforeTax => 'Före skatt';

  @override
  String get yourTariffForget => 'Glöm mitt avtal';

  @override
  String get chargeTitle => 'Ladda bilen';

  @override
  String get chargeOpen => 'Planera en laddning';

  @override
  String get chargeSubtitle =>
      'De billigaste timmarna före din deadline, även om de inte följer på varandra.';

  @override
  String get chargeTarget => 'Energi som behövs (kWh)';

  @override
  String get chargePower => 'Laddarens effekt (kW)';

  @override
  String get chargeReadyBy => 'Klar till';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Ger $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit i snitt';
  }

  @override
  String chargeShort(String energy) {
    return '$energy kWh saknas till dess';
  }

  @override
  String get sectionPrices => 'Priser';

  @override
  String get seriesLabel => 'PVPC-serie';

  @override
  String get seriesMainland => 'Fastlandet, Kanarieöarna och Balearerna';

  @override
  String get seriesMainlandHint => 'Ett publicerat pris för alla tre';

  @override
  String get seriesCeutaHint => 'Har ett eget publicerat pris';

  @override
  String get generationTitle => 'Elnätet idag';

  @override
  String generationRenewable(String share) {
    return '$share förnybart';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily => 'För hela dagen. Timvärden publiceras inte.';

  @override
  String get sharePlan => 'Dela planen';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: $from till $to, cirka $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Billigaste timmen i morgon';

  @override
  String get alertTomorrowHint => 'Kvällen då de publiceras';

  @override
  String get digestTitle => 'Din vecka';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count körningar, $cost €.',
      one: '$count körning, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days dagar i rad.';
  }

  @override
  String get digestSwitch => 'Veckosammanfattning';

  @override
  String get digestHint => 'På söndagskvällen, vad du har kört';

  @override
  String get updateTitle => 'En ny version finns tillgänglig';

  @override
  String get updateBody =>
      'Den här versionen är inte längre den senaste. Uppdateringen ger de senaste rättningarna och förbättringarna.';

  @override
  String updateVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updateNow => 'Uppdatera';

  @override
  String get updateLater => 'Senare';

  @override
  String get tomorrowAverageLabel => 'I morgon, i snitt';

  @override
  String tomorrowPendingValue(String time) {
    return 'Efter $time';
  }

  @override
  String get tomorrowPendingDetail => 'När morgondagens priser publiceras';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % billigare än i dag';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % dyrare än i dag';
  }

  @override
  String get tomorrowLevel => 'Ungefär som i dag';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Billigast: $period';
  }

  @override
  String get windowCostLabel => 'Kostar ungefär';

  @override
  String get windowSavingLabel => 'Sparar ungefär';

  @override
  String get windowSavingDetail => 'jämfört med den dyraste perioden';

  @override
  String get quietHoursTitle => 'Tysta timmar';

  @override
  String get quietHoursHint =>
      'Aviseringar kommer fortfarande, utan ljud eller vibration';

  @override
  String get quietHoursFrom => 'Från';

  @override
  String get quietHoursUntil => 'Till';

  @override
  String get notificationShow => 'Visa';

  @override
  String startNowUntil(String end) {
    return 'Starta nu, billigt till $end';
  }

  @override
  String get cheapestStillToCome => 'Billigast framöver';

  @override
  String get pricesIncludeTax => 'Priserna visas inklusive moms.';

  @override
  String get compareTaxNote =>
      'Tariffpriserna visas inklusive moms. Spotmarknaden visas exklusive moms.';

  @override
  String sameAsSourceToday(String source) {
    return 'Samma priser som $source i dag';
  }
}
