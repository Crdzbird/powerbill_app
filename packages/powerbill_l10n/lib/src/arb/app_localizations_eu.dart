// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Basque (`eu`).
class AppLocalizationsEu extends AppLocalizations {
  AppLocalizationsEu([String locale = 'eu']) : super(locale);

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
    return '$cost $currency (BEZa barne)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (BEZa gabe)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return '$fromString(e)tik $toString(e)ra';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Ezarpenak';

  @override
  String get openSourceLicenses => 'Kode irekiko lizentziak';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Eskubide guztiak erreserbatuta.';

  @override
  String get detailBrief =>
      'PowerBill energia-kontsumoa kudeatzeko eta aztertzeko tresna boteretsua da. Zure energia-kontsumo patroiei buruzko informazio zehatza eskaintzen du, zure energia-kontsumoari buruzko erabaki informatuak hartzen lagunduz.';

  @override
  String get language => 'Hizkuntza';

  @override
  String get ukrainian => 'Ukrainiera';

  @override
  String get polish => 'Poloniera';

  @override
  String get unitedKingdom => 'Erresuma Batua';

  @override
  String get valencian => 'Valentziako';

  @override
  String get catalan => 'Katalana';

  @override
  String get asturian => 'Asturiera';

  @override
  String get basque => 'Euskara';

  @override
  String get galician => 'Galiziera';

  @override
  String get usa => 'AEB';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'Espainia';

  @override
  String get germany => 'Alemania';

  @override
  String get france => 'Frantzia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Errusia';

  @override
  String get japan => 'Japonia';

  @override
  String get china => 'Txina';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'Mexiko';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Txile';

  @override
  String get colombia => 'Kolonbia';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Ekuador';

  @override
  String get bolivia => 'Bolivia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panama';

  @override
  String get nicaragua => 'Nikaragua';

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
  String get dominicanRepublic => 'Dom. Errep.';

  @override
  String get puertoRico => 'P. Riko';

  @override
  String get haiti => 'Haiti';

  @override
  String get jamaica => 'Jamaika';

  @override
  String get bahamas => 'Bahamak';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. eta Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suedia';

  @override
  String get norway => 'Norvegia';

  @override
  String get denmark => 'Danimarka';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islandia';

  @override
  String get turkey => 'Turkia';

  @override
  String get belgium => 'Belgika';

  @override
  String get switzerland => 'Suitza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Kanada';

  @override
  String get thailand => 'Thailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Hego Korea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Herbehereak';

  @override
  String get changeLanguage => 'Aldatu hizkuntza';

  @override
  String get selectLanguage => 'Hautatu hizkuntza';

  @override
  String get theme => 'Gaia';

  @override
  String get changeTheme => 'Aldatu gaia';

  @override
  String get selectTheme => 'Hautatu gaia';

  @override
  String get font => 'Letra-tipoa';

  @override
  String get changeFont => 'Aldatu letra-tipoa';

  @override
  String get selectFont => 'Hautatu letra-tipoa';

  @override
  String get colorBlindness => 'Kolore-ikusmena';

  @override
  String get selectColorBlindness => 'Hautatu daltonismo modua';

  @override
  String get changeColorBlindness => 'Aldatu daltonismo modua';

  @override
  String get color => 'Kolorea';

  @override
  String get changeColor => 'Aldatu kolorea';

  @override
  String get selectColor => 'Hautatu kolorea';

  @override
  String get none => 'Bat ere ez';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Akromatopsia';

  @override
  String get achromatomaly => 'Akromatopsia partziala';

  @override
  String get tritanomaly => 'Tritanomalia';

  @override
  String get deuteranomaly => 'Deuteranomalia';

  @override
  String get protanomaly => 'Protanomalia';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polarra';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get notificationsUnavailable =>
      'Ezin izan da jakinarazpenen ezarpenetara sartu. Pantaila hau irekitzen duzun hurrengo aldian berriro saiatuko da.';

  @override
  String get peakTime => 'Ordu gailurra';

  @override
  String get detailPeakTime => 'Kostua batez besteko kostua baino altuagoa da.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Datuen bilketa';

  @override
  String get accept => 'Onartu';

  @override
  String get decline => 'Ukatu';

  @override
  String get update => 'Eguneratu';

  @override
  String get dayPrices => 'Eguneko prezioak';

  @override
  String get chronologicalPrice => 'Prezio kronologikoa';

  @override
  String get history => 'Historia';

  @override
  String get historySubtitle =>
      'Ikusi aurreko egunak. Sakatu bat xehetasun osoa ikusteko.';

  @override
  String get monthAverage => 'Hilabeteko batez bestekoa';

  @override
  String get cheapestDay => 'Egunik merkeena';

  @override
  String get dearestDay => 'Egunik garestiena';

  @override
  String get noHistoryForMonth =>
      'Ez dago hilabete honetarako preziorik argitaratuta.';

  @override
  String get previousMonth => 'Aurreko hilabetea';

  @override
  String get nextMonth => 'Hurrengo hilabetea';

  @override
  String get todayBadge => 'Gaur';

  @override
  String get cheaperLegend => 'Merkeagoa';

  @override
  String get dearerLegend => 'Garestiagoa';

  @override
  String get bestHours => 'Ordurik onenak';

  @override
  String get bestHoursSubtitle => 'Martxan jartzeko unerik merkeena';

  @override
  String get compareSources => 'Konparatu';

  @override
  String get compareSourcesSubtitle => 'Tarifa arautua vs handizkako merkatua';

  @override
  String get washingMachine => 'Garbigailua';

  @override
  String get dishwasher => 'Ontzi-garbigailua';

  @override
  String get tumbleDryer => 'Lehorgailua';

  @override
  String get waterHeater => 'Ur-berogailua';

  @override
  String get electricCar => 'Auto elektrikoa';

  @override
  String recommendedSlot(String start) {
    return 'Hasi $start(e)tan';
  }

  @override
  String slotRange(String start, String end) {
    return '$start(e)tik $end(e)ra';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return '$cost € inguru';
  }

  @override
  String assumesPower(String watts) {
    return 'Zenbatespena, $watts W inguru suposatuta';
  }

  @override
  String savingVersusWorst(String amount) {
    return '$amount € inguru aurrezten ditu tarterik garestienarekin alderatuta';
  }

  @override
  String get otherGoodSlots => 'Beste ordu on batzuk';

  @override
  String get tomorrowBadge => 'Bihar';

  @override
  String get paidToUse => 'Prezioa zerotik behera jaisten da tarte honetan';

  @override
  String get noWindowAvailable =>
      'Ez da argitaratutako ordu nahikorik geratzen gaur honetarako. Saiatu programa laburrago batekin edo itzuli biharko prezioak iristen direnean.';

  @override
  String get noPricesYet =>
      'Oraindik ez dago preziorik gordeta. Konektatu eta eguneratu.';

  @override
  String get averagePriceLabel => 'Batez bestekoa';

  @override
  String get cheapestLabel => 'Merkeena';

  @override
  String get dearestLabel => 'Garestiena';

  @override
  String intervalsPublished(int count) {
    return '$count tarte';
  }

  @override
  String get regulatedTariff => 'Arautua';

  @override
  String get wholesaleMarket => 'Handizkakoa';

  @override
  String get defaultSourceBadge => 'Lehenetsia';

  @override
  String get noDataPublished => 'Ez dago daturik argitaratuta egun honetarako';

  @override
  String get compareExplainer =>
      'Tarifa arautua (PVPC) da etxe gehienek ordaintzen dutena. Handizkako merkatua sortzaileei ordaintzen zaiena da: gehiago mugitzen da eta zerotik behera jaits daiteke eguzki-ekoizpena handia denean.';

  @override
  String get retry => 'Saiatu berriro';

  @override
  String get badRequest => 'Eskaera ez zen baliozkoa.';

  @override
  String get somethingWentWrong => 'Ezin izan da prezio-zerbitzura iritsi.';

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
  String get light => 'Argia';

  @override
  String get dark => 'Iluna';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Beira likidoa';

  @override
  String get descriptionLiquidGlass =>
      'Barrak lausotzen ditu atzean dagoena ikusteko. Solidora itzultzen da Gardentasuna murriztu edo Kontrastea handitu erabiltzean.';

  @override
  String get bandCheap => 'Merkea';

  @override
  String get bandAverage => 'Ertaina';

  @override
  String get bandAbove => 'Garestia';

  @override
  String get bandTop => 'Gailurra';

  @override
  String get widgetNoData => 'Preziorik ez oraindik';

  @override
  String get sectionAppearance => 'Itxura';

  @override
  String get sectionNotifications => 'Jakinarazpenak';

  @override
  String get sectionPrivacy => 'Pribatutasuna';

  @override
  String get sectionAbout => 'Honi buruz';

  @override
  String get nowLabel => 'Orain';

  @override
  String get privacyPolicy => 'Pribatutasun-politika';

  @override
  String get privacyPolicyUnavailable =>
      'Ezin izan da pribatutasun-politika kargatu. Egiaztatu konexioa eta saiatu berriro.';

  @override
  String get analyticsTitle => 'PowerBill hobetzen lagundu nahi duzu?';

  @override
  String get analyticsNoAccounts =>
      'PowerBillek ez du konturik. Ez dugu inoiz zure izena, helbide elektronikoa edo kokapena biltzen.';

  @override
  String get analyticsWhat =>
      'Baimentzen baduzu, zein pantaila irekitzen diren eta zenbatetan zenbatzen dugu, instalazio honen ausazko identifikatzaile bati lotuta, inoiz ez zuri.';

  @override
  String get analyticsCrashes =>
      'Baimentzen baduzu, aplikazioa ustekabean ixten denean txosten bat bidaltzen da aplikazioaren bertsioarekin, hizkuntzarekin eta prezio serieekin, konpondu ahal izateko.';

  @override
  String get analyticsWhy =>
      'Aplikazioaren zein zati hobetzea merezi duen esaten digu. Ez da ezer partekatzen edo saltzen, eta Ezarpenetan iritzia alda dezakezu.';

  @override
  String get analyticsAllow => 'Baimendu';

  @override
  String get analyticsDecline => 'Ez, eskerrik asko';

  @override
  String get termsOfService => 'Zerbitzu-baldintzak';

  @override
  String get addWidget => 'Hasierako pantailako widgeta';

  @override
  String get addWidgetAction => 'Gehitu';

  @override
  String get addWidgetIosSteps =>
      'iOSek ez du uzten aplikazio batek bere widgeta gehitzen. Eutsi sakatuta hasierako pantailari, sakatu Editatu, gero Gehitu widgeta, eta aukeratu PowerBill.';

  @override
  String get gotIt => 'Ados';

  @override
  String get sectionSupport => 'Laguntza';

  @override
  String get rateApp => 'Baloratu PowerBill';

  @override
  String get reportProblem => 'Eman arazo baten berri';

  @override
  String get reportEmailSubject => 'PowerBill: arazoaren berri';

  @override
  String get reportEmailBody =>
      'Azaldu zer gertatu den eta zer espero zenuen.\n\n---\nBeheko lerroek bertsioa identifikatzen laguntzen dute. Mesedez, ez ezabatu.\n';

  @override
  String get reportEmailUnavailable =>
      'Gailu honetan ez dago posta-aplikaziorik konfiguratuta.';

  @override
  String get discoverTitle => 'Zer egiten du PowerBill-ek';

  @override
  String get discoverSubtitle =>
      'Aplikazioak egin dezakeen guztia, leku bakarrean.';

  @override
  String get discoverEntry => 'Funtzioak';

  @override
  String get discoverNowDetail =>
      'Oraingo prezioa, eta gaurkorako baxua, ertaina ala altua den.';

  @override
  String get discoverForecastDetail =>
      'Eguneko ordu bakoitza grafiko batean, zerrenda osoa azpian duela.';

  @override
  String get discoverBestHoursDetail =>
      'Garbigailua, ontzi-garbigailua edo lehorgailua pizteko tarterik merkeena, eta zenbat aurrezten duzun.';

  @override
  String get discoverCompareDetail =>
      'Tarifa arautua eta handizkako merkatua, bata bestearen ondoan.';

  @override
  String get discoverHistoryDetail =>
      'Igarotako egunak eta hilabeteak, gaurkoa non dagoen ikusteko.';

  @override
  String get discoverNotificationsDetail =>
      'Abisuak ordurik merkeena hasten denean, karga luze baterako tarterik onena hasten denean edo prezioa nabarmen igo aurretik.';

  @override
  String get discoverWidgetDetail =>
      'Gaurko prezioa hasierako pantailan, aplikazioa ireki gabe.';

  @override
  String get discoverColorVisionDetail =>
      'Prezio-mailak birkoloreztatzen ditu koloreen ikusmen mota zortzitarako, eta ez du inoiz kolorea bakarrik esanahiaren euskarri uzten.';

  @override
  String get discoverGlassDetail =>
      'Barra zurbilak, prezioak atzetik ikusten uzten dutenak, iOS-en.';

  @override
  String get discoverHapticsDetail =>
      'Eutsi sakatuta prezioari gaurko maila Morse kodean jotzen sentitzeko.';

  @override
  String get bandHapticHint => 'Eutsi sakatuta maila sentitzeko';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band $morse da Morse kodean';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Uneko prezioa $price, gaurkorako $band';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'batez bestekoan';

  @override
  String get a11yBandAbove => 'batez bestekoaren gainetik';

  @override
  String get a11yChart =>
      'Gaurko prezioen grafikoa, orduz ordu. Ibili beheko zerrendan ordu bakoitzerako.';

  @override
  String get a11yRefresh => 'Berriz kargatu gaurko prezioak';

  @override
  String get bandHapticTitle => 'Sentitu prezioa';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'eguneko garestiena';

  @override
  String get romania => 'Errumania';

  @override
  String get saudiArabia => 'Saudi Arabia';

  @override
  String costRenderedWithTax(String price) {
    return '$price (BEZa barne)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (BEZa gabe)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (BEZa barne)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (BEZa gabe)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Gaur $low eta $high artean dago';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Orain, $period';
  }

  @override
  String get pricesExcludeTax =>
      'Erakutsitako prezioek ez dituzte zergak barne.';

  @override
  String get hapticTitle => 'Prezioa sentitu nahi duzu?';

  @override
  String get hapticWhat =>
      'Eutsi sakatuta prezioari pantaila nagusian eta PowerBill-ek gaurko maila Morse kodean joko du: letra bakarra, segundo bat baino gutxiago.';

  @override
  String get hapticWhy =>
      'Maila kolore batek, hitz batek eta barra batek adierazten dute: hirurek begiak behar dituzte. Hau gauza bera da ukimenaren bidez.';

  @override
  String get hapticEnable => 'Aktibatu';

  @override
  String get hapticSkip => 'Orain ez';

  @override
  String get hapticSetting => 'Prezioaren ukimen-abisua';

  @override
  String get alertCheapestHourTitle => 'Ordurik merkeena';

  @override
  String get alertCheapestHourBody =>
      'Eguneko ordurik merkeena orain hasten da.';

  @override
  String get alertCheapestWindowTitle => 'Tarterik onena';

  @override
  String get alertCheapestWindowBody =>
      'Garbigailurako edo lehorgailurako tarterik onena orain hasten da.';

  @override
  String get alertPriceSpikeTitle => 'Prezioa igoko da';

  @override
  String get alertPriceSpikeBody =>
      'Prezioa nabarmen igoko da hurrengo orduan.';

  @override
  String get alertBelowThresholdTitle => 'Zure prezioaren azpitik';

  @override
  String get alertBelowThresholdBody =>
      'Prezioa zuk ezarritako zenbatekoraino jaitsi da.';

  @override
  String get alertThresholdDecrease => 'Prezioa jaitsi';

  @override
  String get alertThresholdIncrease => 'Prezioa igo';

  @override
  String get applianceAdd => 'Gehitu';

  @override
  String get applianceNewTitle => 'Gehitu gailu bat';

  @override
  String get applianceNameLabel => 'Izena';

  @override
  String get applianceWattsLabel => 'Watt';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min eta $max W artean';
  }

  @override
  String get applianceRunLabel => 'Zenbat irauten duen';

  @override
  String get applianceSave => 'Gorde';

  @override
  String get widgetCheapestToday => 'Gaurko merkeena';

  @override
  String get countdownStart => 'Jarraitu blokeo-pantailan';

  @override
  String get countdownStop => 'Utzi jarraitzeari';

  @override
  String get countdownWaiting => 'Ordu merkeak datoz';

  @override
  String get countdownRunning => 'Ordu merkeak orain';

  @override
  String get ranIt => 'Martxan jarri dut';

  @override
  String get ranItDone => 'Erregistratuta';

  @override
  String get thisMonthTitle => 'Hilabete honetan';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erabilera erregistratuta',
      one: 'erabilera $count erregistratuta',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return '$cost € kostatu dira';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € gutxiago ordu txarrenetan baino';
  }

  @override
  String get thisMonthBasis =>
      'Egun bakoitzeko iraupen bereko tarterik garestienaren aldean';

  @override
  String get yourTariffTitle => 'Zure tarifa';

  @override
  String get yourTariffInvite =>
      'Esaguzu zenbat ordaintzen duzun eta PVPCrekin alderatuko dugu.';

  @override
  String get yourTariffNotEnough =>
      'Oraindik ez dago egun nahikorik alderatzeko.';

  @override
  String get yourTariffAdd => 'Gehitu nire tarifa';

  @override
  String get yourTariffEdit => 'Editatu';

  @override
  String yourTariffDearer(String gap) {
    return 'Zurea $gap €/kWh garestiagoa da';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Zurea $gap €/kWh merkeagoa da';
  }

  @override
  String get yourTariffLevel => 'Berdinduta daude';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Zurea $mine, PVPC $market, kWh-ko zergarik gabe';
  }

  @override
  String yourTariffBasis(String days) {
    return '$days egunetan, ordu bakoitzean kontsumo bera suposatuz';
  }

  @override
  String get yourTariffSheetTitle => 'Zenbat ordaintzen duzun';

  @override
  String get yourTariffBanded => 'Hiru prezio alditan';

  @override
  String get yourTariffBandedHint => '2.0TD kontratu baterako';

  @override
  String get yourTariffFlat => 'kWh bakoitzeko prezioa';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Laua';

  @override
  String get yourTariffValle => 'Harana';

  @override
  String get yourTariffBeforeTax => 'Zergarik gabe';

  @override
  String get yourTariffForget => 'Ahaztu nire tarifa';

  @override
  String get chargeTitle => 'Kargatu autoa';

  @override
  String get chargeOpen => 'Planifikatu karga bat';

  @override
  String get chargeSubtitle =>
      'Zure mugako ordua baino lehenagoko ordu merkeenak, jarraian ez badaude ere.';

  @override
  String get chargeTarget => 'Behar den energia (kWh)';

  @override
  String get chargePower => 'Kargagailuaren potentzia (kW)';

  @override
  String get chargeReadyBy => 'Prest ordu honetarako';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return '$energy kWh ematen ditu';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit batez beste';
  }

  @override
  String chargeShort(String energy) {
    return '$energy kWh falta dira orduko';
  }

  @override
  String get sectionPrices => 'Prezioak';

  @override
  String get seriesLabel => 'PVPC seriea';

  @override
  String get seriesMainland => 'Penintsula, Kanariak eta Balearrak';

  @override
  String get seriesMainlandHint => 'Argitaratutako prezio bakarra hirurentzat';

  @override
  String get seriesCeutaHint => 'Bere prezio argitaratua du';

  @override
  String get generationTitle => 'Sarea gaur';

  @override
  String generationRenewable(String share) {
    return '$share berriztagarria';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams kWh bakoitzeko';
  }

  @override
  String get generationDaily =>
      'Egun osorako. Ez da ordukako daturik argitaratzen.';

  @override
  String get sharePlan => 'Partekatu plana';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: ${from}etatik ${to}etara, $cost € inguru';
  }

  @override
  String get alertTomorrowSwitch => 'Biharko ordurik merkeena';

  @override
  String get alertTomorrowHint =>
      'Argitaratzen den arratsaldean jakinaraziko dizugu';

  @override
  String get digestTitle => 'Zure astea';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erabilera, $cost €.',
      one: 'erabilera $count, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days egun jarraian.';
  }

  @override
  String get digestSwitch => 'Asteko laburpena';

  @override
  String get digestHint => 'Igande arratsaldean, zer erabili duzun';

  @override
  String get updateTitle => 'Bertsio berri bat dago eskuragarri';

  @override
  String get updateBody =>
      'Bertsio hau ez da jada berriena. Eguneratzean azken konponketak eta hobekuntzak lortuko dituzu.';

  @override
  String updateVersion(String version) {
    return '$version bertsioa';
  }

  @override
  String get updateNow => 'Eguneratu';

  @override
  String get updateLater => 'Geroago';

  @override
  String get tomorrowAverageLabel => 'Bihar, batez beste';

  @override
  String tomorrowPendingValue(String time) {
    return '$time ondoren';
  }

  @override
  String get tomorrowPendingDetail => 'Hurrengo eguneko prezioak argitaratzean';

  @override
  String tomorrowBelow(String percent) {
    return 'Gaur baino % $percent merkeago';
  }

  @override
  String tomorrowAbove(String percent) {
    return 'Gaur baino % $percent garestiago';
  }

  @override
  String get tomorrowLevel => 'Gaur bezalatsu';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Merkeena: $period';
  }

  @override
  String get windowCostLabel => 'Gutxi gorabeherako kostua';

  @override
  String get windowSavingLabel => 'Gutxi gorabeherako aurrezpena';

  @override
  String get windowSavingDetail => 'franja garestienaren aldean';

  @override
  String get quietHoursTitle => 'Isiltasun orduak';

  @override
  String get quietHoursHint =>
      'Abisuak iristen dira, soinurik eta bibraziorik gabe';

  @override
  String get quietHoursFrom => 'Noiztik';

  @override
  String get quietHoursUntil => 'Noiz arte';

  @override
  String get notificationShow => 'Erakutsi';

  @override
  String startNowUntil(String end) {
    return 'Hasi orain, merke $end arte';
  }

  @override
  String get cheapestStillToCome => 'Gelditzen denaren merkeena';

  @override
  String get pricesIncludeTax => 'Erakutsitako prezioek zergak barne dituzte.';

  @override
  String get compareTaxNote =>
      'Tarifek zergak barne dituzte. Handizkako merkatua zergarik gabe erakusten da.';

  @override
  String sameAsSourceToday(String source) {
    return 'Gaur, $source(r)en prezio berberak';
  }
}

/// The translations for Basque, as used in Spain (`eu_ES`).
class AppLocalizationsEuEs extends AppLocalizationsEu {
  AppLocalizationsEuEs() : super('eu_ES');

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
    return '$cost $currency (BEZa barne)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (BEZa gabe)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return '$fromString(e)tik $toString(e)ra';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Ezarpenak';

  @override
  String get openSourceLicenses => 'Kode irekiko lizentziak';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Eskubide guztiak erreserbatuta.';

  @override
  String get detailBrief =>
      'PowerBill energia-kontsumoa kudeatzeko eta aztertzeko tresna boteretsua da. Zure energia-kontsumo patroiei buruzko informazio zehatza eskaintzen du, zure energia-kontsumoari buruzko erabaki informatuak hartzen lagunduz.';

  @override
  String get language => 'Hizkuntza';

  @override
  String get ukrainian => 'Ukrainiera';

  @override
  String get polish => 'Poloniera';

  @override
  String get unitedKingdom => 'Erresuma Batua';

  @override
  String get valencian => 'Valentziako';

  @override
  String get catalan => 'Katalana';

  @override
  String get asturian => 'Asturiera';

  @override
  String get basque => 'Euskara';

  @override
  String get galician => 'Galiziera';

  @override
  String get usa => 'AEB';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'Espainia';

  @override
  String get germany => 'Alemania';

  @override
  String get france => 'Frantzia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Errusia';

  @override
  String get japan => 'Japonia';

  @override
  String get china => 'Txina';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'Mexiko';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Txile';

  @override
  String get colombia => 'Kolonbia';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Ekuador';

  @override
  String get bolivia => 'Bolivia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panama';

  @override
  String get nicaragua => 'Nikaragua';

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
  String get dominicanRepublic => 'Dom. Errep.';

  @override
  String get puertoRico => 'P. Riko';

  @override
  String get haiti => 'Haiti';

  @override
  String get jamaica => 'Jamaika';

  @override
  String get bahamas => 'Bahamak';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. eta Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suedia';

  @override
  String get norway => 'Norvegia';

  @override
  String get denmark => 'Danimarka';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islandia';

  @override
  String get turkey => 'Turkia';

  @override
  String get belgium => 'Belgika';

  @override
  String get switzerland => 'Suitza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Kanada';

  @override
  String get thailand => 'Thailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Hego Korea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Herbehereak';

  @override
  String get changeLanguage => 'Aldatu hizkuntza';

  @override
  String get selectLanguage => 'Hautatu hizkuntza';

  @override
  String get theme => 'Gaia';

  @override
  String get changeTheme => 'Aldatu gaia';

  @override
  String get selectTheme => 'Hautatu gaia';

  @override
  String get font => 'Letra-tipoa';

  @override
  String get changeFont => 'Aldatu letra-tipoa';

  @override
  String get selectFont => 'Hautatu letra-tipoa';

  @override
  String get colorBlindness => 'Kolore-ikusmena';

  @override
  String get selectColorBlindness => 'Hautatu daltonismo modua';

  @override
  String get changeColorBlindness => 'Aldatu daltonismo modua';

  @override
  String get color => 'Kolorea';

  @override
  String get changeColor => 'Aldatu kolorea';

  @override
  String get selectColor => 'Hautatu kolorea';

  @override
  String get none => 'Bat ere ez';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Akromatopsia';

  @override
  String get achromatomaly => 'Akromatopsia partziala';

  @override
  String get tritanomaly => 'Tritanomalia';

  @override
  String get deuteranomaly => 'Deuteranomalia';

  @override
  String get protanomaly => 'Protanomalia';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polarra';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get notificationsUnavailable =>
      'Ezin izan da jakinarazpenen ezarpenetara sartu. Pantaila hau irekitzen duzun hurrengo aldian berriro saiatuko da.';

  @override
  String get peakTime => 'Ordu gailurra';

  @override
  String get detailPeakTime => 'Kostua batez besteko kostua baino altuagoa da.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Datuen bilketa';

  @override
  String get accept => 'Onartu';

  @override
  String get decline => 'Ukatu';

  @override
  String get update => 'Eguneratu';

  @override
  String get dayPrices => 'Eguneko prezioak';

  @override
  String get chronologicalPrice => 'Prezio kronologikoa';

  @override
  String get history => 'Historia';

  @override
  String get historySubtitle =>
      'Ikusi aurreko egunak. Sakatu bat xehetasun osoa ikusteko.';

  @override
  String get monthAverage => 'Hilabeteko batez bestekoa';

  @override
  String get cheapestDay => 'Egunik merkeena';

  @override
  String get dearestDay => 'Egunik garestiena';

  @override
  String get noHistoryForMonth =>
      'Ez dago hilabete honetarako preziorik argitaratuta.';

  @override
  String get previousMonth => 'Aurreko hilabetea';

  @override
  String get nextMonth => 'Hurrengo hilabetea';

  @override
  String get todayBadge => 'Gaur';

  @override
  String get cheaperLegend => 'Merkeagoa';

  @override
  String get dearerLegend => 'Garestiagoa';

  @override
  String get bestHours => 'Ordurik onenak';

  @override
  String get bestHoursSubtitle => 'Martxan jartzeko unerik merkeena';

  @override
  String get compareSources => 'Konparatu';

  @override
  String get compareSourcesSubtitle => 'Tarifa arautua vs handizkako merkatua';

  @override
  String get washingMachine => 'Garbigailua';

  @override
  String get dishwasher => 'Ontzi-garbigailua';

  @override
  String get tumbleDryer => 'Lehorgailua';

  @override
  String get waterHeater => 'Ur-berogailua';

  @override
  String get electricCar => 'Auto elektrikoa';

  @override
  String recommendedSlot(String start) {
    return 'Hasi $start(e)tan';
  }

  @override
  String slotRange(String start, String end) {
    return '$start(e)tik $end(e)ra';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return '$cost € inguru';
  }

  @override
  String assumesPower(String watts) {
    return 'Zenbatespena, $watts W inguru suposatuta';
  }

  @override
  String savingVersusWorst(String amount) {
    return '$amount € inguru aurrezten ditu tarterik garestienarekin alderatuta';
  }

  @override
  String get otherGoodSlots => 'Beste ordu on batzuk';

  @override
  String get tomorrowBadge => 'Bihar';

  @override
  String get paidToUse => 'Prezioa zerotik behera jaisten da tarte honetan';

  @override
  String get noWindowAvailable =>
      'Ez da argitaratutako ordu nahikorik geratzen gaur honetarako. Saiatu programa laburrago batekin edo itzuli biharko prezioak iristen direnean.';

  @override
  String get noPricesYet =>
      'Oraindik ez dago preziorik gordeta. Konektatu eta eguneratu.';

  @override
  String get averagePriceLabel => 'Batez bestekoa';

  @override
  String get cheapestLabel => 'Merkeena';

  @override
  String get dearestLabel => 'Garestiena';

  @override
  String intervalsPublished(int count) {
    return '$count tarte';
  }

  @override
  String get regulatedTariff => 'Arautua';

  @override
  String get wholesaleMarket => 'Handizkakoa';

  @override
  String get defaultSourceBadge => 'Lehenetsia';

  @override
  String get noDataPublished => 'Ez dago daturik argitaratuta egun honetarako';

  @override
  String get compareExplainer =>
      'Tarifa arautua (PVPC) da etxe gehienek ordaintzen dutena. Handizkako merkatua sortzaileei ordaintzen zaiena da: gehiago mugitzen da eta zerotik behera jaits daiteke eguzki-ekoizpena handia denean.';

  @override
  String get retry => 'Saiatu berriro';

  @override
  String get badRequest => 'Eskaera ez zen baliozkoa.';

  @override
  String get somethingWentWrong => 'Ezin izan da prezio-zerbitzura iritsi.';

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
  String get light => 'Argia';

  @override
  String get dark => 'Iluna';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Beira likidoa';

  @override
  String get descriptionLiquidGlass =>
      'Barrak lausotzen ditu atzean dagoena ikusteko. Solidora itzultzen da Gardentasuna murriztu edo Kontrastea handitu erabiltzean.';

  @override
  String get bandCheap => 'Merkea';

  @override
  String get bandAverage => 'Ertaina';

  @override
  String get bandAbove => 'Garestia';

  @override
  String get bandTop => 'Gailurra';

  @override
  String get widgetNoData => 'Preziorik ez oraindik';

  @override
  String get sectionAppearance => 'Itxura';

  @override
  String get sectionNotifications => 'Jakinarazpenak';

  @override
  String get sectionPrivacy => 'Pribatutasuna';

  @override
  String get sectionAbout => 'Honi buruz';

  @override
  String get nowLabel => 'Orain';

  @override
  String get privacyPolicy => 'Pribatutasun-politika';

  @override
  String get privacyPolicyUnavailable =>
      'Ezin izan da pribatutasun-politika kargatu. Egiaztatu konexioa eta saiatu berriro.';

  @override
  String get analyticsTitle => 'PowerBill hobetzen lagundu nahi duzu?';

  @override
  String get analyticsNoAccounts =>
      'PowerBillek ez du konturik. Ez dugu inoiz zure izena, helbide elektronikoa edo kokapena biltzen.';

  @override
  String get analyticsWhat =>
      'Baimentzen baduzu, zein pantaila irekitzen diren eta zenbatetan zenbatzen dugu, instalazio honen ausazko identifikatzaile bati lotuta, inoiz ez zuri.';

  @override
  String get analyticsCrashes =>
      'Baimentzen baduzu, aplikazioa ustekabean ixten denean txosten bat bidaltzen da aplikazioaren bertsioarekin, hizkuntzarekin eta prezio serieekin, konpondu ahal izateko.';

  @override
  String get analyticsWhy =>
      'Aplikazioaren zein zati hobetzea merezi duen esaten digu. Ez da ezer partekatzen edo saltzen, eta Ezarpenetan iritzia alda dezakezu.';

  @override
  String get analyticsAllow => 'Baimendu';

  @override
  String get analyticsDecline => 'Ez, eskerrik asko';

  @override
  String get termsOfService => 'Zerbitzu-baldintzak';

  @override
  String get addWidget => 'Hasierako pantailako widgeta';

  @override
  String get addWidgetAction => 'Gehitu';

  @override
  String get addWidgetIosSteps =>
      'iOSek ez du uzten aplikazio batek bere widgeta gehitzen. Eutsi sakatuta hasierako pantailari, sakatu Editatu, gero Gehitu widgeta, eta aukeratu PowerBill.';

  @override
  String get gotIt => 'Ados';

  @override
  String get sectionSupport => 'Laguntza';

  @override
  String get rateApp => 'Baloratu PowerBill';

  @override
  String get reportProblem => 'Eman arazo baten berri';

  @override
  String get reportEmailSubject => 'PowerBill: arazoaren berri';

  @override
  String get reportEmailBody =>
      'Azaldu zer gertatu den eta zer espero zenuen.\n\n---\nBeheko lerroek bertsioa identifikatzen laguntzen dute. Mesedez, ez ezabatu.\n';

  @override
  String get reportEmailUnavailable =>
      'Gailu honetan ez dago posta-aplikaziorik konfiguratuta.';

  @override
  String get discoverTitle => 'Zer egiten du PowerBill-ek';

  @override
  String get discoverSubtitle =>
      'Aplikazioak egin dezakeen guztia, leku bakarrean.';

  @override
  String get discoverEntry => 'Funtzioak';

  @override
  String get discoverNowDetail =>
      'Oraingo prezioa, eta gaurkorako baxua, ertaina ala altua den.';

  @override
  String get discoverForecastDetail =>
      'Eguneko ordu bakoitza grafiko batean, zerrenda osoa azpian duela.';

  @override
  String get discoverBestHoursDetail =>
      'Garbigailua, ontzi-garbigailua edo lehorgailua pizteko tarterik merkeena, eta zenbat aurrezten duzun.';

  @override
  String get discoverCompareDetail =>
      'Tarifa arautua eta handizkako merkatua, bata bestearen ondoan.';

  @override
  String get discoverHistoryDetail =>
      'Igarotako egunak eta hilabeteak, gaurkoa non dagoen ikusteko.';

  @override
  String get discoverNotificationsDetail =>
      'Abisuak ordurik merkeena hasten denean, karga luze baterako tarterik onena hasten denean edo prezioa nabarmen igo aurretik.';

  @override
  String get discoverWidgetDetail =>
      'Gaurko prezioa hasierako pantailan, aplikazioa ireki gabe.';

  @override
  String get discoverColorVisionDetail =>
      'Prezio-mailak birkoloreztatzen ditu koloreen ikusmen mota zortzitarako, eta ez du inoiz kolorea bakarrik esanahiaren euskarri uzten.';

  @override
  String get discoverGlassDetail =>
      'Barra zurbilak, prezioak atzetik ikusten uzten dutenak, iOS-en.';

  @override
  String get discoverHapticsDetail =>
      'Eutsi sakatuta prezioari gaurko maila Morse kodean jotzen sentitzeko.';

  @override
  String get bandHapticHint => 'Eutsi sakatuta maila sentitzeko';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band $morse da Morse kodean';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Uneko prezioa $price, gaurkorako $band';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'batez bestekoan';

  @override
  String get a11yBandAbove => 'batez bestekoaren gainetik';

  @override
  String get a11yChart =>
      'Gaurko prezioen grafikoa, orduz ordu. Ibili beheko zerrendan ordu bakoitzerako.';

  @override
  String get a11yRefresh => 'Berriz kargatu gaurko prezioak';

  @override
  String get bandHapticTitle => 'Sentitu prezioa';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'eguneko garestiena';

  @override
  String get romania => 'Errumania';

  @override
  String get saudiArabia => 'Saudi Arabia';

  @override
  String costRenderedWithTax(String price) {
    return '$price (BEZa barne)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (BEZa gabe)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (BEZa barne)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (BEZa gabe)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Gaur $low eta $high artean dago';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Orain, $period';
  }

  @override
  String get pricesExcludeTax =>
      'Erakutsitako prezioek ez dituzte zergak barne.';

  @override
  String get hapticTitle => 'Prezioa sentitu nahi duzu?';

  @override
  String get hapticWhat =>
      'Eutsi sakatuta prezioari pantaila nagusian eta PowerBill-ek gaurko maila Morse kodean joko du: letra bakarra, segundo bat baino gutxiago.';

  @override
  String get hapticWhy =>
      'Maila kolore batek, hitz batek eta barra batek adierazten dute: hirurek begiak behar dituzte. Hau gauza bera da ukimenaren bidez.';

  @override
  String get hapticEnable => 'Aktibatu';

  @override
  String get hapticSkip => 'Orain ez';

  @override
  String get hapticSetting => 'Prezioaren ukimen-abisua';

  @override
  String get alertCheapestHourTitle => 'Ordurik merkeena';

  @override
  String get alertCheapestHourBody =>
      'Eguneko ordurik merkeena orain hasten da.';

  @override
  String get alertCheapestWindowTitle => 'Tarterik onena';

  @override
  String get alertCheapestWindowBody =>
      'Garbigailurako edo lehorgailurako tarterik onena orain hasten da.';

  @override
  String get alertPriceSpikeTitle => 'Prezioa igoko da';

  @override
  String get alertPriceSpikeBody =>
      'Prezioa nabarmen igoko da hurrengo orduan.';

  @override
  String get alertBelowThresholdTitle => 'Zure prezioaren azpitik';

  @override
  String get alertBelowThresholdBody =>
      'Prezioa zuk ezarritako zenbatekoraino jaitsi da.';

  @override
  String get alertThresholdDecrease => 'Prezioa jaitsi';

  @override
  String get alertThresholdIncrease => 'Prezioa igo';

  @override
  String get applianceAdd => 'Gehitu';

  @override
  String get applianceNewTitle => 'Gehitu gailu bat';

  @override
  String get applianceNameLabel => 'Izena';

  @override
  String get applianceWattsLabel => 'Watt';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min eta $max W artean';
  }

  @override
  String get applianceRunLabel => 'Zenbat irauten duen';

  @override
  String get applianceSave => 'Gorde';

  @override
  String get widgetCheapestToday => 'Gaurko merkeena';

  @override
  String get countdownStart => 'Jarraitu blokeo-pantailan';

  @override
  String get countdownStop => 'Utzi jarraitzeari';

  @override
  String get countdownWaiting => 'Ordu merkeak datoz';

  @override
  String get countdownRunning => 'Ordu merkeak orain';

  @override
  String get ranIt => 'Martxan jarri dut';

  @override
  String get ranItDone => 'Erregistratuta';

  @override
  String get thisMonthTitle => 'Hilabete honetan';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erabilera erregistratuta',
      one: 'erabilera $count erregistratuta',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return '$cost € kostatu dira';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € gutxiago ordu txarrenetan baino';
  }

  @override
  String get thisMonthBasis =>
      'Egun bakoitzeko iraupen bereko tarterik garestienaren aldean';

  @override
  String get yourTariffTitle => 'Zure tarifa';

  @override
  String get yourTariffInvite =>
      'Esaguzu zenbat ordaintzen duzun eta PVPCrekin alderatuko dugu.';

  @override
  String get yourTariffNotEnough =>
      'Oraindik ez dago egun nahikorik alderatzeko.';

  @override
  String get yourTariffAdd => 'Gehitu nire tarifa';

  @override
  String get yourTariffEdit => 'Editatu';

  @override
  String yourTariffDearer(String gap) {
    return 'Zurea $gap €/kWh garestiagoa da';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Zurea $gap €/kWh merkeagoa da';
  }

  @override
  String get yourTariffLevel => 'Berdinduta daude';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Zurea $mine, PVPC $market, kWh-ko zergarik gabe';
  }

  @override
  String yourTariffBasis(String days) {
    return '$days egunetan, ordu bakoitzean kontsumo bera suposatuz';
  }

  @override
  String get yourTariffSheetTitle => 'Zenbat ordaintzen duzun';

  @override
  String get yourTariffBanded => 'Hiru prezio alditan';

  @override
  String get yourTariffBandedHint => '2.0TD kontratu baterako';

  @override
  String get yourTariffFlat => 'kWh bakoitzeko prezioa';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Laua';

  @override
  String get yourTariffValle => 'Harana';

  @override
  String get yourTariffBeforeTax => 'Zergarik gabe';

  @override
  String get yourTariffForget => 'Ahaztu nire tarifa';

  @override
  String get chargeTitle => 'Kargatu autoa';

  @override
  String get chargeOpen => 'Planifikatu karga bat';

  @override
  String get chargeSubtitle =>
      'Zure mugako ordua baino lehenagoko ordu merkeenak, jarraian ez badaude ere.';

  @override
  String get chargeTarget => 'Behar den energia (kWh)';

  @override
  String get chargePower => 'Kargagailuaren potentzia (kW)';

  @override
  String get chargeReadyBy => 'Prest ordu honetarako';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return '$energy kWh ematen ditu';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit batez beste';
  }

  @override
  String chargeShort(String energy) {
    return '$energy kWh falta dira orduko';
  }

  @override
  String get sectionPrices => 'Prezioak';

  @override
  String get seriesLabel => 'PVPC seriea';

  @override
  String get seriesMainland => 'Penintsula, Kanariak eta Balearrak';

  @override
  String get seriesMainlandHint => 'Argitaratutako prezio bakarra hirurentzat';

  @override
  String get seriesCeutaHint => 'Bere prezio argitaratua du';

  @override
  String get generationTitle => 'Sarea gaur';

  @override
  String generationRenewable(String share) {
    return '$share berriztagarria';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams kWh bakoitzeko';
  }

  @override
  String get generationDaily =>
      'Egun osorako. Ez da ordukako daturik argitaratzen.';

  @override
  String get sharePlan => 'Partekatu plana';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: ${from}etatik ${to}etara, $cost € inguru';
  }

  @override
  String get alertTomorrowSwitch => 'Biharko ordurik merkeena';

  @override
  String get alertTomorrowHint =>
      'Argitaratzen den arratsaldean jakinaraziko dizugu';

  @override
  String get digestTitle => 'Zure astea';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erabilera, $cost €.',
      one: 'erabilera $count, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days egun jarraian.';
  }

  @override
  String get digestSwitch => 'Asteko laburpena';

  @override
  String get digestHint => 'Igande arratsaldean, zer erabili duzun';

  @override
  String get updateTitle => 'Bertsio berri bat dago eskuragarri';

  @override
  String get updateBody =>
      'Bertsio hau ez da jada berriena. Eguneratzean azken konponketak eta hobekuntzak lortuko dituzu.';

  @override
  String updateVersion(String version) {
    return '$version bertsioa';
  }

  @override
  String get updateNow => 'Eguneratu';

  @override
  String get updateLater => 'Geroago';

  @override
  String get tomorrowAverageLabel => 'Bihar, batez beste';

  @override
  String tomorrowPendingValue(String time) {
    return '$time ondoren';
  }

  @override
  String get tomorrowPendingDetail => 'Hurrengo eguneko prezioak argitaratzean';

  @override
  String tomorrowBelow(String percent) {
    return 'Gaur baino % $percent merkeago';
  }

  @override
  String tomorrowAbove(String percent) {
    return 'Gaur baino % $percent garestiago';
  }

  @override
  String get tomorrowLevel => 'Gaur bezalatsu';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Merkeena: $period';
  }

  @override
  String get windowCostLabel => 'Gutxi gorabeherako kostua';

  @override
  String get windowSavingLabel => 'Gutxi gorabeherako aurrezpena';

  @override
  String get windowSavingDetail => 'franja garestienaren aldean';

  @override
  String get quietHoursTitle => 'Isiltasun orduak';

  @override
  String get quietHoursHint =>
      'Abisuak iristen dira, soinurik eta bibraziorik gabe';

  @override
  String get quietHoursFrom => 'Noiztik';

  @override
  String get quietHoursUntil => 'Noiz arte';

  @override
  String get notificationShow => 'Erakutsi';

  @override
  String startNowUntil(String end) {
    return 'Hasi orain, merke $end arte';
  }

  @override
  String get cheapestStillToCome => 'Gelditzen denaren merkeena';

  @override
  String get pricesIncludeTax => 'Erakutsitako prezioek zergak barne dituzte.';

  @override
  String get compareTaxNote =>
      'Tarifek zergak barne dituzte. Handizkako merkatua zergarik gabe erakusten da.';

  @override
  String sameAsSourceToday(String source) {
    return 'Gaur, $source(r)en prezio berberak';
  }
}
