// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Galician (`gl`).
class AppLocalizationsGl extends AppLocalizations {
  AppLocalizationsGl([String locale = 'gl']) : super(locale);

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
    return '$cost $currency (IVE incl.)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (sen IVE)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'das $fromString ás $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Axustes';

  @override
  String get openSourceLicenses => 'Licenzas de código aberto';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Todos os dereitos reservados.';

  @override
  String get detailBrief =>
      'PowerBill é unha ferramenta potente para xestionar e analizar o teu consumo de enerxía. Ofrece información detallada sobre os teus hábitos de consumo e axúdache a tomar decisións informadas.';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraína';

  @override
  String get polish => 'Polonia';

  @override
  String get unitedKingdom => 'Reino Unido';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalán';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Éuscaro';

  @override
  String get galician => 'Galego';

  @override
  String get usa => 'EUA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'España';

  @override
  String get germany => 'Alemaña';

  @override
  String get france => 'Francia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rusia';

  @override
  String get japan => 'Xapón';

  @override
  String get china => 'China';

  @override
  String get korea => 'Corea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'México';

  @override
  String get argentina => 'Arxentina';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Colombia';

  @override
  String get peru => 'Perú';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Ecuador';

  @override
  String get bolivia => 'Bolivia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panamá';

  @override
  String get nicaragua => 'Nicaragua';

  @override
  String get honduras => 'Honduras';

  @override
  String get elSalvador => 'O Salvador';

  @override
  String get guatemala => 'Guatemala';

  @override
  String get belize => 'Belice';

  @override
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Rep. Dom.';

  @override
  String get puertoRico => 'P. Rico';

  @override
  String get haiti => 'Haití';

  @override
  String get jamaica => 'Xamaica';

  @override
  String get bahamas => 'Bahamas';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. e Tob.';

  @override
  String get guyana => 'Güiana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suecia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islandia';

  @override
  String get turkey => 'Turquía';

  @override
  String get belgium => 'Bélxica';

  @override
  String get switzerland => 'Suíza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canadá';

  @override
  String get thailand => 'Tailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea do Sur';

  @override
  String get taiwan => 'Taiwán';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Países Baixos';

  @override
  String get changeLanguage => 'Cambiar idioma';

  @override
  String get selectLanguage => 'Escolle o idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Cambiar tema';

  @override
  String get selectTheme => 'Escolle o tema';

  @override
  String get font => 'Tipo de letra';

  @override
  String get changeFont => 'Cambiar tipo de letra';

  @override
  String get selectFont => 'Escolle o tipo de letra';

  @override
  String get colorBlindness => 'Visión da cor';

  @override
  String get selectColorBlindness => 'Escolle o modo de visión da cor';

  @override
  String get changeColorBlindness => 'Cambiar o modo de visión da cor';

  @override
  String get color => 'Cor';

  @override
  String get changeColor => 'Cambiar cor';

  @override
  String get selectColor => 'Escolle a cor';

  @override
  String get none => 'Ningún';

  @override
  String get protanopia => 'Protanopía';

  @override
  String get deuteranopia => 'Deuteranopía';

  @override
  String get tritanopia => 'Tritanopía';

  @override
  String get achromatopsia => 'Acromatopsía';

  @override
  String get achromatomaly => 'Acromatomalía';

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
      'Non se puido acceder aos axustes de notificacións. Volverase tentar a próxima vez que abras esta pantalla.';

  @override
  String get peakTime => 'Hora punta';

  @override
  String get detailPeakTime => 'O custo é superior ao custo medio.';

  @override
  String get gdpr => 'RXPD';

  @override
  String get dataCollection => 'Recollida e uso de datos';

  @override
  String get accept => 'Aceptar';

  @override
  String get decline => 'Rexeitar';

  @override
  String get update => 'Actualizar';

  @override
  String get dayPrices => 'Os prezos do día';

  @override
  String get chronologicalPrice => 'Prezo cronolóxico';

  @override
  String get history => 'Historial';

  @override
  String get historySubtitle =>
      'Consulta días pasados. Toca un para ver o detalle completo.';

  @override
  String get monthAverage => 'Media do mes';

  @override
  String get cheapestDay => 'Día máis barato';

  @override
  String get dearestDay => 'Día máis caro';

  @override
  String get noHistoryForMonth => 'Non hai prezos publicados para este mes.';

  @override
  String get previousMonth => 'Mes anterior';

  @override
  String get nextMonth => 'Mes seguinte';

  @override
  String get todayBadge => 'Hoxe';

  @override
  String get cheaperLegend => 'Máis barato';

  @override
  String get dearerLegend => 'Máis caro';

  @override
  String get bestHours => 'Mellores horas';

  @override
  String get bestHoursSubtitle => 'O momento máis barato para poñelo';

  @override
  String get compareSources => 'Comparar';

  @override
  String get compareSourcesSubtitle =>
      'Tarifa regulada fronte a mercado maiorista';

  @override
  String get washingMachine => 'Lavadora';

  @override
  String get dishwasher => 'Lavalouza';

  @override
  String get tumbleDryer => 'Secadora';

  @override
  String get waterHeater => 'Quentador';

  @override
  String get electricCar => 'Coche eléctrico';

  @override
  String recommendedSlot(String start) {
    return 'Comeza ás $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start a $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Arredor de $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimación, supoñendo uns $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Aforra arredor de $amount € fronte á franxa máis cara';
  }

  @override
  String get otherGoodSlots => 'Outros bos momentos';

  @override
  String get tomorrowBadge => 'Mañá';

  @override
  String get paidToUse => 'O prezo é negativo nesta franxa';

  @override
  String get noWindowAvailable =>
      'Non quedan horas publicadas abondo hoxe para isto. Proba cunha carga máis curta ou volve cando cheguen os prezos de mañá.';

  @override
  String get noPricesYet =>
      'Aínda non hai prezos gardados. Conéctate de novo e actualiza.';

  @override
  String get averagePriceLabel => 'Media';

  @override
  String get cheapestLabel => 'Máis barato';

  @override
  String get dearestLabel => 'Máis caro';

  @override
  String intervalsPublished(int count) {
    return '$count intervalos';
  }

  @override
  String get regulatedTariff => 'Regulada';

  @override
  String get wholesaleMarket => 'Maiorista';

  @override
  String get defaultSourceBadge => 'Predeterminada';

  @override
  String get noDataPublished => 'Non hai nada publicado para este día';

  @override
  String get compareExplainer =>
      'A tarifa regulada (PVPC) é a que paga a maioría dos fogares. O mercado maiorista é o que se lles paga aos xeradores. Móvese máis e pode baixar de cero cando a produción solar é alta.';

  @override
  String get retry => 'Tentar de novo';

  @override
  String get badRequest => 'Esa solicitude non era válida.';

  @override
  String get somethingWentWrong =>
      'Non se puido contactar co servizo de prezos.';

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
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Esmerila as barras para que se vexa o que hai detrás. Volve ao sólido con Reducir transparencia ou Aumentar contraste.';

  @override
  String get bandCheap => 'Baixo';

  @override
  String get bandAverage => 'Medio';

  @override
  String get bandAbove => 'Alto';

  @override
  String get bandTop => 'Pico';

  @override
  String get widgetNoData => 'Aínda non hai prezos';

  @override
  String get sectionAppearance => 'Aparencia';

  @override
  String get sectionNotifications => 'Notificacións';

  @override
  String get sectionPrivacy => 'Privacidade';

  @override
  String get sectionAbout => 'Acerca de';

  @override
  String get nowLabel => 'Agora';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get privacyPolicyUnavailable =>
      'Non se puido cargar a política de privacidade. Comproba a conexión e téntao de novo.';

  @override
  String get analyticsTitle => 'Axudas a mellorar PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill non ten contas. Nunca recollemos o teu nome, o teu correo nin a túa localización.';

  @override
  String get analyticsWhat =>
      'Se o permites, contamos que pantallas se abren e con que frecuencia, vinculado a un identificador aleatorio desta instalación, nunca a ti.';

  @override
  String get analyticsCrashes =>
      'Se o permites, un peche inesperado tamén envía un informe coa versión da app, o idioma e a serie de prezos, para podelo arranxar.';

  @override
  String get analyticsWhy =>
      'Indícanos que partes da app paga a pena mellorar. Nada do que fas aquí se comparte nin se vende, e podes cambiar de opinión en Axustes cando queiras.';

  @override
  String get analyticsAllow => 'Permitir';

  @override
  String get analyticsDecline => 'Non, grazas';

  @override
  String get termsOfService => 'Condicións do servizo';

  @override
  String get addWidget => 'Widget da pantalla de inicio';

  @override
  String get addWidgetAction => 'Engadir';

  @override
  String get addWidgetIosSteps =>
      'iOS non permite que unha app engada o seu propio widget. Mantén premida a pantalla de inicio, toca Editar, despois Engadir widget, e escolle PowerBill.';

  @override
  String get gotIt => 'Entendido';

  @override
  String get sectionSupport => 'Asistencia';

  @override
  String get rateApp => 'Valora PowerBill';

  @override
  String get reportProblem => 'Informar dun problema';

  @override
  String get reportEmailSubject => 'PowerBill: informe dun problema';

  @override
  String get reportEmailBody =>
      'Describe o que pasou e o que esperabas que pasase.\n\n---\nAs liñas de abaixo axudan a identificar a versión. Consérvaas, por favor.\n';

  @override
  String get reportEmailUnavailable =>
      'Non hai ningunha app de correo configurada neste dispositivo.';

  @override
  String get discoverTitle => 'Que fai PowerBill';

  @override
  String get discoverSubtitle => 'Todo o que pode facer a app, nun só lugar.';

  @override
  String get discoverEntry => 'Funcións';

  @override
  String get discoverNowDetail =>
      'O prezo agora mesmo, e se é barato, medio ou caro para hoxe.';

  @override
  String get discoverForecastDetail =>
      'Cada hora do día nun gráfico, coa lista completa debaixo.';

  @override
  String get discoverBestHoursDetail =>
      'A franxa máis barata para poñer a lavadora, o lavalouza ou a secadora, e canto aforras.';

  @override
  String get discoverCompareDetail =>
      'A tarifa regulada fronte ao mercado maiorista, lado a lado.';

  @override
  String get discoverHistoryDetail =>
      'Días e meses pasados, para ver como se compara hoxe.';

  @override
  String get discoverNotificationsDetail =>
      'Recibe un aviso cando empeza a hora máis barata, cando comeza o mellor bloque para unha carga longa ou antes de que o prezo suba moito.';

  @override
  String get discoverWidgetDetail =>
      'O prezo de hoxe na pantalla de inicio, sen abrir a app.';

  @override
  String get discoverColorVisionDetail =>
      'Recolorea as franxas de prezo para oito tipos de visión da cor, e nunca deixa que a cor soa leve o significado.';

  @override
  String get discoverGlassDetail =>
      'Barras esmeriladas que deixan ver os prezos a través, en iOS.';

  @override
  String get discoverHapticsDetail =>
      'Mantén premido o prezo para sentir a franxa de hoxe en Morse.';

  @override
  String get bandHapticHint => 'Mantén premido para sentir a franxa';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band é $morse en Morse';
  }

  @override
  String get bandCheapLetter => 'B';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'A';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Prezo actual $price, $band para hoxe';
  }

  @override
  String get a11yBandCheap => 'barato';

  @override
  String get a11yBandAverage => 'medio';

  @override
  String get a11yBandAbove => 'por riba da media';

  @override
  String get a11yChart =>
      'Gráfico dos prezos de hoxe por hora. Percorre a lista de abaixo para ver cada hora.';

  @override
  String get a11yRefresh => 'Recargar os prezos de hoxe';

  @override
  String get bandHapticTitle => 'Sente o prezo';

  @override
  String get bandTopLetter => 'P';

  @override
  String get a11yBandTop => 'o máis caro do día';

  @override
  String get romania => 'Romanía';

  @override
  String get saudiArabia => 'Arabia Saudí';

  @override
  String costRenderedWithTax(String price) {
    return '$price (IVE incl.)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (sen IVE)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (IVE incl.)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (sen IVE)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Hoxe vai de $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Agora, $period';
  }

  @override
  String get pricesExcludeTax => 'Os prezos mostrados non inclúen impostos.';

  @override
  String get hapticTitle => 'Queres sentir o prezo?';

  @override
  String get hapticWhat =>
      'Mantén premido o prezo no panel e PowerBill marca o nivel de hoxe en Morse: unha soa letra curta, en menos dun segundo.';

  @override
  String get hapticWhy =>
      'Doutro xeito o nivel vai nunha cor, unha palabra e unha barra, e todo iso pide mirar. Isto é o mesmo dato a través do tacto, para comprobalo ao saír pola porta.';

  @override
  String get hapticEnable => 'Activalo';

  @override
  String get hapticSkip => 'Agora non';

  @override
  String get hapticSetting => 'Aviso háptico do prezo';

  @override
  String get alertCheapestHourTitle => 'Hora máis barata';

  @override
  String get alertCheapestHourBody => 'A hora máis barata do día comeza agora.';

  @override
  String get alertCheapestWindowTitle => 'Tramo máis barato';

  @override
  String get alertCheapestWindowBody =>
      'O mellor bloque para unha lavadora ou secadora comeza agora.';

  @override
  String get alertPriceSpikeTitle => 'O prezo vai subir';

  @override
  String get alertPriceSpikeBody => 'O prezo sobe moito na próxima hora.';

  @override
  String get alertBelowThresholdTitle => 'Por debaixo do teu prezo';

  @override
  String get alertBelowThresholdBody =>
      'O prezo baixou ata a cifra que fixaches.';

  @override
  String get alertThresholdDecrease => 'Baixar o prezo';

  @override
  String get alertThresholdIncrease => 'Subir o prezo';

  @override
  String get applianceAdd => 'Engadir';

  @override
  String get applianceNewTitle => 'Engadir un electrodoméstico';

  @override
  String get applianceNameLabel => 'Nome';

  @override
  String get applianceWattsLabel => 'Vatios';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min a $max W';
  }

  @override
  String get applianceRunLabel => 'Canto tempo funciona';

  @override
  String get applianceSave => 'Gardar';

  @override
  String get widgetCheapestToday => 'O máis barato hoxe';

  @override
  String get countdownStart => 'Seguir na pantalla de bloqueo';

  @override
  String get countdownStop => 'Deixar de seguir';

  @override
  String get countdownWaiting => 'Chegan horas baratas';

  @override
  String get countdownRunning => 'Horas baratas agora';

  @override
  String get ranIt => 'Púxeno';

  @override
  String get ranItDone => 'Rexistrado';

  @override
  String get thisMonthTitle => 'Este mes';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos rexistrados',
      one: '$count uso rexistrado',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Custaron $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € menos que nas peores horas';
  }

  @override
  String get thisMonthBasis =>
      'Fronte á franxa máis cara da mesma duración, cada día';

  @override
  String get yourTariffTitle => 'A túa tarifa';

  @override
  String get yourTariffInvite =>
      'Dille á app canto pagas e compararao co PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Aínda non hai días gardados abondo para comparar.';

  @override
  String get yourTariffAdd => 'Engadir a miña tarifa';

  @override
  String get yourTariffEdit => 'Editar';

  @override
  String yourTariffDearer(String gap) {
    return 'A túa custa $gap €/kWh máis';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'A túa custa $gap €/kWh menos';
  }

  @override
  String get yourTariffLevel => 'As dúas están igualadas';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'A túa $mine, PVPC $market, por kWh sen impostos';
  }

  @override
  String yourTariffBasis(String days) {
    return 'En $days días, supoñendo o mesmo consumo cada hora';
  }

  @override
  String get yourTariffSheetTitle => 'O que pagas';

  @override
  String get yourTariffBanded => 'Tres prezos por tramo';

  @override
  String get yourTariffBandedHint => 'Para un contrato 2.0TD';

  @override
  String get yourTariffFlat => 'Prezo por kWh';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Chan (llano)';

  @override
  String get yourTariffValle => 'Val (valle)';

  @override
  String get yourTariffBeforeTax => 'Sen impostos';

  @override
  String get yourTariffForget => 'Esquecer a miña tarifa';

  @override
  String get chargeTitle => 'Cargar o coche';

  @override
  String get chargeOpen => 'Planificar unha carga';

  @override
  String get chargeSubtitle =>
      'As horas máis baratas antes do teu límite, aínda que non sexan seguidas.';

  @override
  String get chargeTarget => 'Enerxía necesaria (kWh)';

  @override
  String get chargePower => 'Potencia do cargador (kW)';

  @override
  String get chargeReadyBy => 'Listo para';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Entrega $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit de media';
  }

  @override
  String chargeShort(String energy) {
    return 'Faltarán $energy kWh para entón';
  }

  @override
  String get sectionPrices => 'Prezos';

  @override
  String get seriesLabel => 'Serie do PVPC';

  @override
  String get seriesMainland => 'Península, Canarias e Baleares';

  @override
  String get seriesMainlandHint => 'Un só prezo publicado para as tres';

  @override
  String get seriesCeutaHint => 'Ten o seu propio prezo publicado';

  @override
  String get generationTitle => 'A rede hoxe';

  @override
  String generationRenewable(String share) {
    return '$share renovable';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams por kWh';
  }

  @override
  String get generationDaily =>
      'Para todo o día. Non se publican cifras por hora.';

  @override
  String get sharePlan => 'Compartir o plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: das $from ás $to, arredor de $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'A hora máis barata de mañá';

  @override
  String get alertTomorrowHint =>
      'Avísase pola tarde, cando se publica o día seguinte';

  @override
  String get digestTitle => 'A túa semana';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos, $cost €.',
      one: '$count uso, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days días seguidos.';
  }

  @override
  String get digestSwitch => 'Resumo semanal';

  @override
  String get digestHint => 'Unha ollada o domingo pola tarde ao que puxeches';

  @override
  String get updateTitle => 'Hai unha versión nova';

  @override
  String get updateBody =>
      'Esta versión xa non é a máis recente. Actualizar trae as últimas correccións.';

  @override
  String updateVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get updateNow => 'Actualizar';

  @override
  String get updateLater => 'Máis tarde';

  @override
  String get tomorrowAverageLabel => 'Mañá, de media';

  @override
  String tomorrowPendingValue(String time) {
    return 'Despois das $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Cando se publiquen os prezos do día seguinte';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% menos ca hoxe';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% máis ca hoxe';
  }

  @override
  String get tomorrowLevel => 'Máis ou menos como hoxe';

  @override
  String tomorrowCheapestAt(String period) {
    return 'O máis barato ás $period';
  }

  @override
  String get windowCostLabel => 'Custa arredor de';

  @override
  String get windowSavingLabel => 'Aforra arredor de';

  @override
  String get windowSavingDetail => 'fronte á franxa máis cara';

  @override
  String get quietHoursTitle => 'Horas de silencio';

  @override
  String get quietHoursHint => 'Os avisos chegan igual, sen son nin vibración';

  @override
  String get quietHoursFrom => 'Desde';

  @override
  String get quietHoursUntil => 'Ata';

  @override
  String get notificationShow => 'Ver';

  @override
  String startNowUntil(String end) {
    return 'Comeza agora, barato ata as $end';
  }

  @override
  String get cheapestStillToCome => 'Máis barato do que queda';

  @override
  String get pricesIncludeTax => 'Os prezos mostrados inclúen impostos.';

  @override
  String get compareTaxNote =>
      'As tarifas inclúen impostos. O mercado maiorista móstrase sen impostos.';

  @override
  String sameAsSourceToday(String source) {
    return 'Hoxe, os mesmos prezos que $source';
  }
}

/// The translations for Galician, as used in Spain (`gl_ES`).
class AppLocalizationsGlEs extends AppLocalizationsGl {
  AppLocalizationsGlEs() : super('gl_ES');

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
    return '$cost $currency (IVE incl.)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (sen IVE)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'das $fromString ás $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Axustes';

  @override
  String get openSourceLicenses => 'Licenzas de código aberto';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Todos os dereitos reservados.';

  @override
  String get detailBrief =>
      'PowerBill é unha ferramenta potente para xestionar e analizar o teu consumo de enerxía. Ofrece información detallada sobre os teus hábitos de consumo e axúdache a tomar decisións informadas.';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraína';

  @override
  String get polish => 'Polonia';

  @override
  String get unitedKingdom => 'Reino Unido';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalán';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Éuscaro';

  @override
  String get galician => 'Galego';

  @override
  String get usa => 'EUA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'España';

  @override
  String get germany => 'Alemaña';

  @override
  String get france => 'Francia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rusia';

  @override
  String get japan => 'Xapón';

  @override
  String get china => 'China';

  @override
  String get korea => 'Corea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'México';

  @override
  String get argentina => 'Arxentina';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Colombia';

  @override
  String get peru => 'Perú';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Ecuador';

  @override
  String get bolivia => 'Bolivia';

  @override
  String get paraguay => 'Paraguai';

  @override
  String get uruguay => 'Uruguai';

  @override
  String get costaRica => 'Costa Rica';

  @override
  String get panama => 'Panamá';

  @override
  String get nicaragua => 'Nicaragua';

  @override
  String get honduras => 'Honduras';

  @override
  String get elSalvador => 'O Salvador';

  @override
  String get guatemala => 'Guatemala';

  @override
  String get belize => 'Belice';

  @override
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Rep. Dom.';

  @override
  String get puertoRico => 'P. Rico';

  @override
  String get haiti => 'Haití';

  @override
  String get jamaica => 'Xamaica';

  @override
  String get bahamas => 'Bahamas';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. e Tob.';

  @override
  String get guyana => 'Güiana';

  @override
  String get suriname => 'Surinam';

  @override
  String get sweden => 'Suecia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islandia';

  @override
  String get turkey => 'Turquía';

  @override
  String get belgium => 'Bélxica';

  @override
  String get switzerland => 'Suíza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canadá';

  @override
  String get thailand => 'Tailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea do Sur';

  @override
  String get taiwan => 'Taiwán';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Países Baixos';

  @override
  String get changeLanguage => 'Cambiar idioma';

  @override
  String get selectLanguage => 'Escolle o idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Cambiar tema';

  @override
  String get selectTheme => 'Escolle o tema';

  @override
  String get font => 'Tipo de letra';

  @override
  String get changeFont => 'Cambiar tipo de letra';

  @override
  String get selectFont => 'Escolle o tipo de letra';

  @override
  String get colorBlindness => 'Visión da cor';

  @override
  String get selectColorBlindness => 'Escolle o modo de visión da cor';

  @override
  String get changeColorBlindness => 'Cambiar o modo de visión da cor';

  @override
  String get color => 'Cor';

  @override
  String get changeColor => 'Cambiar cor';

  @override
  String get selectColor => 'Escolle a cor';

  @override
  String get none => 'Ningún';

  @override
  String get protanopia => 'Protanopía';

  @override
  String get deuteranopia => 'Deuteranopía';

  @override
  String get tritanopia => 'Tritanopía';

  @override
  String get achromatopsia => 'Acromatopsía';

  @override
  String get achromatomaly => 'Acromatomalía';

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
      'Non se puido acceder aos axustes de notificacións. Volverase tentar a próxima vez que abras esta pantalla.';

  @override
  String get peakTime => 'Hora punta';

  @override
  String get detailPeakTime => 'O custo é superior ao custo medio.';

  @override
  String get gdpr => 'RXPD';

  @override
  String get dataCollection => 'Recollida e uso de datos';

  @override
  String get accept => 'Aceptar';

  @override
  String get decline => 'Rexeitar';

  @override
  String get update => 'Actualizar';

  @override
  String get dayPrices => 'Os prezos do día';

  @override
  String get chronologicalPrice => 'Prezo cronolóxico';

  @override
  String get history => 'Historial';

  @override
  String get historySubtitle =>
      'Consulta días pasados. Toca un para ver o detalle completo.';

  @override
  String get monthAverage => 'Media do mes';

  @override
  String get cheapestDay => 'Día máis barato';

  @override
  String get dearestDay => 'Día máis caro';

  @override
  String get noHistoryForMonth => 'Non hai prezos publicados para este mes.';

  @override
  String get previousMonth => 'Mes anterior';

  @override
  String get nextMonth => 'Mes seguinte';

  @override
  String get todayBadge => 'Hoxe';

  @override
  String get cheaperLegend => 'Máis barato';

  @override
  String get dearerLegend => 'Máis caro';

  @override
  String get bestHours => 'Mellores horas';

  @override
  String get bestHoursSubtitle => 'O momento máis barato para poñelo';

  @override
  String get compareSources => 'Comparar';

  @override
  String get compareSourcesSubtitle =>
      'Tarifa regulada fronte a mercado maiorista';

  @override
  String get washingMachine => 'Lavadora';

  @override
  String get dishwasher => 'Lavalouza';

  @override
  String get tumbleDryer => 'Secadora';

  @override
  String get waterHeater => 'Quentador';

  @override
  String get electricCar => 'Coche eléctrico';

  @override
  String recommendedSlot(String start) {
    return 'Comeza ás $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start a $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Arredor de $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimación, supoñendo uns $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Aforra arredor de $amount € fronte á franxa máis cara';
  }

  @override
  String get otherGoodSlots => 'Outros bos momentos';

  @override
  String get tomorrowBadge => 'Mañá';

  @override
  String get paidToUse => 'O prezo é negativo nesta franxa';

  @override
  String get noWindowAvailable =>
      'Non quedan horas publicadas abondo hoxe para isto. Proba cunha carga máis curta ou volve cando cheguen os prezos de mañá.';

  @override
  String get noPricesYet =>
      'Aínda non hai prezos gardados. Conéctate de novo e actualiza.';

  @override
  String get averagePriceLabel => 'Media';

  @override
  String get cheapestLabel => 'Máis barato';

  @override
  String get dearestLabel => 'Máis caro';

  @override
  String intervalsPublished(int count) {
    return '$count intervalos';
  }

  @override
  String get regulatedTariff => 'Regulada';

  @override
  String get wholesaleMarket => 'Maiorista';

  @override
  String get defaultSourceBadge => 'Predeterminada';

  @override
  String get noDataPublished => 'Non hai nada publicado para este día';

  @override
  String get compareExplainer =>
      'A tarifa regulada (PVPC) é a que paga a maioría dos fogares. O mercado maiorista é o que se lles paga aos xeradores. Móvese máis e pode baixar de cero cando a produción solar é alta.';

  @override
  String get retry => 'Tentar de novo';

  @override
  String get badRequest => 'Esa solicitude non era válida.';

  @override
  String get somethingWentWrong =>
      'Non se puido contactar co servizo de prezos.';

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
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Esmerila as barras para que se vexa o que hai detrás. Volve ao sólido con Reducir transparencia ou Aumentar contraste.';

  @override
  String get bandCheap => 'Baixo';

  @override
  String get bandAverage => 'Medio';

  @override
  String get bandAbove => 'Alto';

  @override
  String get bandTop => 'Pico';

  @override
  String get widgetNoData => 'Aínda non hai prezos';

  @override
  String get sectionAppearance => 'Aparencia';

  @override
  String get sectionNotifications => 'Notificacións';

  @override
  String get sectionPrivacy => 'Privacidade';

  @override
  String get sectionAbout => 'Acerca de';

  @override
  String get nowLabel => 'Agora';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get privacyPolicyUnavailable =>
      'Non se puido cargar a política de privacidade. Comproba a conexión e téntao de novo.';

  @override
  String get analyticsTitle => 'Axudas a mellorar PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill non ten contas. Nunca recollemos o teu nome, o teu correo nin a túa localización.';

  @override
  String get analyticsWhat =>
      'Se o permites, contamos que pantallas se abren e con que frecuencia, vinculado a un identificador aleatorio desta instalación, nunca a ti.';

  @override
  String get analyticsCrashes =>
      'Se o permites, un peche inesperado tamén envía un informe coa versión da app, o idioma e a serie de prezos, para podelo arranxar.';

  @override
  String get analyticsWhy =>
      'Indícanos que partes da app paga a pena mellorar. Nada do que fas aquí se comparte nin se vende, e podes cambiar de opinión en Axustes cando queiras.';

  @override
  String get analyticsAllow => 'Permitir';

  @override
  String get analyticsDecline => 'Non, grazas';

  @override
  String get termsOfService => 'Condicións do servizo';

  @override
  String get addWidget => 'Widget da pantalla de inicio';

  @override
  String get addWidgetAction => 'Engadir';

  @override
  String get addWidgetIosSteps =>
      'iOS non permite que unha app engada o seu propio widget. Mantén premida a pantalla de inicio, toca Editar, despois Engadir widget, e escolle PowerBill.';

  @override
  String get gotIt => 'Entendido';

  @override
  String get sectionSupport => 'Asistencia';

  @override
  String get rateApp => 'Valora PowerBill';

  @override
  String get reportProblem => 'Informar dun problema';

  @override
  String get reportEmailSubject => 'PowerBill: informe dun problema';

  @override
  String get reportEmailBody =>
      'Describe o que pasou e o que esperabas que pasase.\n\n---\nAs liñas de abaixo axudan a identificar a versión. Consérvaas, por favor.\n';

  @override
  String get reportEmailUnavailable =>
      'Non hai ningunha app de correo configurada neste dispositivo.';

  @override
  String get discoverTitle => 'Que fai PowerBill';

  @override
  String get discoverSubtitle => 'Todo o que pode facer a app, nun só lugar.';

  @override
  String get discoverEntry => 'Funcións';

  @override
  String get discoverNowDetail =>
      'O prezo agora mesmo, e se é barato, medio ou caro para hoxe.';

  @override
  String get discoverForecastDetail =>
      'Cada hora do día nun gráfico, coa lista completa debaixo.';

  @override
  String get discoverBestHoursDetail =>
      'A franxa máis barata para poñer a lavadora, o lavalouza ou a secadora, e canto aforras.';

  @override
  String get discoverCompareDetail =>
      'A tarifa regulada fronte ao mercado maiorista, lado a lado.';

  @override
  String get discoverHistoryDetail =>
      'Días e meses pasados, para ver como se compara hoxe.';

  @override
  String get discoverNotificationsDetail =>
      'Recibe un aviso cando empeza a hora máis barata, cando comeza o mellor bloque para unha carga longa ou antes de que o prezo suba moito.';

  @override
  String get discoverWidgetDetail =>
      'O prezo de hoxe na pantalla de inicio, sen abrir a app.';

  @override
  String get discoverColorVisionDetail =>
      'Recolorea as franxas de prezo para oito tipos de visión da cor, e nunca deixa que a cor soa leve o significado.';

  @override
  String get discoverGlassDetail =>
      'Barras esmeriladas que deixan ver os prezos a través, en iOS.';

  @override
  String get discoverHapticsDetail =>
      'Mantén premido o prezo para sentir a franxa de hoxe en Morse.';

  @override
  String get bandHapticHint => 'Mantén premido para sentir a franxa';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band é $morse en Morse';
  }

  @override
  String get bandCheapLetter => 'B';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'A';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Prezo actual $price, $band para hoxe';
  }

  @override
  String get a11yBandCheap => 'barato';

  @override
  String get a11yBandAverage => 'medio';

  @override
  String get a11yBandAbove => 'por riba da media';

  @override
  String get a11yChart =>
      'Gráfico dos prezos de hoxe por hora. Percorre a lista de abaixo para ver cada hora.';

  @override
  String get a11yRefresh => 'Recargar os prezos de hoxe';

  @override
  String get bandHapticTitle => 'Sente o prezo';

  @override
  String get bandTopLetter => 'P';

  @override
  String get a11yBandTop => 'o máis caro do día';

  @override
  String get romania => 'Romanía';

  @override
  String get saudiArabia => 'Arabia Saudí';

  @override
  String costRenderedWithTax(String price) {
    return '$price (IVE incl.)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (sen IVE)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (IVE incl.)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (sen IVE)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Hoxe vai de $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Agora, $period';
  }

  @override
  String get pricesExcludeTax => 'Os prezos mostrados non inclúen impostos.';

  @override
  String get hapticTitle => 'Queres sentir o prezo?';

  @override
  String get hapticWhat =>
      'Mantén premido o prezo no panel e PowerBill marca o nivel de hoxe en Morse: unha soa letra curta, en menos dun segundo.';

  @override
  String get hapticWhy =>
      'Doutro xeito o nivel vai nunha cor, unha palabra e unha barra, e todo iso pide mirar. Isto é o mesmo dato a través do tacto, para comprobalo ao saír pola porta.';

  @override
  String get hapticEnable => 'Activalo';

  @override
  String get hapticSkip => 'Agora non';

  @override
  String get hapticSetting => 'Aviso háptico do prezo';

  @override
  String get alertCheapestHourTitle => 'Hora máis barata';

  @override
  String get alertCheapestHourBody => 'A hora máis barata do día comeza agora.';

  @override
  String get alertCheapestWindowTitle => 'Tramo máis barato';

  @override
  String get alertCheapestWindowBody =>
      'O mellor bloque para unha lavadora ou secadora comeza agora.';

  @override
  String get alertPriceSpikeTitle => 'O prezo vai subir';

  @override
  String get alertPriceSpikeBody => 'O prezo sobe moito na próxima hora.';

  @override
  String get alertBelowThresholdTitle => 'Por debaixo do teu prezo';

  @override
  String get alertBelowThresholdBody =>
      'O prezo baixou ata a cifra que fixaches.';

  @override
  String get alertThresholdDecrease => 'Baixar o prezo';

  @override
  String get alertThresholdIncrease => 'Subir o prezo';

  @override
  String get applianceAdd => 'Engadir';

  @override
  String get applianceNewTitle => 'Engadir un electrodoméstico';

  @override
  String get applianceNameLabel => 'Nome';

  @override
  String get applianceWattsLabel => 'Vatios';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min a $max W';
  }

  @override
  String get applianceRunLabel => 'Canto tempo funciona';

  @override
  String get applianceSave => 'Gardar';

  @override
  String get widgetCheapestToday => 'O máis barato hoxe';

  @override
  String get countdownStart => 'Seguir na pantalla de bloqueo';

  @override
  String get countdownStop => 'Deixar de seguir';

  @override
  String get countdownWaiting => 'Chegan horas baratas';

  @override
  String get countdownRunning => 'Horas baratas agora';

  @override
  String get ranIt => 'Púxeno';

  @override
  String get ranItDone => 'Rexistrado';

  @override
  String get thisMonthTitle => 'Este mes';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos rexistrados',
      one: '$count uso rexistrado',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Custaron $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € menos que nas peores horas';
  }

  @override
  String get thisMonthBasis =>
      'Fronte á franxa máis cara da mesma duración, cada día';

  @override
  String get yourTariffTitle => 'A túa tarifa';

  @override
  String get yourTariffInvite =>
      'Dille á app canto pagas e compararao co PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Aínda non hai días gardados abondo para comparar.';

  @override
  String get yourTariffAdd => 'Engadir a miña tarifa';

  @override
  String get yourTariffEdit => 'Editar';

  @override
  String yourTariffDearer(String gap) {
    return 'A túa custa $gap €/kWh máis';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'A túa custa $gap €/kWh menos';
  }

  @override
  String get yourTariffLevel => 'As dúas están igualadas';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'A túa $mine, PVPC $market, por kWh sen impostos';
  }

  @override
  String yourTariffBasis(String days) {
    return 'En $days días, supoñendo o mesmo consumo cada hora';
  }

  @override
  String get yourTariffSheetTitle => 'O que pagas';

  @override
  String get yourTariffBanded => 'Tres prezos por tramo';

  @override
  String get yourTariffBandedHint => 'Para un contrato 2.0TD';

  @override
  String get yourTariffFlat => 'Prezo por kWh';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Chan (llano)';

  @override
  String get yourTariffValle => 'Val (valle)';

  @override
  String get yourTariffBeforeTax => 'Sen impostos';

  @override
  String get yourTariffForget => 'Esquecer a miña tarifa';

  @override
  String get chargeTitle => 'Cargar o coche';

  @override
  String get chargeOpen => 'Planificar unha carga';

  @override
  String get chargeSubtitle =>
      'As horas máis baratas antes do teu límite, aínda que non sexan seguidas.';

  @override
  String get chargeTarget => 'Enerxía necesaria (kWh)';

  @override
  String get chargePower => 'Potencia do cargador (kW)';

  @override
  String get chargeReadyBy => 'Listo para';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Entrega $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit de media';
  }

  @override
  String chargeShort(String energy) {
    return 'Faltarán $energy kWh para entón';
  }

  @override
  String get sectionPrices => 'Prezos';

  @override
  String get seriesLabel => 'Serie do PVPC';

  @override
  String get seriesMainland => 'Península, Canarias e Baleares';

  @override
  String get seriesMainlandHint => 'Un só prezo publicado para as tres';

  @override
  String get seriesCeutaHint => 'Ten o seu propio prezo publicado';

  @override
  String get generationTitle => 'A rede hoxe';

  @override
  String generationRenewable(String share) {
    return '$share renovable';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams por kWh';
  }

  @override
  String get generationDaily =>
      'Para todo o día. Non se publican cifras por hora.';

  @override
  String get sharePlan => 'Compartir o plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: das $from ás $to, arredor de $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'A hora máis barata de mañá';

  @override
  String get alertTomorrowHint =>
      'Avísase pola tarde, cando se publica o día seguinte';

  @override
  String get digestTitle => 'A túa semana';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos, $cost €.',
      one: '$count uso, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days días seguidos.';
  }

  @override
  String get digestSwitch => 'Resumo semanal';

  @override
  String get digestHint => 'Unha ollada o domingo pola tarde ao que puxeches';

  @override
  String get updateTitle => 'Hai unha versión nova';

  @override
  String get updateBody =>
      'Esta versión xa non é a máis recente. Actualizar trae as últimas correccións.';

  @override
  String updateVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get updateNow => 'Actualizar';

  @override
  String get updateLater => 'Máis tarde';

  @override
  String get tomorrowAverageLabel => 'Mañá, de media';

  @override
  String tomorrowPendingValue(String time) {
    return 'Despois das $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Cando se publiquen os prezos do día seguinte';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% menos ca hoxe';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% máis ca hoxe';
  }

  @override
  String get tomorrowLevel => 'Máis ou menos como hoxe';

  @override
  String tomorrowCheapestAt(String period) {
    return 'O máis barato ás $period';
  }

  @override
  String get windowCostLabel => 'Custa arredor de';

  @override
  String get windowSavingLabel => 'Aforra arredor de';

  @override
  String get windowSavingDetail => 'fronte á franxa máis cara';

  @override
  String get quietHoursTitle => 'Horas de silencio';

  @override
  String get quietHoursHint => 'Os avisos chegan igual, sen son nin vibración';

  @override
  String get quietHoursFrom => 'Desde';

  @override
  String get quietHoursUntil => 'Ata';

  @override
  String get notificationShow => 'Ver';

  @override
  String startNowUntil(String end) {
    return 'Comeza agora, barato ata as $end';
  }

  @override
  String get cheapestStillToCome => 'Máis barato do que queda';

  @override
  String get pricesIncludeTax => 'Os prezos mostrados inclúen impostos.';

  @override
  String get compareTaxNote =>
      'As tarifas inclúen impostos. O mercado maiorista móstrase sen impostos.';

  @override
  String sameAsSourceToday(String source) {
    return 'Hoxe, os mesmos prezos que $source';
  }
}
