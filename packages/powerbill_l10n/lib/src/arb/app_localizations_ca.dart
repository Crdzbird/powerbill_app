// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'd/MM/yyyy',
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
    return '$cost $currency (amb IVA)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (sense IVA)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'de $fromString a $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Configuració';

  @override
  String get openSourceLicenses => 'Llicències de codi obert';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Tots els drets reservats.';

  @override
  String get detailBrief =>
      'PowerBill és una eina potent per gestionar i analitzar el consum d\'energia. Proporciona informació detallada sobre els patrons de consum d\'energia, ajudant-te a prendre decisions informades sobre el teu consum energètic.';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraïnès';

  @override
  String get polish => 'Polonès';

  @override
  String get unitedKingdom => 'Regne Unit';

  @override
  String get valencian => 'Valencià';

  @override
  String get catalan => 'Català';

  @override
  String get asturian => 'Asturià';

  @override
  String get basque => 'Basc';

  @override
  String get galician => 'Gallec';

  @override
  String get usa => 'EUA';

  @override
  String get italy => 'Itàlia';

  @override
  String get spain => 'Espanya';

  @override
  String get germany => 'Alemanya';

  @override
  String get france => 'França';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rússia';

  @override
  String get japan => 'Japó';

  @override
  String get china => 'Xina';

  @override
  String get korea => 'Corea';

  @override
  String get india => 'Índia';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'Mèxic';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Xile';

  @override
  String get colombia => 'Colòmbia';

  @override
  String get peru => 'Perú';

  @override
  String get venezuela => 'Veneçuela';

  @override
  String get ecuador => 'Equador';

  @override
  String get bolivia => 'Bolívia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panamà';

  @override
  String get nicaragua => 'Nicaragua';

  @override
  String get honduras => 'Hondures';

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
  String get haiti => 'Haití';

  @override
  String get jamaica => 'Jamaica';

  @override
  String get bahamas => 'Bahames';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. i Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suècia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlàndia';

  @override
  String get iceland => 'Islàndia';

  @override
  String get turkey => 'Turquia';

  @override
  String get belgium => 'Bèlgica';

  @override
  String get switzerland => 'Suïssa';

  @override
  String get poland => 'Polònia';

  @override
  String get canada => 'Canadà';

  @override
  String get thailand => 'Tailàndia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sud';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonèsia';

  @override
  String get netherlands => 'Països Baixos';

  @override
  String get changeLanguage => 'Canviar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Canviar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Canviar font';

  @override
  String get selectFont => 'Seleccionar font';

  @override
  String get colorBlindness => 'Visió del color';

  @override
  String get selectColorBlindness => 'Seleccionar mode daltonisme';

  @override
  String get changeColorBlindness => 'Canviar mode daltonisme';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Canviar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Cap';

  @override
  String get protanopia => 'Protanòpia';

  @override
  String get deuteranopia => 'Deuteranòpia';

  @override
  String get tritanopia => 'Tritanòpia';

  @override
  String get achromatopsia => 'Acromatòpsia';

  @override
  String get achromatomaly => 'Acromatòpsia parcial';

  @override
  String get tritanomaly => 'Tritanomalia';

  @override
  String get deuteranomaly => 'Deuteranomalia';

  @override
  String get protanomaly => 'Protanomalia';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Notificacions dinàmiques';

  @override
  String get descriptionDynamicNotification =>
      'Activa les notificacions dinàmiques per rebre actualitzacions en temps real sobre quan el cost és més alt/baix. Mantén-te informat i pren decisions més intel·ligents sobre el teu consum d\'energia.';

  @override
  String get lowestFareNotification => 'Hora més barata';

  @override
  String get descriptionLowestFareNotification =>
      'Quan comença l\'hora més barata del dia.';

  @override
  String get aboveAvgNotification => 'Preu per damunt de la mitjana';

  @override
  String get descriptionAboveAvgNotification =>
      'Quan el preu supera la mitjana del dia.';

  @override
  String get notificationsUnavailable =>
      'No s\'ha pogut accedir a la configuració de notificacions. Es tornarà a intentar la propera vegada que obris aquesta pantalla.';

  @override
  String get peakTime => 'Hora punta';

  @override
  String get detailPeakTime => 'El cost és més alt que el cost mitjà.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recollida de dades';

  @override
  String get accept => 'Acceptar';

  @override
  String get decline => 'Rebutjar';

  @override
  String get update => 'Actualitzar';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Previsió de consum energètic';

  @override
  String get chronologicalPrice => 'Preu cronològic';

  @override
  String get history => 'Historial';

  @override
  String get historySubtitle =>
      'Consulta dies anteriors. Toca\'n un per veure el desglossament complet.';

  @override
  String get monthAverage => 'Mitjana del mes';

  @override
  String get cheapestDay => 'Dia més barat';

  @override
  String get dearestDay => 'Dia més car';

  @override
  String get noHistoryForMonth => 'No hi ha preus publicats per a aquest mes.';

  @override
  String get previousMonth => 'Mes anterior';

  @override
  String get nextMonth => 'Mes següent';

  @override
  String get todayBadge => 'Avui';

  @override
  String get cheaperLegend => 'Més barat';

  @override
  String get dearerLegend => 'Més car';

  @override
  String get bestHours => 'Millors hores';

  @override
  String get bestHoursSubtitle => 'El moment més barat per posar-ho';

  @override
  String get compareSources => 'Compara';

  @override
  String get compareSourcesSubtitle =>
      'Tarifa regulada contra mercat majorista';

  @override
  String get washingMachine => 'Rentadora';

  @override
  String get dishwasher => 'Rentaplats';

  @override
  String get tumbleDryer => 'Assecadora';

  @override
  String get waterHeater => 'Escalfador d\'aigua';

  @override
  String get electricCar => 'Cotxe elèctric';

  @override
  String recommendedSlot(String start) {
    return 'Comença a les $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'de $start a $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Uns $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimació, suposant uns $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Estalvia uns $amount EUR respecte al tram més car';
  }

  @override
  String get otherGoodSlots => 'Altres bones hores';

  @override
  String get tomorrowBadge => 'Demà';

  @override
  String get paidToUse => 'El preu baixa de zero en aquest tram';

  @override
  String get noWindowAvailable =>
      'No queden prou hores publicades avui per a això. Prova un programa més curt o torna quan arribin els preus de demà.';

  @override
  String get noPricesYet =>
      'Encara no hi ha preus desats. Connecta\'t i actualitza.';

  @override
  String get averagePriceLabel => 'Mitjana';

  @override
  String get cheapestLabel => 'Més barat';

  @override
  String get dearestLabel => 'Més car';

  @override
  String intervalsPublished(int count) {
    return '$count intervals';
  }

  @override
  String get regulatedTariff => 'Regulada';

  @override
  String get wholesaleMarket => 'Majorista';

  @override
  String get defaultSourceBadge => 'Predeterminada';

  @override
  String get noDataPublished => 'No hi ha dades publicades per a aquest dia';

  @override
  String get compareExplainer =>
      'La tarifa regulada (PVPC) és la que paga la majoria de les llars. El mercat majorista és el que es paga als generadors: es mou més i pot baixar de zero quan hi ha molta producció solar.';

  @override
  String get retry => 'Torna-ho a provar';

  @override
  String get badRequest => 'La sol·licitud no era vàlida.';

  @override
  String get somethingWentWrong =>
      'No s\'ha pogut contactar amb el servei de preus.';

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
  String get light => 'Clar';

  @override
  String get dark => 'Fosc';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Vidre líquid';

  @override
  String get descriptionLiquidGlass =>
      'Esmerila les barres i els fulls perquè es vegi què hi ha al darrere. Torna a sòlid amb Redueix la transparència o Augmenta el contrast.';

  @override
  String get bandCheap => 'Barat';

  @override
  String get bandAverage => 'Mitjà';

  @override
  String get bandAbove => 'Car';

  @override
  String get bandTop => 'Punta';

  @override
  String get widgetNoData => 'Encara sense preus';

  @override
  String get windowNotification => 'Franja més barata';

  @override
  String get descriptionWindowNotification =>
      'Quan s\'acosta el bloc de tres hores més barat.';

  @override
  String get freeNotification => 'Gairebé gratis';

  @override
  String get descriptionFreeNotification =>
      'Quan la llum baixa a un cèntim per kWh o menys.';

  @override
  String get unusualNotification => 'Dia atípic';

  @override
  String get descriptionUnusualNotification =>
      'Quan el dia s\'aparta molt dels últims trenta.';

  @override
  String get spikeNotification => 'El preu pujarà';

  @override
  String get descriptionSpikeNotification =>
      'Quan l\'hora següent costa el doble que aquesta.';

  @override
  String get sectionAppearance => 'Aparença';

  @override
  String get sectionNotifications => 'Notificacions';

  @override
  String get sectionPrivacy => 'Privacitat';

  @override
  String get sectionAbout => 'Quant a';

  @override
  String get materialStandard => 'Estàndard';

  @override
  String get sectionMaterial => 'Material';

  @override
  String get nowLabel => 'Ara';

  @override
  String get privacyPolicy => 'Política de privacitat';

  @override
  String get privacyPolicyUnavailable =>
      'No s\'ha pogut carregar la política de privacitat. Comprova la connexió i torna-ho a provar.';

  @override
  String get analyticsTitle => 'Ens ajudes a millorar PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill no té comptes. Mai no recollim el teu nom, el teu correu ni la teva ubicació.';

  @override
  String get analyticsWhat =>
      'Si ho permets, comptem quines pantalles s\'obren i amb quina freqüència, associat a un identificador aleatori d\'aquesta instal·lació, mai a tu.';

  @override
  String get analyticsWhy =>
      'Ens diu quines parts de l\'app val la pena millorar. Res d\'això es comparteix ni es ven, i pots canviar d\'opinió a Configuració quan vulguis.';

  @override
  String get analyticsAllow => 'Permet';

  @override
  String get analyticsDecline => 'No, gràcies';

  @override
  String get termsOfService => 'Termes del servei';

  @override
  String get addWidget => 'Widget a la pantalla d\'inici';

  @override
  String get addWidgetAction => 'Afegeix';

  @override
  String get addWidgetIosSteps =>
      'iOS no permet que una app afegeixi el seu propi widget. Mantén premuda la pantalla d\'inici, toca Edita, després Afegeix widget i tria PowerBill.';

  @override
  String get gotIt => 'Entesos';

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
  String get romania => 'Romania';

  @override
  String get saudiArabia => 'Aràbia Saudita';

  @override
  String costRenderedWithTax(String price) {
    return '$price (amb IVA)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (sense IVA)';
  }
}

/// The translations for Catalan Valencian, as used in Spain (`ca_ES`).
class AppLocalizationsCaEs extends AppLocalizationsCa {
  AppLocalizationsCaEs() : super('ca_ES');

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'd/MM/yyyy',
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
    return '$cost $currency (amb IVA)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (sense IVA)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'de $fromString a $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Configuració';

  @override
  String get openSourceLicenses => 'Llicències de codi obert';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Tots els drets reservats.';

  @override
  String get detailBrief =>
      'PowerBill és una eina potent per gestionar i analitzar el consum d\'energia. Proporciona informació detallada sobre els patrons de consum d\'energia, ajudant-te a prendre decisions informades sobre el teu consum energètic.';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraïnès';

  @override
  String get polish => 'Polonès';

  @override
  String get unitedKingdom => 'Regne Unit';

  @override
  String get valencian => 'Valencià';

  @override
  String get catalan => 'Català';

  @override
  String get asturian => 'Asturià';

  @override
  String get basque => 'Basc';

  @override
  String get galician => 'Gallec';

  @override
  String get usa => 'EUA';

  @override
  String get italy => 'Itàlia';

  @override
  String get spain => 'Espanya';

  @override
  String get germany => 'Alemanya';

  @override
  String get france => 'França';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rússia';

  @override
  String get japan => 'Japó';

  @override
  String get china => 'Xina';

  @override
  String get korea => 'Corea';

  @override
  String get india => 'Índia';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'Mèxic';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Xile';

  @override
  String get colombia => 'Colòmbia';

  @override
  String get peru => 'Perú';

  @override
  String get venezuela => 'Veneçuela';

  @override
  String get ecuador => 'Equador';

  @override
  String get bolivia => 'Bolívia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panamà';

  @override
  String get nicaragua => 'Nicaragua';

  @override
  String get honduras => 'Hondures';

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
  String get haiti => 'Haití';

  @override
  String get jamaica => 'Jamaica';

  @override
  String get bahamas => 'Bahames';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. i Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suècia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlàndia';

  @override
  String get iceland => 'Islàndia';

  @override
  String get turkey => 'Turquia';

  @override
  String get belgium => 'Bèlgica';

  @override
  String get switzerland => 'Suïssa';

  @override
  String get poland => 'Polònia';

  @override
  String get canada => 'Canadà';

  @override
  String get thailand => 'Tailàndia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sud';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonèsia';

  @override
  String get netherlands => 'Països Baixos';

  @override
  String get changeLanguage => 'Canviar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Canviar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Canviar font';

  @override
  String get selectFont => 'Seleccionar font';

  @override
  String get colorBlindness => 'Visió del color';

  @override
  String get selectColorBlindness => 'Seleccionar mode daltonisme';

  @override
  String get changeColorBlindness => 'Canviar mode daltonisme';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Canviar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Cap';

  @override
  String get protanopia => 'Protanòpia';

  @override
  String get deuteranopia => 'Deuteranòpia';

  @override
  String get tritanopia => 'Tritanòpia';

  @override
  String get achromatopsia => 'Acromatòpsia';

  @override
  String get achromatomaly => 'Acromatòpsia parcial';

  @override
  String get tritanomaly => 'Tritanomalia';

  @override
  String get deuteranomaly => 'Deuteranomalia';

  @override
  String get protanomaly => 'Protanomalia';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Notificacions dinàmiques';

  @override
  String get descriptionDynamicNotification =>
      'Activa les notificacions dinàmiques per rebre actualitzacions en temps real sobre quan el cost és més alt/baix. Mantén-te informat i pren decisions més intel·ligents sobre el teu consum d\'energia.';

  @override
  String get lowestFareNotification => 'Hora més barata';

  @override
  String get descriptionLowestFareNotification =>
      'Quan comença l\'hora més barata del dia.';

  @override
  String get aboveAvgNotification => 'Preu per damunt de la mitjana';

  @override
  String get descriptionAboveAvgNotification =>
      'Quan el preu supera la mitjana del dia.';

  @override
  String get notificationsUnavailable =>
      'No s\'ha pogut accedir a la configuració de notificacions. Es tornarà a intentar la propera vegada que obris aquesta pantalla.';

  @override
  String get peakTime => 'Hora punta';

  @override
  String get detailPeakTime => 'El cost és més alt que el cost mitjà.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recollida de dades';

  @override
  String get accept => 'Acceptar';

  @override
  String get decline => 'Rebutjar';

  @override
  String get update => 'Actualitzar';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Previsió de consum energètic';

  @override
  String get chronologicalPrice => 'Preu cronològic';

  @override
  String get history => 'Historial';

  @override
  String get historySubtitle =>
      'Consulta dies anteriors. Toca\'n un per veure el desglossament complet.';

  @override
  String get monthAverage => 'Mitjana del mes';

  @override
  String get cheapestDay => 'Dia més barat';

  @override
  String get dearestDay => 'Dia més car';

  @override
  String get noHistoryForMonth => 'No hi ha preus publicats per a aquest mes.';

  @override
  String get previousMonth => 'Mes anterior';

  @override
  String get nextMonth => 'Mes següent';

  @override
  String get todayBadge => 'Avui';

  @override
  String get cheaperLegend => 'Més barat';

  @override
  String get dearerLegend => 'Més car';

  @override
  String get bestHours => 'Millors hores';

  @override
  String get bestHoursSubtitle => 'El moment més barat per posar-ho';

  @override
  String get compareSources => 'Compara';

  @override
  String get compareSourcesSubtitle =>
      'Tarifa regulada contra mercat majorista';

  @override
  String get washingMachine => 'Rentadora';

  @override
  String get dishwasher => 'Rentaplats';

  @override
  String get tumbleDryer => 'Assecadora';

  @override
  String get waterHeater => 'Escalfador d\'aigua';

  @override
  String get electricCar => 'Cotxe elèctric';

  @override
  String recommendedSlot(String start) {
    return 'Comença a les $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'de $start a $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Uns $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimació, suposant uns $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Estalvia uns $amount EUR respecte al tram més car';
  }

  @override
  String get otherGoodSlots => 'Altres bones hores';

  @override
  String get tomorrowBadge => 'Demà';

  @override
  String get paidToUse => 'El preu baixa de zero en aquest tram';

  @override
  String get noWindowAvailable =>
      'No queden prou hores publicades avui per a això. Prova un programa més curt o torna quan arribin els preus de demà.';

  @override
  String get noPricesYet =>
      'Encara no hi ha preus desats. Connecta\'t i actualitza.';

  @override
  String get averagePriceLabel => 'Mitjana';

  @override
  String get cheapestLabel => 'Més barat';

  @override
  String get dearestLabel => 'Més car';

  @override
  String intervalsPublished(int count) {
    return '$count intervals';
  }

  @override
  String get regulatedTariff => 'Regulada';

  @override
  String get wholesaleMarket => 'Majorista';

  @override
  String get defaultSourceBadge => 'Predeterminada';

  @override
  String get noDataPublished => 'No hi ha dades publicades per a aquest dia';

  @override
  String get compareExplainer =>
      'La tarifa regulada (PVPC) és la que paga la majoria de les llars. El mercat majorista és el que es paga als generadors: es mou més i pot baixar de zero quan hi ha molta producció solar.';

  @override
  String get retry => 'Torna-ho a provar';

  @override
  String get badRequest => 'La sol·licitud no era vàlida.';

  @override
  String get somethingWentWrong =>
      'No s\'ha pogut contactar amb el servei de preus.';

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
  String get light => 'Clar';

  @override
  String get dark => 'Fosc';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Vidre líquid';

  @override
  String get descriptionLiquidGlass =>
      'Esmerila les barres i els fulls perquè es vegi què hi ha al darrere. Torna a sòlid amb Redueix la transparència o Augmenta el contrast.';

  @override
  String get bandCheap => 'Barat';

  @override
  String get bandAverage => 'Mitjà';

  @override
  String get bandAbove => 'Car';

  @override
  String get bandTop => 'Punta';

  @override
  String get widgetNoData => 'Encara sense preus';

  @override
  String get windowNotification => 'Franja més barata';

  @override
  String get descriptionWindowNotification =>
      'Quan s\'acosta el bloc de tres hores més barat.';

  @override
  String get freeNotification => 'Gairebé gratis';

  @override
  String get descriptionFreeNotification =>
      'Quan la llum baixa a un cèntim per kWh o menys.';

  @override
  String get unusualNotification => 'Dia atípic';

  @override
  String get descriptionUnusualNotification =>
      'Quan el dia s\'aparta molt dels últims trenta.';

  @override
  String get spikeNotification => 'El preu pujarà';

  @override
  String get descriptionSpikeNotification =>
      'Quan l\'hora següent costa el doble que aquesta.';

  @override
  String get sectionAppearance => 'Aparença';

  @override
  String get sectionNotifications => 'Notificacions';

  @override
  String get sectionPrivacy => 'Privacitat';

  @override
  String get sectionAbout => 'Quant a';

  @override
  String get materialStandard => 'Estàndard';

  @override
  String get sectionMaterial => 'Material';

  @override
  String get nowLabel => 'Ara';

  @override
  String get privacyPolicy => 'Política de privacitat';

  @override
  String get privacyPolicyUnavailable =>
      'No s\'ha pogut carregar la política de privacitat. Comprova la connexió i torna-ho a provar.';

  @override
  String get analyticsTitle => 'Ens ajudes a millorar PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill no té comptes. Mai no recollim el teu nom, el teu correu ni la teva ubicació.';

  @override
  String get analyticsWhat =>
      'Si ho permets, comptem quines pantalles s\'obren i amb quina freqüència, associat a un identificador aleatori d\'aquesta instal·lació, mai a tu.';

  @override
  String get analyticsWhy =>
      'Ens diu quines parts de l\'app val la pena millorar. Res d\'això es comparteix ni es ven, i pots canviar d\'opinió a Configuració quan vulguis.';

  @override
  String get analyticsAllow => 'Permet';

  @override
  String get analyticsDecline => 'No, gràcies';

  @override
  String get termsOfService => 'Termes del servei';

  @override
  String get addWidget => 'Widget a la pantalla d\'inici';

  @override
  String get addWidgetAction => 'Afegeix';

  @override
  String get addWidgetIosSteps =>
      'iOS no permet que una app afegeixi el seu propi widget. Mantén premuda la pantalla d\'inici, toca Edita, després Afegeix widget i tria PowerBill.';

  @override
  String get gotIt => 'Entesos';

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
  String get romania => 'Romania';

  @override
  String get saudiArabia => 'Aràbia Saudita';

  @override
  String costRenderedWithTax(String price) {
    return '$price (amb IVA)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (sense IVA)';
  }
}

/// The translations for Catalan Valencian (`ca_ES_valencia`).
class AppLocalizationsCaEsValencia extends AppLocalizationsCa {
  AppLocalizationsCaEsValencia() : super('ca_ES_valencia');

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'd/MM/yyyy',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String dayWithTime(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'h:mm:ss a',
      localeName,
    );
    final String todayString = todayDateFormat.format(today);

    return '$todayString';
  }

  @override
  String costWithTax(String cost, String currency) {
    return '$cost $currency (incl. impostos)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. impostos)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat(
      'h:mm a',
      localeName,
    );
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('h:mm a', localeName);
    final String toString = toDateFormat.format(to);

    return 'de $fromString a $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Configuració';

  @override
  String get openSourceLicenses => 'Llicències de codi obert';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Tots els drets reservats.';

  @override
  String get detailBrief =>
      'PowerBill és una eina potent per a gestionar i analitzar el teu consum d\'energia. Proporciona informació detallada sobre els teus patrons d\'ús, ajudant-te a prendre decisions informades.';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraïnès';

  @override
  String get polish => 'Polonès';

  @override
  String get unitedKingdom => 'Regne Unit';

  @override
  String get valencian => 'Valencià';

  @override
  String get catalan => 'Català';

  @override
  String get asturian => 'Asturià';

  @override
  String get basque => 'Basc';

  @override
  String get galician => 'Gallec';

  @override
  String get usa => 'EUA';

  @override
  String get italy => 'Itàlia';

  @override
  String get spain => 'Espanya';

  @override
  String get germany => 'Alemanya';

  @override
  String get france => 'França';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rússia';

  @override
  String get japan => 'Japó';

  @override
  String get china => 'Xina';

  @override
  String get korea => 'Corea';

  @override
  String get india => 'Índia';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'Mèxic';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Xile';

  @override
  String get colombia => 'Colòmbia';

  @override
  String get peru => 'Perú';

  @override
  String get venezuela => 'Veneçuela';

  @override
  String get ecuador => 'Equador';

  @override
  String get bolivia => 'Bolívia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panamà';

  @override
  String get nicaragua => 'Nicaragua';

  @override
  String get honduras => 'Hondures';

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
  String get haiti => 'Haití';

  @override
  String get jamaica => 'Jamaica';

  @override
  String get bahamas => 'Bahames';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Trinitat i Tobago';

  @override
  String get guyana => 'Guaiana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suècia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlàndia';

  @override
  String get iceland => 'Islàndia';

  @override
  String get turkey => 'Turquia';

  @override
  String get belgium => 'Bèlgica';

  @override
  String get switzerland => 'Suïssa';

  @override
  String get poland => 'Polònia';

  @override
  String get canada => 'Canadà';

  @override
  String get thailand => 'Tailàndia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sud';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonèsia';

  @override
  String get netherlands => 'Països Baixos';

  @override
  String get changeLanguage => 'Canviar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Canviar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Tipografia';

  @override
  String get changeFont => 'Canviar tipografia';

  @override
  String get selectFont => 'Seleccionar tipografia';

  @override
  String get colorBlindness => 'Visió del color';

  @override
  String get selectColorBlindness => 'Seleccionar mode per a daltonisme';

  @override
  String get changeColorBlindness => 'Canviar mode per a daltonisme';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Canviar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Cap';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Acromatòpsia';

  @override
  String get achromatomaly => 'Acromatomalia';

  @override
  String get tritanomaly => 'Tritanomalía';

  @override
  String get deuteranomaly => 'Deuteranomalía';

  @override
  String get protanomaly => 'Protanomalía';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Notificacions dinàmiques';

  @override
  String get descriptionDynamicNotification =>
      'Activa les notificacions dinàmiques per a rebre actualitzacions en temps real sobre quan el cost és més alt o més baix. Mantén-te informat i pren decisions intel·ligents sobre el teu consum d\'energia.';

  @override
  String get lowestFareNotification => 'Hora més barata';

  @override
  String get descriptionLowestFareNotification =>
      'Quan comença l\'hora més barata del dia.';

  @override
  String get aboveAvgNotification => 'Preu per damunt de la mitjana';

  @override
  String get descriptionAboveAvgNotification =>
      'Quan el preu supera la mitjana del dia.';

  @override
  String get notificationsUnavailable =>
      'No s\'ha pogut accedir a la configuració de notificacions. Es tornarà a intentar la propera vegada que obris esta pantalla.';

  @override
  String get peakTime => 'Hora punta';

  @override
  String get detailPeakTime => 'El cost és superior al cost mitjà.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recollida de dades';

  @override
  String get accept => 'Acceptar';

  @override
  String get decline => 'Rebutjar';

  @override
  String get update => 'Actualitzar';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Previsió de consum energètic';

  @override
  String get chronologicalPrice => 'Preu cronològic';

  @override
  String get history => 'Historial';

  @override
  String get historySubtitle =>
      'Consulta dies anteriors. Toca\'n un per veure el desglossament complet.';

  @override
  String get monthAverage => 'Mitjana del mes';

  @override
  String get cheapestDay => 'Dia més barat';

  @override
  String get dearestDay => 'Dia més car';

  @override
  String get noHistoryForMonth => 'No hi ha preus publicats per a este mes.';

  @override
  String get previousMonth => 'Mes anterior';

  @override
  String get nextMonth => 'Mes següent';

  @override
  String get todayBadge => 'Hui';

  @override
  String get cheaperLegend => 'Més barat';

  @override
  String get dearerLegend => 'Més car';

  @override
  String get bestHours => 'Millors hores';

  @override
  String get bestHoursSubtitle => 'El moment més barat per posar-ho';

  @override
  String get compareSources => 'Compara';

  @override
  String get compareSourcesSubtitle =>
      'Tarifa regulada contra mercat majorista';

  @override
  String get washingMachine => 'Rentadora';

  @override
  String get dishwasher => 'Rentaplats';

  @override
  String get tumbleDryer => 'Assecadora';

  @override
  String get waterHeater => 'Escalfador d\'aigua';

  @override
  String get electricCar => 'Cotxe elèctric';

  @override
  String recommendedSlot(String start) {
    return 'Comença a les $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'de $start a $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Uns $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimació, suposant uns $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Estalvia uns $amount EUR respecte al tram més car';
  }

  @override
  String get otherGoodSlots => 'Altres bones hores';

  @override
  String get tomorrowBadge => 'Demà';

  @override
  String get paidToUse => 'El preu baixa de zero en aquest tram';

  @override
  String get noWindowAvailable =>
      'No queden prou hores publicades hui per a això. Prova un programa més curt o torna quan arriben els preus de demà.';

  @override
  String get noPricesYet =>
      'Encara no hi ha preus desats. Connecta\'t i actualitza.';

  @override
  String get averagePriceLabel => 'Mitjana';

  @override
  String get cheapestLabel => 'Més barat';

  @override
  String get dearestLabel => 'Més car';

  @override
  String intervalsPublished(int count) {
    return '$count intervals';
  }

  @override
  String get regulatedTariff => 'Regulada';

  @override
  String get wholesaleMarket => 'Majorista';

  @override
  String get defaultSourceBadge => 'Predeterminada';

  @override
  String get noDataPublished => 'No hi ha dades publicades per a este dia';

  @override
  String get compareExplainer =>
      'La tarifa regulada (PVPC) és la que paga la majoria de les llars. El mercat majorista és el que es paga als generadors: es mou més i pot baixar de zero quan hi ha molta producció solar.';

  @override
  String get retry => 'Torna-ho a provar';

  @override
  String get badRequest => 'La sol·licitud no era vàlida.';

  @override
  String get somethingWentWrong =>
      'No s\'ha pogut contactar amb el servei de preus.';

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
  String get light => 'Clar';

  @override
  String get dark => 'Fosc';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Vidre líquid';

  @override
  String get descriptionLiquidGlass =>
      'Esmerila les barres i els fulls perquè es vegi què hi ha al darrere. Torna a sòlid amb Redueix la transparència o Augmenta el contrast.';

  @override
  String get bandCheap => 'Barat';

  @override
  String get bandAverage => 'Mitjà';

  @override
  String get bandAbove => 'Car';

  @override
  String get bandTop => 'Punta';

  @override
  String get widgetNoData => 'Encara sense preus';

  @override
  String get windowNotification => 'Franja més barata';

  @override
  String get descriptionWindowNotification =>
      'Quan s\'acosta el bloc de tres hores més barat.';

  @override
  String get freeNotification => 'Gairebé gratis';

  @override
  String get descriptionFreeNotification =>
      'Quan la llum baixa a un cèntim per kWh o menys.';

  @override
  String get unusualNotification => 'Dia atípic';

  @override
  String get descriptionUnusualNotification =>
      'Quan el dia s\'aparta molt dels últims trenta.';

  @override
  String get spikeNotification => 'El preu pujarà';

  @override
  String get descriptionSpikeNotification =>
      'Quan l\'hora següent costa el doble que aquesta.';

  @override
  String get sectionAppearance => 'Aparença';

  @override
  String get sectionNotifications => 'Notificacions';

  @override
  String get sectionPrivacy => 'Privacitat';

  @override
  String get sectionAbout => 'Quant a';

  @override
  String get materialStandard => 'Estàndard';

  @override
  String get sectionMaterial => 'Material';

  @override
  String get nowLabel => 'Ara';

  @override
  String get privacyPolicy => 'Política de privacitat';

  @override
  String get privacyPolicyUnavailable =>
      'No s\'ha pogut carregar la política de privacitat. Comprova la connexió i torna-ho a provar.';

  @override
  String get analyticsTitle => 'Ens ajudes a millorar PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill no té comptes. Mai no recollim el teu nom, el teu correu ni la teva ubicació.';

  @override
  String get analyticsWhat =>
      'Si ho permets, comptem quines pantalles s\'obren i amb quina freqüència, associat a un identificador aleatori d\'aquesta instal·lació, mai a tu.';

  @override
  String get analyticsWhy =>
      'Ens diu quines parts de l\'app val la pena millorar. Res d\'això es comparteix ni es ven, i pots canviar d\'opinió a Configuració quan vulguis.';

  @override
  String get analyticsAllow => 'Permet';

  @override
  String get analyticsDecline => 'No, gràcies';

  @override
  String get termsOfService => 'Termes del servei';

  @override
  String get addWidget => 'Widget a la pantalla d\'inici';

  @override
  String get addWidgetAction => 'Afegeix';

  @override
  String get addWidgetIosSteps =>
      'iOS no permet que una app afegeixi el seu propi widget. Mantén premuda la pantalla d\'inici, toca Edita, després Afegeix widget i tria PowerBill.';

  @override
  String get gotIt => 'Entesos';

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
  String get romania => 'Romania';

  @override
  String get saudiArabia => 'Aràbia Saudita';

  @override
  String costRenderedWithTax(String price) {
    return '$price (incl. impostos)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (excl. impostos)';
  }
}
