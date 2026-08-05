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
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'yyyy/MM/d',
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
    return '$cost $currency (BEZa barne)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (BEZa gabe)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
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
  String get dynamicNotification => 'Jakinarazpen dinamikoak';

  @override
  String get descriptionDynamicNotification =>
      'Aktibatu jakinarazpen dinamikoak denbora errealean kostua noiz den altuagoa/baxuagoa jakiteko. Egon informatuta eta hartu erabaki adimentsuagoak zure energia erabilerari buruz.';

  @override
  String get lowestFareNotification => 'Ordurik merkeena';

  @override
  String get descriptionLowestFareNotification =>
      'Eguneko ordurik merkeena hasten denean.';

  @override
  String get aboveAvgNotification => 'Batez bestekoaren gaineko prezioa';

  @override
  String get descriptionAboveAvgNotification =>
      'Prezioa eguneko batez bestekoa gainditzen duenean.';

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
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Energia kontsumoaren iragarpena';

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
    return '$cost EUR inguru';
  }

  @override
  String assumesPower(String watts) {
    return 'Zenbatespena, $watts W inguru suposatuta';
  }

  @override
  String savingVersusWorst(String amount) {
    return '$amount EUR inguru aurrezten ditu tarterik garestienarekin alderatuta';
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
      customPattern: '¤#0.00',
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
      'Barrak eta orriak lausotzen ditu atzean dagoena ikusteko. Solidora itzultzen da Gardentasuna murriztu edo Kontrastea handitu erabiltzean.';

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
  String get windowNotification => 'Tarterik merkeena';

  @override
  String get descriptionWindowNotification =>
      'Hiru orduko tarterik merkeena hurbiltzen denean.';

  @override
  String get freeNotification => 'Ia doan';

  @override
  String get descriptionFreeNotification =>
      'Argia kWh-ko zentimo batera edo gutxiagora jaisten denean.';

  @override
  String get unusualNotification => 'Ohiz kanpoko eguna';

  @override
  String get descriptionUnusualNotification =>
      'Eguna azken hogeita hamarretatik urruntzen denean.';

  @override
  String get spikeNotification => 'Prezioa igotzear';

  @override
  String get descriptionSpikeNotification =>
      'Hurrengo ordua honen bikoitza kostatzen denean.';

  @override
  String get sectionAppearance => 'Itxura';

  @override
  String get sectionNotifications => 'Jakinarazpenak';

  @override
  String get sectionPrivacy => 'Pribatutasuna';

  @override
  String get sectionAbout => 'Honi buruz';

  @override
  String get materialStandard => 'Estandarra';

  @override
  String get sectionMaterial => 'Materiala';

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
}

/// The translations for Basque, as used in Spain (`eu_ES`).
class AppLocalizationsEuEs extends AppLocalizationsEu {
  AppLocalizationsEuEs() : super('eu_ES');

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'yyyy/MM/d',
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
    return '$cost $currency (BEZa barne)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (BEZa gabe)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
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
  String get dynamicNotification => 'Jakinarazpen dinamikoak';

  @override
  String get descriptionDynamicNotification =>
      'Aktibatu jakinarazpen dinamikoak denbora errealean kostua noiz den altuagoa/baxuagoa jakiteko. Egon informatuta eta hartu erabaki adimentsuagoak zure energia erabilerari buruz.';

  @override
  String get lowestFareNotification => 'Ordurik merkeena';

  @override
  String get descriptionLowestFareNotification =>
      'Eguneko ordurik merkeena hasten denean.';

  @override
  String get aboveAvgNotification => 'Batez bestekoaren gaineko prezioa';

  @override
  String get descriptionAboveAvgNotification =>
      'Prezioa eguneko batez bestekoa gainditzen duenean.';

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
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Energia kontsumoaren iragarpena';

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
    return '$cost EUR inguru';
  }

  @override
  String assumesPower(String watts) {
    return 'Zenbatespena, $watts W inguru suposatuta';
  }

  @override
  String savingVersusWorst(String amount) {
    return '$amount EUR inguru aurrezten ditu tarterik garestienarekin alderatuta';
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
      customPattern: '¤#0.00',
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
      'Barrak eta orriak lausotzen ditu atzean dagoena ikusteko. Solidora itzultzen da Gardentasuna murriztu edo Kontrastea handitu erabiltzean.';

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
  String get windowNotification => 'Tarterik merkeena';

  @override
  String get descriptionWindowNotification =>
      'Hiru orduko tarterik merkeena hurbiltzen denean.';

  @override
  String get freeNotification => 'Ia doan';

  @override
  String get descriptionFreeNotification =>
      'Argia kWh-ko zentimo batera edo gutxiagora jaisten denean.';

  @override
  String get unusualNotification => 'Ohiz kanpoko eguna';

  @override
  String get descriptionUnusualNotification =>
      'Eguna azken hogeita hamarretatik urruntzen denean.';

  @override
  String get spikeNotification => 'Prezioa igotzear';

  @override
  String get descriptionSpikeNotification =>
      'Hurrengo ordua honen bikoitza kostatzen denean.';

  @override
  String get sectionAppearance => 'Itxura';

  @override
  String get sectionNotifications => 'Jakinarazpenak';

  @override
  String get sectionPrivacy => 'Pribatutasuna';

  @override
  String get sectionAbout => 'Honi buruz';

  @override
  String get materialStandard => 'Estandarra';

  @override
  String get sectionMaterial => 'Materiala';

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
}
