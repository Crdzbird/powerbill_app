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
    return '$cost $currency (amb IVA)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (sense IVA)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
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
  String get dayPrices => 'Els preus del dia';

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
    return 'Uns $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimació, suposant uns $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Estalvia uns $amount € respecte al tram més car';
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
      'Esmerila les barres perquè es vegi què hi ha al darrere. Torna a sòlid amb Redueix la transparència o Augmenta el contrast.';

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
  String get sectionAppearance => 'Aparença';

  @override
  String get sectionNotifications => 'Notificacions';

  @override
  String get sectionPrivacy => 'Privacitat';

  @override
  String get sectionAbout => 'Quant a';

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
  String get analyticsCrashes =>
      'Si ho permets, un tancament inesperat també envia un informe amb la versió de l\'app, l\'idioma i la sèrie de preus, per poder-ho arreglar.';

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
  String get sectionSupport => 'Assistència';

  @override
  String get rateApp => 'Valora PowerBill';

  @override
  String get reportProblem => 'Informa d\'un problema';

  @override
  String get reportEmailSubject => 'PowerBill: informe de problema';

  @override
  String get reportEmailBody =>
      'Descriu què ha passat i què esperaves que passés.\n\n---\nLes línies de sota ajuden a identificar la versió. Si us plau, no les esborris.\n';

  @override
  String get reportEmailUnavailable =>
      'En aquest dispositiu no hi ha cap aplicació de correu configurada.';

  @override
  String get discoverTitle => 'Què fa PowerBill';

  @override
  String get discoverSubtitle =>
      'Tot el que sap fer l\'aplicació, en un sol lloc.';

  @override
  String get discoverEntry => 'Funcions';

  @override
  String get discoverNowDetail =>
      'El preu ara mateix, i si per avui és baix, mitjà o alt.';

  @override
  String get discoverForecastDetail =>
      'Cada hora del dia en un gràfic, amb la llista completa a sota.';

  @override
  String get discoverBestHoursDetail =>
      'La franja més barata per a la rentadora, el rentaplats o l\'assecadora, i quant estalvies.';

  @override
  String get discoverCompareDetail =>
      'La tarifa regulada i el mercat majorista, l\'una al costat de l\'altre.';

  @override
  String get discoverHistoryDetail =>
      'Dies i mesos passats, per veure com se situa el d\'avui.';

  @override
  String get discoverNotificationsDetail =>
      'Avisos quan comença l\'hora més barata, quan comença la millor franja per a una càrrega llarga o abans que el preu pugi amb força.';

  @override
  String get discoverWidgetDetail =>
      'El preu d\'avui a la pantalla d\'inici, sense obrir l\'aplicació.';

  @override
  String get discoverColorVisionDetail =>
      'Recolora les franges de preu per a vuit tipus de visió del color, i mai deixa que el color sol porti el significat.';

  @override
  String get discoverGlassDetail =>
      'Barres translúcides que deixen veure els preus, a iOS.';

  @override
  String get discoverHapticsDetail =>
      'Mantén premut el preu per sentir la franja d\'avui picada en codi Morse.';

  @override
  String get bandHapticHint => 'Mantén premut per sentir la franja';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band és $morse en Morse';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Preu actual $price, $band per avui';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'a la mitjana';

  @override
  String get a11yBandAbove => 'per sobre de la mitjana';

  @override
  String get a11yChart =>
      'Gràfic dels preus d\'avui hora per hora. Recorre la llista de sota per a cada hora.';

  @override
  String get a11yRefresh => 'Torna a carregar els preus d\'avui';

  @override
  String get bandHapticTitle => 'Sent el preu';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'el més car del dia';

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

  @override
  String unitWithTax(String unit) {
    return '$unit (amb IVA)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (sense IVA)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Avui va de $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Ara, $period';
  }

  @override
  String get pricesExcludeTax => 'Els preus mostrats no inclouen impostos.';

  @override
  String get hapticTitle => 'Vols sentir el preu?';

  @override
  String get hapticWhat =>
      'Mantén premut el preu a la pantalla principal i PowerBill marca el nivell d\'avui en Morse: una sola lletra, menys d\'un segon.';

  @override
  String get hapticWhy =>
      'El nivell es mostra amb un color, una paraula i una barra: tot demana mirar. Això és el mateix pel tacte, per comprovar-ho tot sortint per la porta.';

  @override
  String get hapticEnable => 'Activa-ho';

  @override
  String get hapticSkip => 'Ara no';

  @override
  String get hapticSetting => 'Avís hàptic del preu';

  @override
  String get alertCheapestHourTitle => 'Hora més barata';

  @override
  String get alertCheapestHourBody => 'Ara comença l\'hora més barata del dia.';

  @override
  String get alertCheapestWindowTitle => 'Millor franja';

  @override
  String get alertCheapestWindowBody =>
      'Ara comença la millor franja per a la rentadora o l\'assecadora.';

  @override
  String get alertPriceSpikeTitle => 'El preu pujarà';

  @override
  String get alertPriceSpikeBody =>
      'El preu puja amb força durant la propera hora.';

  @override
  String get alertBelowThresholdTitle => 'Per sota del teu preu';

  @override
  String get alertBelowThresholdBody =>
      'El preu ha baixat fins a la xifra que vas fixar.';

  @override
  String get alertThresholdDecrease => 'Baixar el preu';

  @override
  String get alertThresholdIncrease => 'Pujar el preu';

  @override
  String get applianceAdd => 'Afegir';

  @override
  String get applianceNewTitle => 'Afegir un aparell';

  @override
  String get applianceNameLabel => 'Nom';

  @override
  String get applianceWattsLabel => 'Watts';

  @override
  String applianceWattsRange(String min, String max) {
    return 'De $min a $max W';
  }

  @override
  String get applianceRunLabel => 'Quant triga';

  @override
  String get applianceSave => 'Desar';

  @override
  String get widgetCheapestToday => 'El més barat avui';

  @override
  String get countdownStart => 'Seguir a la pantalla de bloqueig';

  @override
  String get countdownStop => 'Deixar de seguir';

  @override
  String get countdownWaiting => 'Arriben les hores barates';

  @override
  String get countdownRunning => 'Hores barates ara';

  @override
  String get ranIt => 'L\'he posat';

  @override
  String get ranItDone => 'Registrat';

  @override
  String get thisMonthTitle => 'Aquest mes';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos registrats',
      one: '$count ús registrat',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Han costat $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € menys que a les pitjors hores';
  }

  @override
  String get thisMonthBasis =>
      'Enfront de la franja més cara de la mateixa durada, cada dia';

  @override
  String get yourTariffTitle => 'La teva tarifa';

  @override
  String get yourTariffInvite =>
      'Digues-nos què pagues i ho comparem amb el PVPC.';

  @override
  String get yourTariffNotEnough => 'Encara no hi ha prou dies per comparar.';

  @override
  String get yourTariffAdd => 'Afegir la meva tarifa';

  @override
  String get yourTariffEdit => 'Editar';

  @override
  String yourTariffDearer(String gap) {
    return 'La teva costa $gap €/kWh més';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'La teva costa $gap €/kWh menys';
  }

  @override
  String get yourTariffLevel => 'Estan igualades';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'La teva $mine, PVPC $market, per kWh sense impostos';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Sobre $days dies, suposant el mateix consum cada hora';
  }

  @override
  String get yourTariffSheetTitle => 'El que pagues';

  @override
  String get yourTariffBanded => 'Tres preus per període';

  @override
  String get yourTariffBandedHint => 'Per a un contracte 2.0TD';

  @override
  String get yourTariffFlat => 'Preu per kWh';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Pla';

  @override
  String get yourTariffValle => 'Vall';

  @override
  String get yourTariffBeforeTax => 'Sense impostos';

  @override
  String get yourTariffForget => 'Oblidar la meva tarifa';

  @override
  String get chargeTitle => 'Carregar el cotxe';

  @override
  String get chargeOpen => 'Planificar una càrrega';

  @override
  String get chargeSubtitle =>
      'Les hores més barates abans de la teva hora límit, encara que no siguin seguides.';

  @override
  String get chargeTarget => 'Energia necessària (kWh)';

  @override
  String get chargePower => 'Potència del carregador (kW)';

  @override
  String get chargeReadyBy => 'Llest a les';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Aporta $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit de mitjana';
  }

  @override
  String chargeShort(String energy) {
    return 'Falten $energy kWh per aleshores';
  }

  @override
  String get sectionPrices => 'Preus';

  @override
  String get seriesLabel => 'Sèrie del PVPC';

  @override
  String get seriesMainland => 'Península, Canàries i Balears';

  @override
  String get seriesMainlandHint => 'Un únic preu publicat per a totes tres';

  @override
  String get seriesCeutaHint => 'Té el seu propi preu publicat';

  @override
  String get generationTitle => 'La xarxa avui';

  @override
  String generationRenewable(String share) {
    return '$share renovable';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily =>
      'Per a tot el dia. No es publiquen dades per hora.';

  @override
  String get sharePlan => 'Compartir el pla';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: de $from a $to, uns $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'L\'hora més barata de demà';

  @override
  String get alertTomorrowHint => 'T\'avisem la tarda en què es publica';

  @override
  String get digestTitle => 'La teva setmana';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos, $cost €.',
      one: '$count ús, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days dies seguits.';
  }

  @override
  String get digestSwitch => 'Resum setmanal';

  @override
  String get digestHint => 'Un repàs el diumenge a la tarda al que has posat';

  @override
  String get updateTitle => 'Hi ha una versió nova';

  @override
  String get updateBody =>
      'Aquesta versió ja no és la més recent. En actualitzar obtindràs les últimes correccions i millores.';

  @override
  String updateVersion(String version) {
    return 'Versió $version';
  }

  @override
  String get updateNow => 'Actualitzar';

  @override
  String get updateLater => 'Més tard';

  @override
  String get tomorrowAverageLabel => 'Demà, de mitjana';

  @override
  String tomorrowPendingValue(String time) {
    return 'Després de les $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Quan es publiquin els preus de l\'endemà';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % més barat que avui';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % més car que avui';
  }

  @override
  String get tomorrowLevel => 'Més o menys com avui';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Més barat: $period';
  }

  @override
  String get windowCostLabel => 'Costa uns';

  @override
  String get windowSavingLabel => 'Estalvies uns';

  @override
  String get windowSavingDetail => 'respecte a la franja més cara';

  @override
  String get quietHoursTitle => 'Hores de silenci';

  @override
  String get quietHoursHint =>
      'Els avisos arriben igualment, sense so ni vibració';

  @override
  String get quietHoursFrom => 'Des de';

  @override
  String get quietHoursUntil => 'Fins a';

  @override
  String get notificationShow => 'Mostra';

  @override
  String startNowUntil(String end) {
    return 'Comença ara, barat fins a les $end';
  }

  @override
  String get cheapestStillToCome => 'Més barat del que queda';

  @override
  String get pricesIncludeTax => 'Els preus mostrats inclouen impostos.';

  @override
  String get compareTaxNote =>
      'Les tarifes inclouen impostos. El mercat majorista es mostra sense impostos.';

  @override
  String sameAsSourceToday(String source) {
    return 'Avui, els mateixos preus que $source';
  }
}

/// The translations for Catalan Valencian, as used in Spain (`ca_ES`).
class AppLocalizationsCaEs extends AppLocalizationsCa {
  AppLocalizationsCaEs() : super('ca_ES');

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
    return '$cost $currency (amb IVA)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (sense IVA)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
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
  String get dayPrices => 'Els preus del dia';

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
    return 'Uns $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimació, suposant uns $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Estalvia uns $amount € respecte al tram més car';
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
      'Esmerila les barres perquè es vegi què hi ha al darrere. Torna a sòlid amb Redueix la transparència o Augmenta el contrast.';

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
  String get sectionAppearance => 'Aparença';

  @override
  String get sectionNotifications => 'Notificacions';

  @override
  String get sectionPrivacy => 'Privacitat';

  @override
  String get sectionAbout => 'Quant a';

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
  String get analyticsCrashes =>
      'Si ho permets, un tancament inesperat també envia un informe amb la versió de l\'app, l\'idioma i la sèrie de preus, per poder-ho arreglar.';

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
  String get sectionSupport => 'Assistència';

  @override
  String get rateApp => 'Valora PowerBill';

  @override
  String get reportProblem => 'Informa d\'un problema';

  @override
  String get reportEmailSubject => 'PowerBill: informe de problema';

  @override
  String get reportEmailBody =>
      'Descriu què ha passat i què esperaves que passés.\n\n---\nLes línies de sota ajuden a identificar la versió. Si us plau, no les esborris.\n';

  @override
  String get reportEmailUnavailable =>
      'En aquest dispositiu no hi ha cap aplicació de correu configurada.';

  @override
  String get discoverTitle => 'Què fa PowerBill';

  @override
  String get discoverSubtitle =>
      'Tot el que sap fer l\'aplicació, en un sol lloc.';

  @override
  String get discoverEntry => 'Funcions';

  @override
  String get discoverNowDetail =>
      'El preu ara mateix, i si per avui és baix, mitjà o alt.';

  @override
  String get discoverForecastDetail =>
      'Cada hora del dia en un gràfic, amb la llista completa a sota.';

  @override
  String get discoverBestHoursDetail =>
      'La franja més barata per a la rentadora, el rentaplats o l\'assecadora, i quant estalvies.';

  @override
  String get discoverCompareDetail =>
      'La tarifa regulada i el mercat majorista, l\'una al costat de l\'altre.';

  @override
  String get discoverHistoryDetail =>
      'Dies i mesos passats, per veure com se situa el d\'avui.';

  @override
  String get discoverNotificationsDetail =>
      'Avisos quan comença l\'hora més barata, quan comença la millor franja per a una càrrega llarga o abans que el preu pugi amb força.';

  @override
  String get discoverWidgetDetail =>
      'El preu d\'avui a la pantalla d\'inici, sense obrir l\'aplicació.';

  @override
  String get discoverColorVisionDetail =>
      'Recolora les franges de preu per a vuit tipus de visió del color, i mai deixa que el color sol porti el significat.';

  @override
  String get discoverGlassDetail =>
      'Barres translúcides que deixen veure els preus, a iOS.';

  @override
  String get discoverHapticsDetail =>
      'Mantén premut el preu per sentir la franja d\'avui picada en codi Morse.';

  @override
  String get bandHapticHint => 'Mantén premut per sentir la franja';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band és $morse en Morse';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Preu actual $price, $band per avui';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'a la mitjana';

  @override
  String get a11yBandAbove => 'per sobre de la mitjana';

  @override
  String get a11yChart =>
      'Gràfic dels preus d\'avui hora per hora. Recorre la llista de sota per a cada hora.';

  @override
  String get a11yRefresh => 'Torna a carregar els preus d\'avui';

  @override
  String get bandHapticTitle => 'Sent el preu';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'el més car del dia';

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

  @override
  String unitWithTax(String unit) {
    return '$unit (amb IVA)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (sense IVA)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Avui va de $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Ara, $period';
  }

  @override
  String get pricesExcludeTax => 'Els preus mostrats no inclouen impostos.';

  @override
  String get hapticTitle => 'Vols sentir el preu?';

  @override
  String get hapticWhat =>
      'Mantén premut el preu a la pantalla principal i PowerBill marca el nivell d\'avui en Morse: una sola lletra, menys d\'un segon.';

  @override
  String get hapticWhy =>
      'El nivell es mostra amb un color, una paraula i una barra: tot demana mirar. Això és el mateix pel tacte, per comprovar-ho tot sortint per la porta.';

  @override
  String get hapticEnable => 'Activa-ho';

  @override
  String get hapticSkip => 'Ara no';

  @override
  String get hapticSetting => 'Avís hàptic del preu';

  @override
  String get alertCheapestHourTitle => 'Hora més barata';

  @override
  String get alertCheapestHourBody => 'Ara comença l\'hora més barata del dia.';

  @override
  String get alertCheapestWindowTitle => 'Millor franja';

  @override
  String get alertCheapestWindowBody =>
      'Ara comença la millor franja per a la rentadora o l\'assecadora.';

  @override
  String get alertPriceSpikeTitle => 'El preu pujarà';

  @override
  String get alertPriceSpikeBody =>
      'El preu puja amb força durant la propera hora.';

  @override
  String get alertBelowThresholdTitle => 'Per sota del teu preu';

  @override
  String get alertBelowThresholdBody =>
      'El preu ha baixat fins a la xifra que vas fixar.';

  @override
  String get alertThresholdDecrease => 'Baixar el preu';

  @override
  String get alertThresholdIncrease => 'Pujar el preu';

  @override
  String get applianceAdd => 'Afegir';

  @override
  String get applianceNewTitle => 'Afegir un aparell';

  @override
  String get applianceNameLabel => 'Nom';

  @override
  String get applianceWattsLabel => 'Watts';

  @override
  String applianceWattsRange(String min, String max) {
    return 'De $min a $max W';
  }

  @override
  String get applianceRunLabel => 'Quant triga';

  @override
  String get applianceSave => 'Desar';

  @override
  String get widgetCheapestToday => 'El més barat avui';

  @override
  String get countdownStart => 'Seguir a la pantalla de bloqueig';

  @override
  String get countdownStop => 'Deixar de seguir';

  @override
  String get countdownWaiting => 'Arriben les hores barates';

  @override
  String get countdownRunning => 'Hores barates ara';

  @override
  String get ranIt => 'L\'he posat';

  @override
  String get ranItDone => 'Registrat';

  @override
  String get thisMonthTitle => 'Aquest mes';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos registrats',
      one: '$count ús registrat',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Han costat $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € menys que a les pitjors hores';
  }

  @override
  String get thisMonthBasis =>
      'Enfront de la franja més cara de la mateixa durada, cada dia';

  @override
  String get yourTariffTitle => 'La teva tarifa';

  @override
  String get yourTariffInvite =>
      'Digues-nos què pagues i ho comparem amb el PVPC.';

  @override
  String get yourTariffNotEnough => 'Encara no hi ha prou dies per comparar.';

  @override
  String get yourTariffAdd => 'Afegir la meva tarifa';

  @override
  String get yourTariffEdit => 'Editar';

  @override
  String yourTariffDearer(String gap) {
    return 'La teva costa $gap €/kWh més';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'La teva costa $gap €/kWh menys';
  }

  @override
  String get yourTariffLevel => 'Estan igualades';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'La teva $mine, PVPC $market, per kWh sense impostos';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Sobre $days dies, suposant el mateix consum cada hora';
  }

  @override
  String get yourTariffSheetTitle => 'El que pagues';

  @override
  String get yourTariffBanded => 'Tres preus per període';

  @override
  String get yourTariffBandedHint => 'Per a un contracte 2.0TD';

  @override
  String get yourTariffFlat => 'Preu per kWh';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Pla';

  @override
  String get yourTariffValle => 'Vall';

  @override
  String get yourTariffBeforeTax => 'Sense impostos';

  @override
  String get yourTariffForget => 'Oblidar la meva tarifa';

  @override
  String get chargeTitle => 'Carregar el cotxe';

  @override
  String get chargeOpen => 'Planificar una càrrega';

  @override
  String get chargeSubtitle =>
      'Les hores més barates abans de la teva hora límit, encara que no siguin seguides.';

  @override
  String get chargeTarget => 'Energia necessària (kWh)';

  @override
  String get chargePower => 'Potència del carregador (kW)';

  @override
  String get chargeReadyBy => 'Llest a les';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Aporta $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit de mitjana';
  }

  @override
  String chargeShort(String energy) {
    return 'Falten $energy kWh per aleshores';
  }

  @override
  String get sectionPrices => 'Preus';

  @override
  String get seriesLabel => 'Sèrie del PVPC';

  @override
  String get seriesMainland => 'Península, Canàries i Balears';

  @override
  String get seriesMainlandHint => 'Un únic preu publicat per a totes tres';

  @override
  String get seriesCeutaHint => 'Té el seu propi preu publicat';

  @override
  String get generationTitle => 'La xarxa avui';

  @override
  String generationRenewable(String share) {
    return '$share renovable';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily =>
      'Per a tot el dia. No es publiquen dades per hora.';

  @override
  String get sharePlan => 'Compartir el pla';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: de $from a $to, uns $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'L\'hora més barata de demà';

  @override
  String get alertTomorrowHint => 'T\'avisem la tarda en què es publica';

  @override
  String get digestTitle => 'La teva setmana';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos, $cost €.',
      one: '$count ús, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days dies seguits.';
  }

  @override
  String get digestSwitch => 'Resum setmanal';

  @override
  String get digestHint => 'Un repàs el diumenge a la tarda al que has posat';

  @override
  String get updateTitle => 'Hi ha una versió nova';

  @override
  String get updateBody =>
      'Aquesta versió ja no és la més recent. En actualitzar obtindràs les últimes correccions i millores.';

  @override
  String updateVersion(String version) {
    return 'Versió $version';
  }

  @override
  String get updateNow => 'Actualitzar';

  @override
  String get updateLater => 'Més tard';

  @override
  String get tomorrowAverageLabel => 'Demà, de mitjana';

  @override
  String tomorrowPendingValue(String time) {
    return 'Després de les $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Quan es publiquin els preus de l\'endemà';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % més barat que avui';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % més car que avui';
  }

  @override
  String get tomorrowLevel => 'Més o menys com avui';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Més barat: $period';
  }

  @override
  String get windowCostLabel => 'Costa uns';

  @override
  String get windowSavingLabel => 'Estalvies uns';

  @override
  String get windowSavingDetail => 'respecte a la franja més cara';

  @override
  String get quietHoursTitle => 'Hores de silenci';

  @override
  String get quietHoursHint =>
      'Els avisos arriben igualment, sense so ni vibració';

  @override
  String get quietHoursFrom => 'Des de';

  @override
  String get quietHoursUntil => 'Fins a';

  @override
  String get notificationShow => 'Mostra';

  @override
  String startNowUntil(String end) {
    return 'Comença ara, barat fins a les $end';
  }

  @override
  String get cheapestStillToCome => 'Més barat del que queda';

  @override
  String get pricesIncludeTax => 'Els preus mostrats inclouen impostos.';

  @override
  String get compareTaxNote =>
      'Les tarifes inclouen impostos. El mercat majorista es mostra sense impostos.';

  @override
  String sameAsSourceToday(String source) {
    return 'Avui, els mateixos preus que $source';
  }
}

/// The translations for Catalan Valencian (`ca_ES_valencia`).
class AppLocalizationsCaEsValencia extends AppLocalizationsCa {
  AppLocalizationsCaEsValencia() : super('ca_ES_valencia');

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
    return '$cost $currency (incl. impostos)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. impostos)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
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
  String get dayPrices => 'Els preus del dia';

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
    return 'Uns $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimació, suposant uns $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Estalvia uns $amount € respecte al tram més car';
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
      'Esmerila les barres perquè es vegi què hi ha al darrere. Torna a sòlid amb Redueix la transparència o Augmenta el contrast.';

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
  String get sectionAppearance => 'Aparença';

  @override
  String get sectionNotifications => 'Notificacions';

  @override
  String get sectionPrivacy => 'Privacitat';

  @override
  String get sectionAbout => 'Quant a';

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
  String get analyticsCrashes =>
      'Si ho permets, un tancament inesperat també envia un informe amb la versió de l\'app, l\'idioma i la sèrie de preus, per poder-ho arreglar.';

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
  String get sectionSupport => 'Assistència';

  @override
  String get rateApp => 'Valora PowerBill';

  @override
  String get reportProblem => 'Informa d\'un problema';

  @override
  String get reportEmailSubject => 'PowerBill: informe de problema';

  @override
  String get reportEmailBody =>
      'Descriu què ha passat i què esperaves que passés.\n\n---\nLes línies de sota ajuden a identificar la versió. Si us plau, no les esborris.\n';

  @override
  String get reportEmailUnavailable =>
      'En aquest dispositiu no hi ha cap aplicació de correu configurada.';

  @override
  String get discoverTitle => 'Què fa PowerBill';

  @override
  String get discoverSubtitle =>
      'Tot el que sap fer l\'aplicació, en un sol lloc.';

  @override
  String get discoverEntry => 'Funcions';

  @override
  String get discoverNowDetail =>
      'El preu ara mateix, i si per avui és baix, mitjà o alt.';

  @override
  String get discoverForecastDetail =>
      'Cada hora del dia en un gràfic, amb la llista completa a sota.';

  @override
  String get discoverBestHoursDetail =>
      'La franja més barata per a la rentadora, el rentaplats o l\'assecadora, i quant estalvies.';

  @override
  String get discoverCompareDetail =>
      'La tarifa regulada i el mercat majorista, l\'una al costat de l\'altre.';

  @override
  String get discoverHistoryDetail =>
      'Dies i mesos passats, per veure com se situa el d\'avui.';

  @override
  String get discoverNotificationsDetail =>
      'Avisos quan comença l\'hora més barata, quan comença la millor franja per a una càrrega llarga o abans que el preu pugi amb força.';

  @override
  String get discoverWidgetDetail =>
      'El preu d\'avui a la pantalla d\'inici, sense obrir l\'aplicació.';

  @override
  String get discoverColorVisionDetail =>
      'Recolora les franges de preu per a vuit tipus de visió del color, i mai deixa que el color sol porti el significat.';

  @override
  String get discoverGlassDetail =>
      'Barres translúcides que deixen veure els preus, a iOS.';

  @override
  String get discoverHapticsDetail =>
      'Mantén premut el preu per sentir la franja d\'avui picada en codi Morse.';

  @override
  String get bandHapticHint => 'Mantén premut per sentir la franja';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band és $morse en Morse';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Preu actual $price, $band per avui';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'a la mitjana';

  @override
  String get a11yBandAbove => 'per sobre de la mitjana';

  @override
  String get a11yChart =>
      'Gràfic dels preus d\'avui hora per hora. Recorre la llista de sota per a cada hora.';

  @override
  String get a11yRefresh => 'Torna a carregar els preus d\'avui';

  @override
  String get bandHapticTitle => 'Sent el preu';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'el més car del dia';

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

  @override
  String unitWithTax(String unit) {
    return '$unit (incl. impostos)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (excl. impostos)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Hui va de $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Ara, $period';
  }

  @override
  String get pricesExcludeTax => 'Els preus mostrats no inclouen impostos.';

  @override
  String get hapticTitle => 'Vols sentir el preu?';

  @override
  String get hapticWhat =>
      'Mantén premut el preu a la pantalla principal i PowerBill marca el nivell d\'avui en Morse: una sola lletra, menys d\'un segon.';

  @override
  String get hapticWhy =>
      'El nivell es mostra amb un color, una paraula i una barra: tot demana mirar. Això és el mateix pel tacte, per comprovar-ho tot sortint per la porta.';

  @override
  String get hapticEnable => 'Activa-ho';

  @override
  String get hapticSkip => 'Ara no';

  @override
  String get hapticSetting => 'Avís hàptic del preu';

  @override
  String get alertCheapestHourTitle => 'Hora més barata';

  @override
  String get alertCheapestHourBody => 'Ara comença l\'hora més barata del dia.';

  @override
  String get alertCheapestWindowTitle => 'Millor franja';

  @override
  String get alertCheapestWindowBody =>
      'Ara comença la millor franja per a la rentadora o l\'assecadora.';

  @override
  String get alertPriceSpikeTitle => 'El preu pujarà';

  @override
  String get alertPriceSpikeBody =>
      'El preu puja amb força durant la propera hora.';

  @override
  String get alertBelowThresholdTitle => 'Per sota del teu preu';

  @override
  String get alertBelowThresholdBody =>
      'El preu ha baixat fins a la xifra que vas fixar.';

  @override
  String get alertThresholdDecrease => 'Baixar el preu';

  @override
  String get alertThresholdIncrease => 'Pujar el preu';

  @override
  String get applianceAdd => 'Afegir';

  @override
  String get applianceNewTitle => 'Afegir un aparell';

  @override
  String get applianceNameLabel => 'Nom';

  @override
  String get applianceWattsLabel => 'Watts';

  @override
  String applianceWattsRange(String min, String max) {
    return 'De $min a $max W';
  }

  @override
  String get applianceRunLabel => 'Quant triga';

  @override
  String get applianceSave => 'Desar';

  @override
  String get widgetCheapestToday => 'El més barat avui';

  @override
  String get countdownStart => 'Seguir a la pantalla de bloqueig';

  @override
  String get countdownStop => 'Deixar de seguir';

  @override
  String get countdownWaiting => 'Arriben les hores barates';

  @override
  String get countdownRunning => 'Hores barates ara';

  @override
  String get ranIt => 'L\'he posat';

  @override
  String get ranItDone => 'Registrat';

  @override
  String get thisMonthTitle => 'Aquest mes';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos registrats',
      one: '$count ús registrat',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Han costat $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € menys que a les pitjors hores';
  }

  @override
  String get thisMonthBasis =>
      'Enfront de la franja més cara de la mateixa durada, cada dia';

  @override
  String get yourTariffTitle => 'La teva tarifa';

  @override
  String get yourTariffInvite =>
      'Digues-nos què pagues i ho comparem amb el PVPC.';

  @override
  String get yourTariffNotEnough => 'Encara no hi ha prou dies per comparar.';

  @override
  String get yourTariffAdd => 'Afegir la meva tarifa';

  @override
  String get yourTariffEdit => 'Editar';

  @override
  String yourTariffDearer(String gap) {
    return 'La teva costa $gap €/kWh més';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'La teva costa $gap €/kWh menys';
  }

  @override
  String get yourTariffLevel => 'Estan igualades';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'La teva $mine, PVPC $market, per kWh sense impostos';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Sobre $days dies, suposant el mateix consum cada hora';
  }

  @override
  String get yourTariffSheetTitle => 'El que pagues';

  @override
  String get yourTariffBanded => 'Tres preus per període';

  @override
  String get yourTariffBandedHint => 'Per a un contracte 2.0TD';

  @override
  String get yourTariffFlat => 'Preu per kWh';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Pla';

  @override
  String get yourTariffValle => 'Vall';

  @override
  String get yourTariffBeforeTax => 'Sense impostos';

  @override
  String get yourTariffForget => 'Oblidar la meva tarifa';

  @override
  String get chargeTitle => 'Carregar el cotxe';

  @override
  String get chargeOpen => 'Planificar una càrrega';

  @override
  String get chargeSubtitle =>
      'Les hores més barates abans de la teva hora límit, encara que no siguin seguides.';

  @override
  String get chargeTarget => 'Energia necessària (kWh)';

  @override
  String get chargePower => 'Potència del carregador (kW)';

  @override
  String get chargeReadyBy => 'Llest a les';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Aporta $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit de mitjana';
  }

  @override
  String chargeShort(String energy) {
    return 'Falten $energy kWh per aleshores';
  }

  @override
  String get sectionPrices => 'Preus';

  @override
  String get seriesLabel => 'Sèrie del PVPC';

  @override
  String get seriesMainland => 'Península, Canàries i Balears';

  @override
  String get seriesMainlandHint => 'Un únic preu publicat per a totes tres';

  @override
  String get seriesCeutaHint => 'Té el seu propi preu publicat';

  @override
  String get generationTitle => 'La xarxa avui';

  @override
  String generationRenewable(String share) {
    return '$share renovable';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily =>
      'Per a tot el dia. No es publiquen dades per hora.';

  @override
  String get sharePlan => 'Compartir el pla';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: de $from a $to, uns $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'L\'hora més barata de demà';

  @override
  String get alertTomorrowHint => 'T\'avisem la tarda en què es publica';

  @override
  String get digestTitle => 'La teva setmana';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos, $cost €.',
      one: '$count ús, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days dies seguits.';
  }

  @override
  String get digestSwitch => 'Resum setmanal';

  @override
  String get digestHint => 'Un repàs el diumenge a la tarda al que has posat';

  @override
  String get updateTitle => 'Hi ha una versió nova';

  @override
  String get updateBody =>
      'Aquesta versió ja no és la més recent. En actualitzar obtindràs les últimes correccions i millores.';

  @override
  String updateVersion(String version) {
    return 'Versió $version';
  }

  @override
  String get updateNow => 'Actualitzar';

  @override
  String get updateLater => 'Més tard';

  @override
  String get tomorrowAverageLabel => 'Demà, de mitjana';

  @override
  String tomorrowPendingValue(String time) {
    return 'Després de les $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Quan es publiquin els preus de l\'endemà';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % més barat que avui';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % més car que avui';
  }

  @override
  String get tomorrowLevel => 'Més o menys com avui';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Més barat: $period';
  }

  @override
  String get windowCostLabel => 'Costa uns';

  @override
  String get windowSavingLabel => 'Estalvies uns';

  @override
  String get windowSavingDetail => 'respecte a la franja més cara';

  @override
  String get quietHoursTitle => 'Hores de silenci';

  @override
  String get quietHoursHint =>
      'Els avisos arriben igualment, sense so ni vibració';

  @override
  String get quietHoursFrom => 'Des de';

  @override
  String get quietHoursUntil => 'Fins a';

  @override
  String get notificationShow => 'Mostra';

  @override
  String startNowUntil(String end) {
    return 'Comença ara, barat fins a les $end';
  }

  @override
  String get cheapestStillToCome => 'Més barat del que queda';

  @override
  String get pricesIncludeTax => 'Els preus mostrats inclouen impostos.';

  @override
  String get compareTaxNote =>
      'Les tarifes inclouen impostos. El mercat majorista es mostra sense impostos.';

  @override
  String sameAsSourceToday(String source) {
    return 'Avui, els mateixos preus que $source';
  }
}
