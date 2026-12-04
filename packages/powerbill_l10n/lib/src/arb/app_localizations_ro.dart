// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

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
    return '$cost $currency (cu TVA)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (fără TVA)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'de la $fromString la $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Setări';

  @override
  String get openSourceLicenses => 'Licențe open source';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Toate drepturile rezervate.';

  @override
  String get detailBrief =>
      'PowerBill este un instrument puternic pentru urmărirea și analiza consumului tău de energie. Îți arată în detaliu tiparele de consum și te ajută să iei decizii în cunoștință de cauză.';

  @override
  String get language => 'Limbă';

  @override
  String get ukrainian => 'Ucraina';

  @override
  String get polish => 'Polonia';

  @override
  String get unitedKingdom => 'Regatul Unit';

  @override
  String get valencian => 'Valenciană';

  @override
  String get catalan => 'Catalană';

  @override
  String get asturian => 'Asturiană';

  @override
  String get basque => 'Bască';

  @override
  String get galician => 'Galiciană';

  @override
  String get usa => 'SUA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'Spania';

  @override
  String get germany => 'Germania';

  @override
  String get france => 'Franța';

  @override
  String get portugal => 'Portugalia';

  @override
  String get russia => 'Rusia';

  @override
  String get japan => 'Japonia';

  @override
  String get china => 'China';

  @override
  String get korea => 'Coreea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brazilia';

  @override
  String get mexico => 'Mexic';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Columbia';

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
  String get dominicanRepublic => 'Rep. Dom.';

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
  String get trinidadAndTobago => 'Tr. și Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suedia';

  @override
  String get norway => 'Norvegia';

  @override
  String get denmark => 'Danemarca';

  @override
  String get finland => 'Finlanda';

  @override
  String get iceland => 'Islanda';

  @override
  String get turkey => 'Turcia';

  @override
  String get belgium => 'Belgia';

  @override
  String get switzerland => 'Elveția';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thailanda';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Coreea de Sud';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonezia';

  @override
  String get netherlands => 'Țările de Jos';

  @override
  String get changeLanguage => 'Schimbă limba';

  @override
  String get selectLanguage => 'Alege limba';

  @override
  String get theme => 'Temă';

  @override
  String get changeTheme => 'Schimbă tema';

  @override
  String get selectTheme => 'Alege tema';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Schimbă fontul';

  @override
  String get selectFont => 'Alege fontul';

  @override
  String get colorBlindness => 'Vederea culorilor';

  @override
  String get selectColorBlindness => 'Alege modul pentru daltonism';

  @override
  String get changeColorBlindness => 'Schimbă modul pentru daltonism';

  @override
  String get color => 'Culoare';

  @override
  String get changeColor => 'Schimbă culoarea';

  @override
  String get selectColor => 'Alege culoarea';

  @override
  String get none => 'Niciunul';

  @override
  String get protanopia => 'Protanopie';

  @override
  String get deuteranopia => 'Deuteranopie';

  @override
  String get tritanopia => 'Tritanopie';

  @override
  String get achromatopsia => 'Acromatopsie';

  @override
  String get achromatomaly => 'Acromatomalie';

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
      'Setările de notificare nu au putut fi accesate. Vom încerca din nou data viitoare când deschizi acest ecran.';

  @override
  String get peakTime => 'Oră de vârf';

  @override
  String get detailPeakTime => 'Prețul este peste medie.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Colectarea și utilizarea datelor';

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Refuz';

  @override
  String get update => 'Actualizează';

  @override
  String get dayPrices => 'Prețurile zilei';

  @override
  String get chronologicalPrice => 'Prețul pe ore';

  @override
  String get history => 'Istoric';

  @override
  String get historySubtitle =>
      'Răsfoiește zilele trecute. Atinge una pentru detalii complete.';

  @override
  String get monthAverage => 'Media lunii';

  @override
  String get cheapestDay => 'Cea mai ieftină zi';

  @override
  String get dearestDay => 'Cea mai scumpă zi';

  @override
  String get noHistoryForMonth => 'Niciun preț publicat pentru luna aceasta.';

  @override
  String get previousMonth => 'Luna anterioară';

  @override
  String get nextMonth => 'Luna următoare';

  @override
  String get todayBadge => 'Azi';

  @override
  String get cheaperLegend => 'Mai ieftin';

  @override
  String get dearerLegend => 'Mai scump';

  @override
  String get bestHours => 'Cele mai bune ore';

  @override
  String get bestHoursSubtitle => 'Cel mai ieftin moment să o pornești';

  @override
  String get compareSources => 'Compară';

  @override
  String get compareSourcesSubtitle => 'Tarif reglementat față de piața angro';

  @override
  String get washingMachine => 'Mașină de spălat';

  @override
  String get dishwasher => 'Mașină de spălat vase';

  @override
  String get tumbleDryer => 'Uscător de rufe';

  @override
  String get waterHeater => 'Boiler';

  @override
  String get electricCar => 'Mașină electrică';

  @override
  String recommendedSlot(String start) {
    return 'Pornește la $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'de la $start la $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Aproximativ $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimare, presupunând circa $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Economisești circa $amount € față de intervalul cel mai scump';
  }

  @override
  String get otherGoodSlots => 'Alte intervale bune';

  @override
  String get tomorrowBadge => 'Mâine';

  @override
  String get paidToUse => 'În acest interval prețul coboară sub zero';

  @override
  String get noWindowAvailable =>
      'Nu mai sunt destule ore publicate azi pentru asta. Încearcă un program mai scurt sau revino când apar prețurile de mâine.';

  @override
  String get noPricesYet =>
      'Niciun preț salvat încă. Reconectează-te și reîmprospătează.';

  @override
  String get averagePriceLabel => 'Medie';

  @override
  String get cheapestLabel => 'Cel mai ieftin';

  @override
  String get dearestLabel => 'Cel mai scump';

  @override
  String intervalsPublished(int count) {
    return '$count intervale';
  }

  @override
  String get regulatedTariff => 'Reglementat';

  @override
  String get wholesaleMarket => 'Angro';

  @override
  String get defaultSourceBadge => 'Implicit';

  @override
  String get noDataPublished => 'Nimic publicat pentru ziua aceasta';

  @override
  String get compareExplainer =>
      'Tariful reglementat (PVPC) este cel plătit de majoritatea locuințelor. Piața angro este ce încasează producătorii: variază mai mult și poate coborî sub zero când producția solară este mare.';

  @override
  String get retry => 'Încearcă din nou';

  @override
  String get badRequest => 'Cererea nu a fost validă.';

  @override
  String get somethingWentWrong =>
      'Serviciul de prețuri nu a putut fi contactat.';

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
  String get light => 'Luminoasă';

  @override
  String get dark => 'Întunecată';

  @override
  String get system => 'Sistem';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Face barele mate, ca să se vadă ce trece în spatele lor. Revine la opac cu Reducere transparență sau Creștere contrast.';

  @override
  String get bandCheap => 'Scăzut';

  @override
  String get bandAverage => 'Mediu';

  @override
  String get bandAbove => 'Ridicat';

  @override
  String get bandTop => 'Vârf';

  @override
  String get widgetNoData => 'Încă niciun preț';

  @override
  String get sectionAppearance => 'Aspect';

  @override
  String get sectionNotifications => 'Notificări';

  @override
  String get sectionPrivacy => 'Confidențialitate';

  @override
  String get sectionAbout => 'Despre';

  @override
  String get nowLabel => 'Acum';

  @override
  String get privacyPolicy => 'Politica de confidențialitate';

  @override
  String get privacyPolicyUnavailable =>
      'Politica de confidențialitate nu a putut fi încărcată. Verifică conexiunea și încearcă din nou.';

  @override
  String get analyticsTitle => 'Ne ajuți să îmbunătățim PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill nu are conturi. Nu îți colectăm niciodată numele, adresa de e-mail sau locația.';

  @override
  String get analyticsWhat =>
      'Dacă permiți, numărăm ce ecrane sunt deschise și cât de des, legat de un identificator aleatoriu al acestei instalări, niciodată de tine.';

  @override
  String get analyticsCrashes =>
      'Dacă permiți, o închidere neașteptată trimite și un raport cu versiunea aplicației, limba și seria de prețuri, ca să o putem repara.';

  @override
  String get analyticsWhy =>
      'Ne arată ce părți ale aplicației merită îmbunătățite. Nimic din ce faci aici nu este partajat sau vândut, iar te poți răzgândi oricând în Setări.';

  @override
  String get analyticsAllow => 'Permit';

  @override
  String get analyticsDecline => 'Nu, mulțumesc';

  @override
  String get termsOfService => 'Termeni și condiții';

  @override
  String get addWidget => 'Widget pe ecranul principal';

  @override
  String get addWidgetAction => 'Adaugă';

  @override
  String get addWidgetIosSteps =>
      'iOS nu permite unei aplicații să își adauge singură widgetul. Ține apăsat pe ecranul principal, atinge Editează, apoi Adaugă widget și alege PowerBill.';

  @override
  String get gotIt => 'Am înțeles';

  @override
  String get sectionSupport => 'Asistență';

  @override
  String get rateApp => 'Evaluează PowerBill';

  @override
  String get reportProblem => 'Raportează o problemă';

  @override
  String get reportEmailSubject => 'PowerBill: raportarea unei probleme';

  @override
  String get reportEmailBody =>
      'Descrie ce s-a întâmplat și ce te așteptai să se întâmple.\n\n---\nRândurile de mai jos ajută la identificarea versiunii. Te rugăm să le păstrezi.\n';

  @override
  String get reportEmailUnavailable =>
      'Pe acest dispozitiv nu este configurată nicio aplicație de e-mail.';

  @override
  String get discoverTitle => 'Ce face PowerBill';

  @override
  String get discoverSubtitle => 'Tot ce poate aplicația, într-un singur loc.';

  @override
  String get discoverEntry => 'Funcții';

  @override
  String get discoverNowDetail =>
      'Prețul chiar acum și dacă e scăzut, mediu sau ridicat pentru azi.';

  @override
  String get discoverForecastDetail =>
      'Fiecare oră a zilei ca grafic, cu lista completă dedesubt.';

  @override
  String get discoverBestHoursDetail =>
      'Cel mai ieftin interval pentru mașina de spălat, mașina de vase sau uscător, și cât economisești.';

  @override
  String get discoverCompareDetail =>
      'Tariful reglementat față în față cu piața angro.';

  @override
  String get discoverHistoryDetail =>
      'Zile și luni trecute, ca să vezi cum se situează ziua de azi.';

  @override
  String get discoverNotificationsDetail =>
      'Notificări când începe cea mai ieftină oră, când începe cel mai bun interval pentru un ciclu lung sau înainte ca prețul să crească puternic.';

  @override
  String get discoverWidgetDetail =>
      'Prețul de azi pe ecranul principal, fără să deschizi aplicația.';

  @override
  String get discoverColorVisionDetail =>
      'Recolorează intervalele de preț pentru opt tipuri de vedere a culorilor și nu lasă niciodată culoarea singură să poarte sensul.';

  @override
  String get discoverGlassDetail =>
      'Bare mate prin care se văd prețurile, pe iOS.';

  @override
  String get discoverHapticsDetail =>
      'Ține apăsat pe preț ca să simți nivelul de azi bătut în cod Morse.';

  @override
  String get bandHapticHint => 'Ține apăsat ca să simți nivelul';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band este $morse în Morse';
  }

  @override
  String get bandCheapLetter => 'S';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'R';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Prețul actual $price, $band pentru azi';
  }

  @override
  String get a11yBandCheap => 'scăzut';

  @override
  String get a11yBandAverage => 'mediu';

  @override
  String get a11yBandAbove => 'peste medie';

  @override
  String get a11yChart =>
      'Grafic cu prețurile de azi, oră de oră. Parcurge lista de mai jos pentru fiecare oră.';

  @override
  String get a11yRefresh => 'Reîncarcă prețurile de azi';

  @override
  String get bandHapticTitle => 'Simte prețul';

  @override
  String get bandTopLetter => 'V';

  @override
  String get a11yBandTop => 'cel mai scump din zi';

  @override
  String get romania => 'România';

  @override
  String get saudiArabia => 'Arabia Saudită';

  @override
  String costRenderedWithTax(String price) {
    return '$price (cu TVA)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (fără TVA)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (cu TVA)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (fără TVA)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Azi de la $low la $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Acum, $period';
  }

  @override
  String get pricesExcludeTax => 'Prețurile afișate nu includ taxele.';

  @override
  String get hapticTitle => 'Simți prețul?';

  @override
  String get hapticWhat =>
      'Ține apăsat pe preț în ecranul principal și PowerBill bate nivelul de azi în cod Morse: o singură literă, sub o secundă.';

  @override
  String get hapticWhy =>
      'Nivelul e purtat altfel de o culoare, un cuvânt și o bară, toate cer ochii. Aceasta e aceeași informație prin atingere, de verificat chiar în ușă.';

  @override
  String get hapticEnable => 'Activează';

  @override
  String get hapticSkip => 'Nu acum';

  @override
  String get hapticSetting => 'Semnal haptic pentru preț';

  @override
  String get alertCheapestHourTitle => 'Cea mai ieftină oră';

  @override
  String get alertCheapestHourBody => 'Începe acum cea mai ieftină oră din zi.';

  @override
  String get alertCheapestWindowTitle => 'Cel mai bun interval';

  @override
  String get alertCheapestWindowBody =>
      'Începe acum cel mai bun interval pentru mașina de spălat sau uscător.';

  @override
  String get alertPriceSpikeTitle => 'Prețul urcă în curând';

  @override
  String get alertPriceSpikeBody => 'Prețul crește puternic în ora următoare.';

  @override
  String get alertBelowThresholdTitle => 'Sub prețul tău';

  @override
  String get alertBelowThresholdBody =>
      'Prețul a scăzut la valoarea pe care ai stabilit-o.';

  @override
  String get alertThresholdDecrease => 'Scade prețul';

  @override
  String get alertThresholdIncrease => 'Crește prețul';

  @override
  String get applianceAdd => 'Adaugă';

  @override
  String get applianceNewTitle => 'Adaugă un aparat';

  @override
  String get applianceNameLabel => 'Nume';

  @override
  String get applianceWattsLabel => 'Wați';

  @override
  String applianceWattsRange(String min, String max) {
    return 'De la $min la $max W';
  }

  @override
  String get applianceRunLabel => 'Cât durează';

  @override
  String get applianceSave => 'Salvează';

  @override
  String get widgetCheapestToday => 'Cel mai ieftin azi';

  @override
  String get countdownStart => 'Urmărește pe ecranul blocat';

  @override
  String get countdownStop => 'Oprește urmărirea';

  @override
  String get countdownWaiting => 'Vin orele ieftine';

  @override
  String get countdownRunning => 'Ore ieftine acum';

  @override
  String get ranIt => 'L-am pornit';

  @override
  String get ranItDone => 'Înregistrat';

  @override
  String get thisMonthTitle => 'Luna aceasta';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de porniri înregistrate',
      few: '$count porniri înregistrate',
      one: '$count pornire înregistrată',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Au costat $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € mai puțin decât la orele cele mai scumpe';
  }

  @override
  String get thisMonthBasis =>
      'Față de intervalul cel mai scump de aceeași durată, în fiecare zi';

  @override
  String get yourTariffTitle => 'Tariful tău';

  @override
  String get yourTariffInvite =>
      'Spune-ne cât plătești și îl comparăm cu PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Încă nu sunt destule zile pentru comparație.';

  @override
  String get yourTariffAdd => 'Adaugă tariful meu';

  @override
  String get yourTariffEdit => 'Editează';

  @override
  String yourTariffDearer(String gap) {
    return 'Al tău costă $gap €/kWh mai mult';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Al tău costă $gap €/kWh mai puțin';
  }

  @override
  String get yourTariffLevel => 'Sunt la egalitate';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Al tău $mine, PVPC $market, pe kWh fără taxe';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Pe $days zile, presupunând același consum în fiecare oră';
  }

  @override
  String get yourTariffSheetTitle => 'Cât plătești';

  @override
  String get yourTariffBanded => 'Trei prețuri pe perioade';

  @override
  String get yourTariffBandedHint => 'Pentru un contract 2.0TD';

  @override
  String get yourTariffFlat => 'Preț pe kWh';

  @override
  String get yourTariffPunta => 'Vârf (punta)';

  @override
  String get yourTariffLlano => 'Mediu (llano)';

  @override
  String get yourTariffValle => 'Gol (valle)';

  @override
  String get yourTariffBeforeTax => 'Fără taxe';

  @override
  String get yourTariffForget => 'Uită tariful meu';

  @override
  String get chargeTitle => 'Încarcă mașina';

  @override
  String get chargeOpen => 'Planifică o încărcare';

  @override
  String get chargeSubtitle =>
      'Cele mai ieftine ore înainte de termenul tău, chiar dacă nu sunt consecutive.';

  @override
  String get chargeTarget => 'Energie necesară (kWh)';

  @override
  String get chargePower => 'Puterea încărcătorului (kW)';

  @override
  String get chargeReadyBy => 'Gata la';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Livrează $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit în medie';
  }

  @override
  String chargeShort(String energy) {
    return 'Lipsesc $energy kWh până atunci';
  }

  @override
  String get sectionPrices => 'Prețuri';

  @override
  String get seriesLabel => 'Seria PVPC';

  @override
  String get seriesMainland => 'Peninsula, Canare și Baleare';

  @override
  String get seriesMainlandHint => 'Un singur preț publicat pentru toate trei';

  @override
  String get seriesCeutaHint => 'Are propriul preț publicat';

  @override
  String get generationTitle => 'Rețeaua azi';

  @override
  String generationRenewable(String share) {
    return '$share regenerabil';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams pe kWh';
  }

  @override
  String get generationDaily =>
      'Pentru toată ziua. Datele orare nu sunt publicate.';

  @override
  String get sharePlan => 'Distribuie planul';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: de la $from la $to, circa $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Cea mai ieftină oră de mâine';

  @override
  String get alertTomorrowHint => 'În seara în care sunt publicate';

  @override
  String get digestTitle => 'Săptămâna ta';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de porniri, $cost €.',
      few: '$count porniri, $cost €.',
      one: '$count pornire, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days zile la rând.';
  }

  @override
  String get digestSwitch => 'Rezumat săptămânal';

  @override
  String get digestHint => 'Duminică seara, ce ai pornit';

  @override
  String get updateTitle => 'O versiune nouă este disponibilă';

  @override
  String get updateBody =>
      'Această versiune nu mai este cea mai recentă. Actualizarea aduce ultimele corecturi și îmbunătățiri.';

  @override
  String updateVersion(String version) {
    return 'Versiunea $version';
  }

  @override
  String get updateNow => 'Actualizează';

  @override
  String get updateLater => 'Mai târziu';

  @override
  String get tomorrowAverageLabel => 'Mâine, în medie';

  @override
  String tomorrowPendingValue(String time) {
    return 'După ora $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Când se publică prețurile pentru a doua zi';

  @override
  String tomorrowBelow(String percent) {
    return 'Cu $percent% mai ieftin decât azi';
  }

  @override
  String tomorrowAbove(String percent) {
    return 'Cu $percent% mai scump decât azi';
  }

  @override
  String get tomorrowLevel => 'Cam la fel ca azi';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Cel mai ieftin: $period';
  }

  @override
  String get windowCostLabel => 'Costă aproximativ';

  @override
  String get windowSavingLabel => 'Economisești aproximativ';

  @override
  String get windowSavingDetail => 'față de intervalul cel mai scump';

  @override
  String get quietHoursTitle => 'Ore de liniște';

  @override
  String get quietHoursHint =>
      'Alertele sosesc în continuare, fără sunet sau vibrație';

  @override
  String get quietHoursFrom => 'De la';

  @override
  String get quietHoursUntil => 'Până la';

  @override
  String get notificationShow => 'Arată';

  @override
  String startNowUntil(String end) {
    return 'Pornește acum, ieftin până la $end';
  }

  @override
  String get cheapestStillToCome => 'Cel mai ieftin de acum';

  @override
  String get pricesIncludeTax => 'Prețurile afișate includ taxele.';

  @override
  String get compareTaxNote =>
      'Tarifele includ taxele. Piața angro este afișată fără taxe.';

  @override
  String sameAsSourceToday(String source) {
    return 'Azi, aceleași prețuri ca $source';
  }
}

/// The translations for Romanian Moldavian Moldovan, as used in Romania (`ro_RO`).
class AppLocalizationsRoRo extends AppLocalizationsRo {
  AppLocalizationsRoRo() : super('ro_RO');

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
    return '$cost $currency (cu TVA)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (fără TVA)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'de la $fromString la $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Setări';

  @override
  String get openSourceLicenses => 'Licențe open source';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Toate drepturile rezervate.';

  @override
  String get detailBrief =>
      'PowerBill este un instrument puternic pentru urmărirea și analiza consumului tău de energie. Îți arată în detaliu tiparele de consum și te ajută să iei decizii în cunoștință de cauză.';

  @override
  String get language => 'Limbă';

  @override
  String get ukrainian => 'Ucraina';

  @override
  String get polish => 'Polonia';

  @override
  String get unitedKingdom => 'Regatul Unit';

  @override
  String get valencian => 'Valenciană';

  @override
  String get catalan => 'Catalană';

  @override
  String get asturian => 'Asturiană';

  @override
  String get basque => 'Bască';

  @override
  String get galician => 'Galiciană';

  @override
  String get usa => 'SUA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'Spania';

  @override
  String get germany => 'Germania';

  @override
  String get france => 'Franța';

  @override
  String get portugal => 'Portugalia';

  @override
  String get russia => 'Rusia';

  @override
  String get japan => 'Japonia';

  @override
  String get china => 'China';

  @override
  String get korea => 'Coreea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brazilia';

  @override
  String get mexico => 'Mexic';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Columbia';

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
  String get dominicanRepublic => 'Rep. Dom.';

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
  String get trinidadAndTobago => 'Tr. și Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suedia';

  @override
  String get norway => 'Norvegia';

  @override
  String get denmark => 'Danemarca';

  @override
  String get finland => 'Finlanda';

  @override
  String get iceland => 'Islanda';

  @override
  String get turkey => 'Turcia';

  @override
  String get belgium => 'Belgia';

  @override
  String get switzerland => 'Elveția';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thailanda';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Coreea de Sud';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonezia';

  @override
  String get netherlands => 'Țările de Jos';

  @override
  String get changeLanguage => 'Schimbă limba';

  @override
  String get selectLanguage => 'Alege limba';

  @override
  String get theme => 'Temă';

  @override
  String get changeTheme => 'Schimbă tema';

  @override
  String get selectTheme => 'Alege tema';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Schimbă fontul';

  @override
  String get selectFont => 'Alege fontul';

  @override
  String get colorBlindness => 'Vederea culorilor';

  @override
  String get selectColorBlindness => 'Alege modul pentru daltonism';

  @override
  String get changeColorBlindness => 'Schimbă modul pentru daltonism';

  @override
  String get color => 'Culoare';

  @override
  String get changeColor => 'Schimbă culoarea';

  @override
  String get selectColor => 'Alege culoarea';

  @override
  String get none => 'Niciunul';

  @override
  String get protanopia => 'Protanopie';

  @override
  String get deuteranopia => 'Deuteranopie';

  @override
  String get tritanopia => 'Tritanopie';

  @override
  String get achromatopsia => 'Acromatopsie';

  @override
  String get achromatomaly => 'Acromatomalie';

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
      'Setările de notificare nu au putut fi accesate. Vom încerca din nou data viitoare când deschizi acest ecran.';

  @override
  String get peakTime => 'Oră de vârf';

  @override
  String get detailPeakTime => 'Prețul este peste medie.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Colectarea și utilizarea datelor';

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Refuz';

  @override
  String get update => 'Actualizează';

  @override
  String get dayPrices => 'Prețurile zilei';

  @override
  String get chronologicalPrice => 'Prețul pe ore';

  @override
  String get history => 'Istoric';

  @override
  String get historySubtitle =>
      'Răsfoiește zilele trecute. Atinge una pentru detalii complete.';

  @override
  String get monthAverage => 'Media lunii';

  @override
  String get cheapestDay => 'Cea mai ieftină zi';

  @override
  String get dearestDay => 'Cea mai scumpă zi';

  @override
  String get noHistoryForMonth => 'Niciun preț publicat pentru luna aceasta.';

  @override
  String get previousMonth => 'Luna anterioară';

  @override
  String get nextMonth => 'Luna următoare';

  @override
  String get todayBadge => 'Azi';

  @override
  String get cheaperLegend => 'Mai ieftin';

  @override
  String get dearerLegend => 'Mai scump';

  @override
  String get bestHours => 'Cele mai bune ore';

  @override
  String get bestHoursSubtitle => 'Cel mai ieftin moment să o pornești';

  @override
  String get compareSources => 'Compară';

  @override
  String get compareSourcesSubtitle => 'Tarif reglementat față de piața angro';

  @override
  String get washingMachine => 'Mașină de spălat';

  @override
  String get dishwasher => 'Mașină de spălat vase';

  @override
  String get tumbleDryer => 'Uscător de rufe';

  @override
  String get waterHeater => 'Boiler';

  @override
  String get electricCar => 'Mașină electrică';

  @override
  String recommendedSlot(String start) {
    return 'Pornește la $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'de la $start la $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Aproximativ $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimare, presupunând circa $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Economisești circa $amount € față de intervalul cel mai scump';
  }

  @override
  String get otherGoodSlots => 'Alte intervale bune';

  @override
  String get tomorrowBadge => 'Mâine';

  @override
  String get paidToUse => 'În acest interval prețul coboară sub zero';

  @override
  String get noWindowAvailable =>
      'Nu mai sunt destule ore publicate azi pentru asta. Încearcă un program mai scurt sau revino când apar prețurile de mâine.';

  @override
  String get noPricesYet =>
      'Niciun preț salvat încă. Reconectează-te și reîmprospătează.';

  @override
  String get averagePriceLabel => 'Medie';

  @override
  String get cheapestLabel => 'Cel mai ieftin';

  @override
  String get dearestLabel => 'Cel mai scump';

  @override
  String intervalsPublished(int count) {
    return '$count intervale';
  }

  @override
  String get regulatedTariff => 'Reglementat';

  @override
  String get wholesaleMarket => 'Angro';

  @override
  String get defaultSourceBadge => 'Implicit';

  @override
  String get noDataPublished => 'Nimic publicat pentru ziua aceasta';

  @override
  String get compareExplainer =>
      'Tariful reglementat (PVPC) este cel plătit de majoritatea locuințelor. Piața angro este ce încasează producătorii: variază mai mult și poate coborî sub zero când producția solară este mare.';

  @override
  String get retry => 'Încearcă din nou';

  @override
  String get badRequest => 'Cererea nu a fost validă.';

  @override
  String get somethingWentWrong =>
      'Serviciul de prețuri nu a putut fi contactat.';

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
  String get light => 'Luminoasă';

  @override
  String get dark => 'Întunecată';

  @override
  String get system => 'Sistem';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Face barele mate, ca să se vadă ce trece în spatele lor. Revine la opac cu Reducere transparență sau Creștere contrast.';

  @override
  String get bandCheap => 'Scăzut';

  @override
  String get bandAverage => 'Mediu';

  @override
  String get bandAbove => 'Ridicat';

  @override
  String get bandTop => 'Vârf';

  @override
  String get widgetNoData => 'Încă niciun preț';

  @override
  String get sectionAppearance => 'Aspect';

  @override
  String get sectionNotifications => 'Notificări';

  @override
  String get sectionPrivacy => 'Confidențialitate';

  @override
  String get sectionAbout => 'Despre';

  @override
  String get nowLabel => 'Acum';

  @override
  String get privacyPolicy => 'Politica de confidențialitate';

  @override
  String get privacyPolicyUnavailable =>
      'Politica de confidențialitate nu a putut fi încărcată. Verifică conexiunea și încearcă din nou.';

  @override
  String get analyticsTitle => 'Ne ajuți să îmbunătățim PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill nu are conturi. Nu îți colectăm niciodată numele, adresa de e-mail sau locația.';

  @override
  String get analyticsWhat =>
      'Dacă permiți, numărăm ce ecrane sunt deschise și cât de des, legat de un identificator aleatoriu al acestei instalări, niciodată de tine.';

  @override
  String get analyticsCrashes =>
      'Dacă permiți, o închidere neașteptată trimite și un raport cu versiunea aplicației, limba și seria de prețuri, ca să o putem repara.';

  @override
  String get analyticsWhy =>
      'Ne arată ce părți ale aplicației merită îmbunătățite. Nimic din ce faci aici nu este partajat sau vândut, iar te poți răzgândi oricând în Setări.';

  @override
  String get analyticsAllow => 'Permit';

  @override
  String get analyticsDecline => 'Nu, mulțumesc';

  @override
  String get termsOfService => 'Termeni și condiții';

  @override
  String get addWidget => 'Widget pe ecranul principal';

  @override
  String get addWidgetAction => 'Adaugă';

  @override
  String get addWidgetIosSteps =>
      'iOS nu permite unei aplicații să își adauge singură widgetul. Ține apăsat pe ecranul principal, atinge Editează, apoi Adaugă widget și alege PowerBill.';

  @override
  String get gotIt => 'Am înțeles';

  @override
  String get sectionSupport => 'Asistență';

  @override
  String get rateApp => 'Evaluează PowerBill';

  @override
  String get reportProblem => 'Raportează o problemă';

  @override
  String get reportEmailSubject => 'PowerBill: raportarea unei probleme';

  @override
  String get reportEmailBody =>
      'Descrie ce s-a întâmplat și ce te așteptai să se întâmple.\n\n---\nRândurile de mai jos ajută la identificarea versiunii. Te rugăm să le păstrezi.\n';

  @override
  String get reportEmailUnavailable =>
      'Pe acest dispozitiv nu este configurată nicio aplicație de e-mail.';

  @override
  String get discoverTitle => 'Ce face PowerBill';

  @override
  String get discoverSubtitle => 'Tot ce poate aplicația, într-un singur loc.';

  @override
  String get discoverEntry => 'Funcții';

  @override
  String get discoverNowDetail =>
      'Prețul chiar acum și dacă e scăzut, mediu sau ridicat pentru azi.';

  @override
  String get discoverForecastDetail =>
      'Fiecare oră a zilei ca grafic, cu lista completă dedesubt.';

  @override
  String get discoverBestHoursDetail =>
      'Cel mai ieftin interval pentru mașina de spălat, mașina de vase sau uscător, și cât economisești.';

  @override
  String get discoverCompareDetail =>
      'Tariful reglementat față în față cu piața angro.';

  @override
  String get discoverHistoryDetail =>
      'Zile și luni trecute, ca să vezi cum se situează ziua de azi.';

  @override
  String get discoverNotificationsDetail =>
      'Notificări când începe cea mai ieftină oră, când începe cel mai bun interval pentru un ciclu lung sau înainte ca prețul să crească puternic.';

  @override
  String get discoverWidgetDetail =>
      'Prețul de azi pe ecranul principal, fără să deschizi aplicația.';

  @override
  String get discoverColorVisionDetail =>
      'Recolorează intervalele de preț pentru opt tipuri de vedere a culorilor și nu lasă niciodată culoarea singură să poarte sensul.';

  @override
  String get discoverGlassDetail =>
      'Bare mate prin care se văd prețurile, pe iOS.';

  @override
  String get discoverHapticsDetail =>
      'Ține apăsat pe preț ca să simți nivelul de azi bătut în cod Morse.';

  @override
  String get bandHapticHint => 'Ține apăsat ca să simți nivelul';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band este $morse în Morse';
  }

  @override
  String get bandCheapLetter => 'S';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'R';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Prețul actual $price, $band pentru azi';
  }

  @override
  String get a11yBandCheap => 'scăzut';

  @override
  String get a11yBandAverage => 'mediu';

  @override
  String get a11yBandAbove => 'peste medie';

  @override
  String get a11yChart =>
      'Grafic cu prețurile de azi, oră de oră. Parcurge lista de mai jos pentru fiecare oră.';

  @override
  String get a11yRefresh => 'Reîncarcă prețurile de azi';

  @override
  String get bandHapticTitle => 'Simte prețul';

  @override
  String get bandTopLetter => 'V';

  @override
  String get a11yBandTop => 'cel mai scump din zi';

  @override
  String get romania => 'România';

  @override
  String get saudiArabia => 'Arabia Saudită';

  @override
  String costRenderedWithTax(String price) {
    return '$price (cu TVA)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (fără TVA)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (cu TVA)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (fără TVA)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Azi de la $low la $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Acum, $period';
  }

  @override
  String get pricesExcludeTax => 'Prețurile afișate nu includ taxele.';

  @override
  String get hapticTitle => 'Simți prețul?';

  @override
  String get hapticWhat =>
      'Ține apăsat pe preț în ecranul principal și PowerBill bate nivelul de azi în cod Morse: o singură literă, sub o secundă.';

  @override
  String get hapticWhy =>
      'Nivelul e purtat altfel de o culoare, un cuvânt și o bară, toate cer ochii. Aceasta e aceeași informație prin atingere, de verificat chiar în ușă.';

  @override
  String get hapticEnable => 'Activează';

  @override
  String get hapticSkip => 'Nu acum';

  @override
  String get hapticSetting => 'Semnal haptic pentru preț';

  @override
  String get alertCheapestHourTitle => 'Cea mai ieftină oră';

  @override
  String get alertCheapestHourBody => 'Începe acum cea mai ieftină oră din zi.';

  @override
  String get alertCheapestWindowTitle => 'Cel mai bun interval';

  @override
  String get alertCheapestWindowBody =>
      'Începe acum cel mai bun interval pentru mașina de spălat sau uscător.';

  @override
  String get alertPriceSpikeTitle => 'Prețul urcă în curând';

  @override
  String get alertPriceSpikeBody => 'Prețul crește puternic în ora următoare.';

  @override
  String get alertBelowThresholdTitle => 'Sub prețul tău';

  @override
  String get alertBelowThresholdBody =>
      'Prețul a scăzut la valoarea pe care ai stabilit-o.';

  @override
  String get alertThresholdDecrease => 'Scade prețul';

  @override
  String get alertThresholdIncrease => 'Crește prețul';

  @override
  String get applianceAdd => 'Adaugă';

  @override
  String get applianceNewTitle => 'Adaugă un aparat';

  @override
  String get applianceNameLabel => 'Nume';

  @override
  String get applianceWattsLabel => 'Wați';

  @override
  String applianceWattsRange(String min, String max) {
    return 'De la $min la $max W';
  }

  @override
  String get applianceRunLabel => 'Cât durează';

  @override
  String get applianceSave => 'Salvează';

  @override
  String get widgetCheapestToday => 'Cel mai ieftin azi';

  @override
  String get countdownStart => 'Urmărește pe ecranul blocat';

  @override
  String get countdownStop => 'Oprește urmărirea';

  @override
  String get countdownWaiting => 'Vin orele ieftine';

  @override
  String get countdownRunning => 'Ore ieftine acum';

  @override
  String get ranIt => 'L-am pornit';

  @override
  String get ranItDone => 'Înregistrat';

  @override
  String get thisMonthTitle => 'Luna aceasta';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de porniri înregistrate',
      few: '$count porniri înregistrate',
      one: '$count pornire înregistrată',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Au costat $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € mai puțin decât la orele cele mai scumpe';
  }

  @override
  String get thisMonthBasis =>
      'Față de intervalul cel mai scump de aceeași durată, în fiecare zi';

  @override
  String get yourTariffTitle => 'Tariful tău';

  @override
  String get yourTariffInvite =>
      'Spune-ne cât plătești și îl comparăm cu PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Încă nu sunt destule zile pentru comparație.';

  @override
  String get yourTariffAdd => 'Adaugă tariful meu';

  @override
  String get yourTariffEdit => 'Editează';

  @override
  String yourTariffDearer(String gap) {
    return 'Al tău costă $gap €/kWh mai mult';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Al tău costă $gap €/kWh mai puțin';
  }

  @override
  String get yourTariffLevel => 'Sunt la egalitate';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Al tău $mine, PVPC $market, pe kWh fără taxe';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Pe $days zile, presupunând același consum în fiecare oră';
  }

  @override
  String get yourTariffSheetTitle => 'Cât plătești';

  @override
  String get yourTariffBanded => 'Trei prețuri pe perioade';

  @override
  String get yourTariffBandedHint => 'Pentru un contract 2.0TD';

  @override
  String get yourTariffFlat => 'Preț pe kWh';

  @override
  String get yourTariffPunta => 'Vârf (punta)';

  @override
  String get yourTariffLlano => 'Mediu (llano)';

  @override
  String get yourTariffValle => 'Gol (valle)';

  @override
  String get yourTariffBeforeTax => 'Fără taxe';

  @override
  String get yourTariffForget => 'Uită tariful meu';

  @override
  String get chargeTitle => 'Încarcă mașina';

  @override
  String get chargeOpen => 'Planifică o încărcare';

  @override
  String get chargeSubtitle =>
      'Cele mai ieftine ore înainte de termenul tău, chiar dacă nu sunt consecutive.';

  @override
  String get chargeTarget => 'Energie necesară (kWh)';

  @override
  String get chargePower => 'Puterea încărcătorului (kW)';

  @override
  String get chargeReadyBy => 'Gata la';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Livrează $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit în medie';
  }

  @override
  String chargeShort(String energy) {
    return 'Lipsesc $energy kWh până atunci';
  }

  @override
  String get sectionPrices => 'Prețuri';

  @override
  String get seriesLabel => 'Seria PVPC';

  @override
  String get seriesMainland => 'Peninsula, Canare și Baleare';

  @override
  String get seriesMainlandHint => 'Un singur preț publicat pentru toate trei';

  @override
  String get seriesCeutaHint => 'Are propriul preț publicat';

  @override
  String get generationTitle => 'Rețeaua azi';

  @override
  String generationRenewable(String share) {
    return '$share regenerabil';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams pe kWh';
  }

  @override
  String get generationDaily =>
      'Pentru toată ziua. Datele orare nu sunt publicate.';

  @override
  String get sharePlan => 'Distribuie planul';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: de la $from la $to, circa $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Cea mai ieftină oră de mâine';

  @override
  String get alertTomorrowHint => 'În seara în care sunt publicate';

  @override
  String get digestTitle => 'Săptămâna ta';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de porniri, $cost €.',
      few: '$count porniri, $cost €.',
      one: '$count pornire, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days zile la rând.';
  }

  @override
  String get digestSwitch => 'Rezumat săptămânal';

  @override
  String get digestHint => 'Duminică seara, ce ai pornit';

  @override
  String get updateTitle => 'O versiune nouă este disponibilă';

  @override
  String get updateBody =>
      'Această versiune nu mai este cea mai recentă. Actualizarea aduce ultimele corecturi și îmbunătățiri.';

  @override
  String updateVersion(String version) {
    return 'Versiunea $version';
  }

  @override
  String get updateNow => 'Actualizează';

  @override
  String get updateLater => 'Mai târziu';

  @override
  String get tomorrowAverageLabel => 'Mâine, în medie';

  @override
  String tomorrowPendingValue(String time) {
    return 'După ora $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Când se publică prețurile pentru a doua zi';

  @override
  String tomorrowBelow(String percent) {
    return 'Cu $percent% mai ieftin decât azi';
  }

  @override
  String tomorrowAbove(String percent) {
    return 'Cu $percent% mai scump decât azi';
  }

  @override
  String get tomorrowLevel => 'Cam la fel ca azi';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Cel mai ieftin: $period';
  }

  @override
  String get windowCostLabel => 'Costă aproximativ';

  @override
  String get windowSavingLabel => 'Economisești aproximativ';

  @override
  String get windowSavingDetail => 'față de intervalul cel mai scump';

  @override
  String get quietHoursTitle => 'Ore de liniște';

  @override
  String get quietHoursHint =>
      'Alertele sosesc în continuare, fără sunet sau vibrație';

  @override
  String get quietHoursFrom => 'De la';

  @override
  String get quietHoursUntil => 'Până la';

  @override
  String get notificationShow => 'Arată';

  @override
  String startNowUntil(String end) {
    return 'Pornește acum, ieftin până la $end';
  }

  @override
  String get cheapestStillToCome => 'Cel mai ieftin de acum';

  @override
  String get pricesIncludeTax => 'Prețurile afișate includ taxele.';

  @override
  String get compareTaxNote =>
      'Tarifele includ taxele. Piața angro este afișată fără taxe.';

  @override
  String sameAsSourceToday(String source) {
    return 'Azi, aceleași prețuri ca $source';
  }
}
