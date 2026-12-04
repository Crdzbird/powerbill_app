// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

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
    return '$cost $currency (incl. impuesto)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. impuesto)';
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
  String get settings => 'Configuración';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Todos los derechos reservados.';

  @override
  String get detailBrief =>
      'PowerBill es una aplicación de gestión de facturas de energía que permite a los usuarios rastrear y administrar sus facturas de energía de manera eficiente.\nCon una interfaz fácil de usar';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraniano';

  @override
  String get polish => 'Polaco';

  @override
  String get unitedKingdom => 'Reino Unido';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalán';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Vasco';

  @override
  String get galician => 'Gallego';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'España';

  @override
  String get germany => 'Alemania';

  @override
  String get france => 'Francia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rusia';

  @override
  String get japan => 'Japón';

  @override
  String get china => 'China';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brazil';

  @override
  String get mexico => 'Mexico';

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
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Dom. Rep.';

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
  String get trinidadAndTobago => 'Tr & Tob';

  @override
  String get guyana => 'Guyana';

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
  String get belgium => 'Bélgica';

  @override
  String get switzerland => 'Suiza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canadá';

  @override
  String get thailand => 'Tailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sur';

  @override
  String get taiwan => 'Taiwán';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Países Bajos';

  @override
  String get changeLanguage => 'Cambiar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Cambiar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Fuente';

  @override
  String get changeFont => 'Cambiar fuente';

  @override
  String get selectFont => 'Seleccionar fuente';

  @override
  String get colorBlindness => 'Visión del color';

  @override
  String get selectColorBlindness => 'Seleccionar modo de daltonismo';

  @override
  String get changeColorBlindness => 'Cambiar modo de daltonismo';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Cambiar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Ninguno';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Achromatopsia';

  @override
  String get achromatomaly => 'Achromatomaly';

  @override
  String get tritanomaly => 'Tritanomaly';

  @override
  String get deuteranomaly => 'Deuteranomaly';

  @override
  String get protanomaly => 'Protanomaly';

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
      'No se ha podido acceder a los ajustes de notificaciones. Se reintentará la próxima vez que abra esta pantalla.';

  @override
  String get peakTime => 'Hora pico';

  @override
  String get detailPeakTime => 'Costo es mayor que el promedio';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recogida de datos';

  @override
  String get accept => 'Aceptar';

  @override
  String get decline => 'Rechazar';

  @override
  String get update => 'Actualizar';

  @override
  String get dayPrices => 'Los precios del día';

  @override
  String get chronologicalPrice => 'Precio cronológico';

  @override
  String get history => 'Historial';

  @override
  String get historySubtitle =>
      'Consulte días anteriores. Toque uno para ver el desglose completo.';

  @override
  String get monthAverage => 'Media del mes';

  @override
  String get cheapestDay => 'Día más barato';

  @override
  String get dearestDay => 'Día más caro';

  @override
  String get noHistoryForMonth => 'No hay precios publicados para este mes.';

  @override
  String get previousMonth => 'Mes anterior';

  @override
  String get nextMonth => 'Mes siguiente';

  @override
  String get todayBadge => 'Hoy';

  @override
  String get cheaperLegend => 'Más barato';

  @override
  String get dearerLegend => 'Más caro';

  @override
  String get bestHours => 'Mejores horas';

  @override
  String get bestHoursSubtitle => 'El momento más barato para ponerlo';

  @override
  String get compareSources => 'Comparar';

  @override
  String get compareSourcesSubtitle =>
      'Tarifa regulada frente a mercado mayorista';

  @override
  String get washingMachine => 'Lavadora';

  @override
  String get dishwasher => 'Lavavajillas';

  @override
  String get tumbleDryer => 'Secadora';

  @override
  String get waterHeater => 'Termo eléctrico';

  @override
  String get electricCar => 'Coche eléctrico';

  @override
  String recommendedSlot(String start) {
    return 'Empiece a las $start';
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
    return 'Unos $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimación, suponiendo unos $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Ahorra unos $amount € frente al tramo más caro';
  }

  @override
  String get otherGoodSlots => 'Otras buenas horas';

  @override
  String get tomorrowBadge => 'Mañana';

  @override
  String get paidToUse => 'El precio baja de cero en este tramo';

  @override
  String get noWindowAvailable =>
      'No quedan horas publicadas suficientes hoy para esto. Pruebe con un programa más corto o vuelva cuando lleguen los precios de mañana.';

  @override
  String get noPricesYet =>
      'Aún no hay precios guardados. Conéctese y actualice.';

  @override
  String get averagePriceLabel => 'Media';

  @override
  String get cheapestLabel => 'Más barato';

  @override
  String get dearestLabel => 'Más caro';

  @override
  String intervalsPublished(int count) {
    return '$count intervalos';
  }

  @override
  String get regulatedTariff => 'Regulada';

  @override
  String get wholesaleMarket => 'Mayorista';

  @override
  String get defaultSourceBadge => 'Predeterminada';

  @override
  String get noDataPublished => 'No hay datos publicados para este día';

  @override
  String get compareExplainer =>
      'La tarifa regulada (PVPC) es la que paga la mayoría de los hogares. El mercado mayorista es lo que se paga a los generadores: se mueve más y puede bajar de cero cuando hay mucha producción solar.';

  @override
  String get retry => 'Reintentar';

  @override
  String get badRequest => 'La solicitud no era válida.';

  @override
  String get somethingWentWrong =>
      'No se ha podido contactar con el servicio de precios.';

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
  String get dark => 'Oscuro';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Vidrio líquido';

  @override
  String get descriptionLiquidGlass =>
      'Esmerila las barras para que se vea lo que hay detrás. Vuelve a sólido con Reducir transparencia o Aumentar contraste.';

  @override
  String get bandCheap => 'Barato';

  @override
  String get bandAverage => 'Medio';

  @override
  String get bandAbove => 'Caro';

  @override
  String get bandTop => 'Punta';

  @override
  String get widgetNoData => 'Aún sin precios';

  @override
  String get sectionAppearance => 'Apariencia';

  @override
  String get sectionNotifications => 'Notificaciones';

  @override
  String get sectionPrivacy => 'Privacidad';

  @override
  String get sectionAbout => 'Acerca de';

  @override
  String get nowLabel => 'Ahora';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get privacyPolicyUnavailable =>
      'No se ha podido cargar la política de privacidad. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get analyticsTitle => '¿Nos ayudas a mejorar PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill no tiene cuentas. Nunca recogemos tu nombre, tu correo ni tu ubicación.';

  @override
  String get analyticsWhat =>
      'Si lo permites, contamos qué pantallas se abren y con qué frecuencia, asociado a un identificador aleatorio de esta instalación, nunca a ti.';

  @override
  String get analyticsCrashes =>
      'Si lo permites, un cierre inesperado también envía un informe con la versión de la app, el idioma y la serie de precios, para poder arreglarlo.';

  @override
  String get analyticsWhy =>
      'Nos dice qué partes de la app merece la pena mejorar. Nada de esto se comparte ni se vende, y puedes cambiar de opinión en Ajustes cuando quieras.';

  @override
  String get analyticsAllow => 'Permitir';

  @override
  String get analyticsDecline => 'No, gracias';

  @override
  String get termsOfService => 'Términos del servicio';

  @override
  String get addWidget => 'Widget en la pantalla de inicio';

  @override
  String get addWidgetAction => 'Añadir';

  @override
  String get addWidgetIosSteps =>
      'iOS no permite que una app añada su propio widget. Mantén pulsada la pantalla de inicio, toca Editar, luego Añadir widget y elige PowerBill.';

  @override
  String get gotIt => 'Entendido';

  @override
  String get sectionSupport => 'Asistencia';

  @override
  String get rateApp => 'Valora PowerBill';

  @override
  String get reportProblem => 'Informar de un problema';

  @override
  String get reportEmailSubject => 'PowerBill: informe de problema';

  @override
  String get reportEmailBody =>
      'Describe qué ha pasado y qué esperabas que pasara.\n\n---\nLas líneas de abajo ayudan a identificar la versión. Por favor, no las borres.\n';

  @override
  String get reportEmailUnavailable =>
      'En este dispositivo no hay ninguna aplicación de correo configurada.';

  @override
  String get discoverTitle => 'Qué hace PowerBill';

  @override
  String get discoverSubtitle =>
      'Todo lo que sabe hacer la aplicación, en un solo sitio.';

  @override
  String get discoverEntry => 'Funciones';

  @override
  String get discoverNowDetail =>
      'El precio ahora mismo, y si para hoy es bajo, medio o alto.';

  @override
  String get discoverForecastDetail =>
      'Cada hora del día en un gráfico, con la lista completa debajo.';

  @override
  String get discoverBestHoursDetail =>
      'La franja más barata para la lavadora, el lavavajillas o la secadora, y cuánto ahorras.';

  @override
  String get discoverCompareDetail =>
      'La tarifa regulada frente al mercado mayorista, una al lado del otro.';

  @override
  String get discoverHistoryDetail =>
      'Días y meses pasados, para ver cómo queda el de hoy.';

  @override
  String get discoverNotificationsDetail =>
      'Avisos cuando empieza la hora más barata, cuando empieza la mejor franja para una carga larga o antes de que el precio suba con fuerza.';

  @override
  String get discoverWidgetDetail =>
      'El precio de hoy en tu pantalla de inicio, sin abrir la aplicación.';

  @override
  String get discoverColorVisionDetail =>
      'Recolorea las franjas de precio para ocho tipos de visión del color, y nunca deja que el color solo lleve el significado.';

  @override
  String get discoverGlassDetail =>
      'Barras translúcidas que dejan ver los precios, en iOS.';

  @override
  String get discoverHapticsDetail =>
      'Mantén pulsado el precio para sentir la franja de hoy marcada en código Morse.';

  @override
  String get bandHapticHint => 'Mantén pulsado para sentir la franja';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band es $morse en Morse';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Precio actual $price, $band para hoy';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'en la media';

  @override
  String get a11yBandAbove => 'por encima de la media';

  @override
  String get a11yChart =>
      'Gráfico de los precios de hoy hora por hora. Recorre la lista de abajo para cada hora.';

  @override
  String get a11yRefresh => 'Recargar los precios de hoy';

  @override
  String get bandHapticTitle => 'Siente el precio';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'el más caro del día';

  @override
  String get romania => 'Rumanía';

  @override
  String get saudiArabia => 'Arabia Saudí';

  @override
  String costRenderedWithTax(String price) {
    return '$price (incl. impuesto)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (excl. impuesto)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (incl. impuesto)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (excl. impuesto)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Hoy va de $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Ahora, $period';
  }

  @override
  String get pricesExcludeTax => 'Los precios mostrados no incluyen impuestos.';

  @override
  String get hapticTitle => '¿Sentir el precio?';

  @override
  String get hapticWhat =>
      'Mantén pulsado el precio en la pantalla principal y PowerBill marca el nivel de hoy en Morse: una sola letra, menos de un segundo.';

  @override
  String get hapticWhy =>
      'El nivel se muestra con un color, una palabra y una barra: todo requiere mirar. Esto es lo mismo a través del tacto, para comprobarlo al salir por la puerta.';

  @override
  String get hapticEnable => 'Activar';

  @override
  String get hapticSkip => 'Ahora no';

  @override
  String get hapticSetting => 'Aviso háptico del precio';

  @override
  String get alertCheapestHourTitle => 'Hora más barata';

  @override
  String get alertCheapestHourBody =>
      'Empieza ahora la hora más barata del día.';

  @override
  String get alertCheapestWindowTitle => 'Mejor franja';

  @override
  String get alertCheapestWindowBody =>
      'Empieza ahora la mejor franja para la lavadora o la secadora.';

  @override
  String get alertPriceSpikeTitle => 'La luz va a subir';

  @override
  String get alertPriceSpikeBody =>
      'El precio sube con fuerza en la próxima hora.';

  @override
  String get alertBelowThresholdTitle => 'Por debajo de tu precio';

  @override
  String get alertBelowThresholdBody =>
      'El precio ha bajado hasta la cifra que fijaste.';

  @override
  String get alertThresholdDecrease => 'Bajar el precio';

  @override
  String get alertThresholdIncrease => 'Subir el precio';

  @override
  String get applianceAdd => 'Añadir';

  @override
  String get applianceNewTitle => 'Añadir un aparato';

  @override
  String get applianceNameLabel => 'Nombre';

  @override
  String get applianceWattsLabel => 'Vatios';

  @override
  String applianceWattsRange(String min, String max) {
    return 'De $min a $max W';
  }

  @override
  String get applianceRunLabel => 'Cuánto tarda';

  @override
  String get applianceSave => 'Guardar';

  @override
  String get widgetCheapestToday => 'Lo más barato hoy';

  @override
  String get countdownStart => 'Seguir en la pantalla de bloqueo';

  @override
  String get countdownStop => 'Dejar de seguir';

  @override
  String get countdownWaiting => 'Llegan las horas baratas';

  @override
  String get countdownRunning => 'Horas baratas ahora';

  @override
  String get ranIt => 'Lo he puesto';

  @override
  String get ranItDone => 'Registrado';

  @override
  String get thisMonthTitle => 'Este mes';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos registrados',
      one: '$count uso registrado',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Han costado $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € menos que en las peores horas';
  }

  @override
  String get thisMonthBasis =>
      'Frente a la franja más cara de la misma duración, cada día';

  @override
  String get yourTariffTitle => 'Tu tarifa';

  @override
  String get yourTariffInvite =>
      'Dinos lo que pagas y lo comparamos con el PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Aún no hay días suficientes para comparar.';

  @override
  String get yourTariffAdd => 'Añadir mi tarifa';

  @override
  String get yourTariffEdit => 'Editar';

  @override
  String yourTariffDearer(String gap) {
    return 'La tuya cuesta $gap €/kWh más';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'La tuya cuesta $gap €/kWh menos';
  }

  @override
  String get yourTariffLevel => 'Están igualadas';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'La tuya $mine, PVPC $market, por kWh sin impuestos';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Sobre $days días, suponiendo el mismo consumo cada hora';
  }

  @override
  String get yourTariffSheetTitle => 'Lo que pagas';

  @override
  String get yourTariffBanded => 'Tres precios por periodo';

  @override
  String get yourTariffBandedHint => 'Para un contrato 2.0TD';

  @override
  String get yourTariffFlat => 'Precio por kWh';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Llano';

  @override
  String get yourTariffValle => 'Valle';

  @override
  String get yourTariffBeforeTax => 'Sin impuestos';

  @override
  String get yourTariffForget => 'Olvidar mi tarifa';

  @override
  String get chargeTitle => 'Cargar el coche';

  @override
  String get chargeOpen => 'Planificar una carga';

  @override
  String get chargeSubtitle =>
      'Las horas más baratas antes de tu hora límite, aunque no sean seguidas.';

  @override
  String get chargeTarget => 'Energía necesaria (kWh)';

  @override
  String get chargePower => 'Potencia del cargador (kW)';

  @override
  String get chargeReadyBy => 'Listo a las';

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
    return '$price $unit de media';
  }

  @override
  String chargeShort(String energy) {
    return 'Faltan $energy kWh para entonces';
  }

  @override
  String get sectionPrices => 'Precios';

  @override
  String get seriesLabel => 'Serie del PVPC';

  @override
  String get seriesMainland => 'Península, Canarias y Baleares';

  @override
  String get seriesMainlandHint => 'Un único precio publicado para las tres';

  @override
  String get seriesCeutaHint => 'Tiene su propio precio publicado';

  @override
  String get generationTitle => 'La red hoy';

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
      'Para todo el día. No se publican datos por hora.';

  @override
  String get sharePlan => 'Compartir el plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: de $from a $to, unos $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'La hora más barata de mañana';

  @override
  String get alertTomorrowHint => 'Te avisamos la tarde en que se publica';

  @override
  String get digestTitle => 'Tu semana';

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
  String get digestSwitch => 'Resumen semanal';

  @override
  String get digestHint =>
      'Un repaso el domingo por la tarde a lo que has puesto';

  @override
  String get updateTitle => 'Hay una versión nueva';

  @override
  String get updateBody =>
      'Esta versión ya no es la más reciente. Al actualizar obtienes las últimas correcciones y mejoras.';

  @override
  String updateVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get updateNow => 'Actualizar';

  @override
  String get updateLater => 'Más tarde';

  @override
  String get tomorrowAverageLabel => 'Mañana, de media';

  @override
  String tomorrowPendingValue(String time) {
    return 'Después de las $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Cuando se publiquen los precios del día siguiente';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % más barato que hoy';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % más caro que hoy';
  }

  @override
  String get tomorrowLevel => 'Más o menos como hoy';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Más barato: $period';
  }

  @override
  String get windowCostLabel => 'Cuesta unos';

  @override
  String get windowSavingLabel => 'Ahorras unos';

  @override
  String get windowSavingDetail => 'frente a la franja más cara';

  @override
  String get quietHoursTitle => 'Horas de silencio';

  @override
  String get quietHoursHint =>
      'Los avisos llegan igual, sin sonido ni vibración';

  @override
  String get quietHoursFrom => 'Desde';

  @override
  String get quietHoursUntil => 'Hasta';

  @override
  String get notificationShow => 'Ver';

  @override
  String startNowUntil(String end) {
    return 'Empiece ya, barato hasta las $end';
  }

  @override
  String get cheapestStillToCome => 'Más barato de lo que queda';

  @override
  String get pricesIncludeTax => 'Los precios mostrados incluyen impuestos.';

  @override
  String get compareTaxNote =>
      'Las tarifas incluyen impuestos. El mercado mayorista se muestra sin impuestos.';

  @override
  String sameAsSourceToday(String source) {
    return 'Hoy, los mismos precios que $source';
  }
}

/// The translations for Spanish Castilian, as used in Spain (`es_ES`).
class AppLocalizationsEsEs extends AppLocalizationsEs {
  AppLocalizationsEsEs() : super('es_ES');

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
    return '$cost $currency (incl. impuesto)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. impuesto)';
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
  String get settings => 'Configuración';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Todos los derechos reservados.';

  @override
  String get detailBrief =>
      'PowerBill es una aplicación de gestión de facturas de energía que permite a los usuarios rastrear y administrar sus facturas de energía de manera eficiente.\nCon una interfaz fácil de usar';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraniano';

  @override
  String get polish => 'Polaco';

  @override
  String get unitedKingdom => 'Reino Unido';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalán';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Vasco';

  @override
  String get galician => 'Gallego';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'España';

  @override
  String get germany => 'Alemania';

  @override
  String get france => 'Francia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rusia';

  @override
  String get japan => 'Japón';

  @override
  String get china => 'China';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brazil';

  @override
  String get mexico => 'Mexico';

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
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Dom. Rep.';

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
  String get trinidadAndTobago => 'Tr & Tob';

  @override
  String get guyana => 'Guyana';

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
  String get belgium => 'Bélgica';

  @override
  String get switzerland => 'Suiza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canadá';

  @override
  String get thailand => 'Tailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sur';

  @override
  String get taiwan => 'Taiwán';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Países Bajos';

  @override
  String get changeLanguage => 'Cambiar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Cambiar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Fuente';

  @override
  String get changeFont => 'Cambiar fuente';

  @override
  String get selectFont => 'Seleccionar fuente';

  @override
  String get colorBlindness => 'Visión del color';

  @override
  String get selectColorBlindness => 'Seleccionar modo de daltonismo';

  @override
  String get changeColorBlindness => 'Cambiar modo de daltonismo';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Cambiar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Ninguno';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Achromatopsia';

  @override
  String get achromatomaly => 'Achromatomaly';

  @override
  String get tritanomaly => 'Tritanomaly';

  @override
  String get deuteranomaly => 'Deuteranomaly';

  @override
  String get protanomaly => 'Protanomaly';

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
      'No se ha podido acceder a los ajustes de notificaciones. Se reintentará la próxima vez que abra esta pantalla.';

  @override
  String get peakTime => 'Hora pico';

  @override
  String get detailPeakTime => 'Costo es mayor que el promedio';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recogida de datos';

  @override
  String get accept => 'Aceptar';

  @override
  String get decline => 'Rechazar';

  @override
  String get update => 'Actualizar';

  @override
  String get dayPrices => 'Los precios del día';

  @override
  String get chronologicalPrice => 'Precio cronológico';

  @override
  String get history => 'Historial';

  @override
  String get historySubtitle =>
      'Consulte días anteriores. Toque uno para ver el desglose completo.';

  @override
  String get monthAverage => 'Media del mes';

  @override
  String get cheapestDay => 'Día más barato';

  @override
  String get dearestDay => 'Día más caro';

  @override
  String get noHistoryForMonth => 'No hay precios publicados para este mes.';

  @override
  String get previousMonth => 'Mes anterior';

  @override
  String get nextMonth => 'Mes siguiente';

  @override
  String get todayBadge => 'Hoy';

  @override
  String get cheaperLegend => 'Más barato';

  @override
  String get dearerLegend => 'Más caro';

  @override
  String get bestHours => 'Mejores horas';

  @override
  String get bestHoursSubtitle => 'El momento más barato para ponerlo';

  @override
  String get compareSources => 'Comparar';

  @override
  String get compareSourcesSubtitle =>
      'Tarifa regulada frente a mercado mayorista';

  @override
  String get washingMachine => 'Lavadora';

  @override
  String get dishwasher => 'Lavavajillas';

  @override
  String get tumbleDryer => 'Secadora';

  @override
  String get waterHeater => 'Termo eléctrico';

  @override
  String get electricCar => 'Coche eléctrico';

  @override
  String recommendedSlot(String start) {
    return 'Empiece a las $start';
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
    return 'Unos $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimación, suponiendo unos $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Ahorra unos $amount € frente al tramo más caro';
  }

  @override
  String get otherGoodSlots => 'Otras buenas horas';

  @override
  String get tomorrowBadge => 'Mañana';

  @override
  String get paidToUse => 'El precio baja de cero en este tramo';

  @override
  String get noWindowAvailable =>
      'No quedan horas publicadas suficientes hoy para esto. Pruebe con un programa más corto o vuelva cuando lleguen los precios de mañana.';

  @override
  String get noPricesYet =>
      'Aún no hay precios guardados. Conéctese y actualice.';

  @override
  String get averagePriceLabel => 'Media';

  @override
  String get cheapestLabel => 'Más barato';

  @override
  String get dearestLabel => 'Más caro';

  @override
  String intervalsPublished(int count) {
    return '$count intervalos';
  }

  @override
  String get regulatedTariff => 'Regulada';

  @override
  String get wholesaleMarket => 'Mayorista';

  @override
  String get defaultSourceBadge => 'Predeterminada';

  @override
  String get noDataPublished => 'No hay datos publicados para este día';

  @override
  String get compareExplainer =>
      'La tarifa regulada (PVPC) es la que paga la mayoría de los hogares. El mercado mayorista es lo que se paga a los generadores: se mueve más y puede bajar de cero cuando hay mucha producción solar.';

  @override
  String get retry => 'Reintentar';

  @override
  String get badRequest => 'La solicitud no era válida.';

  @override
  String get somethingWentWrong =>
      'No se ha podido contactar con el servicio de precios.';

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
  String get dark => 'Oscuro';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Vidrio líquido';

  @override
  String get descriptionLiquidGlass =>
      'Esmerila las barras para que se vea lo que hay detrás. Vuelve a sólido con Reducir transparencia o Aumentar contraste.';

  @override
  String get bandCheap => 'Barato';

  @override
  String get bandAverage => 'Medio';

  @override
  String get bandAbove => 'Caro';

  @override
  String get bandTop => 'Punta';

  @override
  String get widgetNoData => 'Aún sin precios';

  @override
  String get sectionAppearance => 'Apariencia';

  @override
  String get sectionNotifications => 'Notificaciones';

  @override
  String get sectionPrivacy => 'Privacidad';

  @override
  String get sectionAbout => 'Acerca de';

  @override
  String get nowLabel => 'Ahora';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get privacyPolicyUnavailable =>
      'No se ha podido cargar la política de privacidad. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get analyticsTitle => '¿Nos ayudas a mejorar PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill no tiene cuentas. Nunca recogemos tu nombre, tu correo ni tu ubicación.';

  @override
  String get analyticsWhat =>
      'Si lo permites, contamos qué pantallas se abren y con qué frecuencia, asociado a un identificador aleatorio de esta instalación, nunca a ti.';

  @override
  String get analyticsCrashes =>
      'Si lo permites, un cierre inesperado también envía un informe con la versión de la app, el idioma y la serie de precios, para poder arreglarlo.';

  @override
  String get analyticsWhy =>
      'Nos dice qué partes de la app merece la pena mejorar. Nada de esto se comparte ni se vende, y puedes cambiar de opinión en Ajustes cuando quieras.';

  @override
  String get analyticsAllow => 'Permitir';

  @override
  String get analyticsDecline => 'No, gracias';

  @override
  String get termsOfService => 'Términos del servicio';

  @override
  String get addWidget => 'Widget en la pantalla de inicio';

  @override
  String get addWidgetAction => 'Añadir';

  @override
  String get addWidgetIosSteps =>
      'iOS no permite que una app añada su propio widget. Mantén pulsada la pantalla de inicio, toca Editar, luego Añadir widget y elige PowerBill.';

  @override
  String get gotIt => 'Entendido';

  @override
  String get sectionSupport => 'Asistencia';

  @override
  String get rateApp => 'Valora PowerBill';

  @override
  String get reportProblem => 'Informar de un problema';

  @override
  String get reportEmailSubject => 'PowerBill: informe de problema';

  @override
  String get reportEmailBody =>
      'Describe qué ha pasado y qué esperabas que pasara.\n\n---\nLas líneas de abajo ayudan a identificar la versión. Por favor, no las borres.\n';

  @override
  String get reportEmailUnavailable =>
      'En este dispositivo no hay ninguna aplicación de correo configurada.';

  @override
  String get discoverTitle => 'Qué hace PowerBill';

  @override
  String get discoverSubtitle =>
      'Todo lo que sabe hacer la aplicación, en un solo sitio.';

  @override
  String get discoverEntry => 'Funciones';

  @override
  String get discoverNowDetail =>
      'El precio ahora mismo, y si para hoy es bajo, medio o alto.';

  @override
  String get discoverForecastDetail =>
      'Cada hora del día en un gráfico, con la lista completa debajo.';

  @override
  String get discoverBestHoursDetail =>
      'La franja más barata para la lavadora, el lavavajillas o la secadora, y cuánto ahorras.';

  @override
  String get discoverCompareDetail =>
      'La tarifa regulada frente al mercado mayorista, una al lado del otro.';

  @override
  String get discoverHistoryDetail =>
      'Días y meses pasados, para ver cómo queda el de hoy.';

  @override
  String get discoverNotificationsDetail =>
      'Avisos cuando empieza la hora más barata, cuando empieza la mejor franja para una carga larga o antes de que el precio suba con fuerza.';

  @override
  String get discoverWidgetDetail =>
      'El precio de hoy en tu pantalla de inicio, sin abrir la aplicación.';

  @override
  String get discoverColorVisionDetail =>
      'Recolorea las franjas de precio para ocho tipos de visión del color, y nunca deja que el color solo lleve el significado.';

  @override
  String get discoverGlassDetail =>
      'Barras translúcidas que dejan ver los precios, en iOS.';

  @override
  String get discoverHapticsDetail =>
      'Mantén pulsado el precio para sentir la franja de hoy marcada en código Morse.';

  @override
  String get bandHapticHint => 'Mantén pulsado para sentir la franja';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band es $morse en Morse';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Precio actual $price, $band para hoy';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'en la media';

  @override
  String get a11yBandAbove => 'por encima de la media';

  @override
  String get a11yChart =>
      'Gráfico de los precios de hoy hora por hora. Recorre la lista de abajo para cada hora.';

  @override
  String get a11yRefresh => 'Recargar los precios de hoy';

  @override
  String get bandHapticTitle => 'Siente el precio';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'el más caro del día';

  @override
  String get romania => 'Rumanía';

  @override
  String get saudiArabia => 'Arabia Saudí';

  @override
  String costRenderedWithTax(String price) {
    return '$price (incl. impuesto)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (excl. impuesto)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (incl. impuesto)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (excl. impuesto)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Hoy va de $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Ahora, $period';
  }

  @override
  String get pricesExcludeTax => 'Los precios mostrados no incluyen impuestos.';

  @override
  String get hapticTitle => '¿Sentir el precio?';

  @override
  String get hapticWhat =>
      'Mantén pulsado el precio en la pantalla principal y PowerBill marca el nivel de hoy en Morse: una sola letra, menos de un segundo.';

  @override
  String get hapticWhy =>
      'El nivel se muestra con un color, una palabra y una barra: todo requiere mirar. Esto es lo mismo a través del tacto, para comprobarlo al salir por la puerta.';

  @override
  String get hapticEnable => 'Activar';

  @override
  String get hapticSkip => 'Ahora no';

  @override
  String get hapticSetting => 'Aviso háptico del precio';

  @override
  String get alertCheapestHourTitle => 'Hora más barata';

  @override
  String get alertCheapestHourBody =>
      'Empieza ahora la hora más barata del día.';

  @override
  String get alertCheapestWindowTitle => 'Mejor franja';

  @override
  String get alertCheapestWindowBody =>
      'Empieza ahora la mejor franja para la lavadora o la secadora.';

  @override
  String get alertPriceSpikeTitle => 'La luz va a subir';

  @override
  String get alertPriceSpikeBody =>
      'El precio sube con fuerza en la próxima hora.';

  @override
  String get alertBelowThresholdTitle => 'Por debajo de tu precio';

  @override
  String get alertBelowThresholdBody =>
      'El precio ha bajado hasta la cifra que fijaste.';

  @override
  String get alertThresholdDecrease => 'Bajar el precio';

  @override
  String get alertThresholdIncrease => 'Subir el precio';

  @override
  String get applianceAdd => 'Añadir';

  @override
  String get applianceNewTitle => 'Añadir un aparato';

  @override
  String get applianceNameLabel => 'Nombre';

  @override
  String get applianceWattsLabel => 'Vatios';

  @override
  String applianceWattsRange(String min, String max) {
    return 'De $min a $max W';
  }

  @override
  String get applianceRunLabel => 'Cuánto tarda';

  @override
  String get applianceSave => 'Guardar';

  @override
  String get widgetCheapestToday => 'Lo más barato hoy';

  @override
  String get countdownStart => 'Seguir en la pantalla de bloqueo';

  @override
  String get countdownStop => 'Dejar de seguir';

  @override
  String get countdownWaiting => 'Llegan las horas baratas';

  @override
  String get countdownRunning => 'Horas baratas ahora';

  @override
  String get ranIt => 'Lo he puesto';

  @override
  String get ranItDone => 'Registrado';

  @override
  String get thisMonthTitle => 'Este mes';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos registrados',
      one: '$count uso registrado',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Han costado $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € menos que en las peores horas';
  }

  @override
  String get thisMonthBasis =>
      'Frente a la franja más cara de la misma duración, cada día';

  @override
  String get yourTariffTitle => 'Tu tarifa';

  @override
  String get yourTariffInvite =>
      'Dinos lo que pagas y lo comparamos con el PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Aún no hay días suficientes para comparar.';

  @override
  String get yourTariffAdd => 'Añadir mi tarifa';

  @override
  String get yourTariffEdit => 'Editar';

  @override
  String yourTariffDearer(String gap) {
    return 'La tuya cuesta $gap €/kWh más';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'La tuya cuesta $gap €/kWh menos';
  }

  @override
  String get yourTariffLevel => 'Están igualadas';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'La tuya $mine, PVPC $market, por kWh sin impuestos';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Sobre $days días, suponiendo el mismo consumo cada hora';
  }

  @override
  String get yourTariffSheetTitle => 'Lo que pagas';

  @override
  String get yourTariffBanded => 'Tres precios por periodo';

  @override
  String get yourTariffBandedHint => 'Para un contrato 2.0TD';

  @override
  String get yourTariffFlat => 'Precio por kWh';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Llano';

  @override
  String get yourTariffValle => 'Valle';

  @override
  String get yourTariffBeforeTax => 'Sin impuestos';

  @override
  String get yourTariffForget => 'Olvidar mi tarifa';

  @override
  String get chargeTitle => 'Cargar el coche';

  @override
  String get chargeOpen => 'Planificar una carga';

  @override
  String get chargeSubtitle =>
      'Las horas más baratas antes de tu hora límite, aunque no sean seguidas.';

  @override
  String get chargeTarget => 'Energía necesaria (kWh)';

  @override
  String get chargePower => 'Potencia del cargador (kW)';

  @override
  String get chargeReadyBy => 'Listo a las';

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
    return '$price $unit de media';
  }

  @override
  String chargeShort(String energy) {
    return 'Faltan $energy kWh para entonces';
  }

  @override
  String get sectionPrices => 'Precios';

  @override
  String get seriesLabel => 'Serie del PVPC';

  @override
  String get seriesMainland => 'Península, Canarias y Baleares';

  @override
  String get seriesMainlandHint => 'Un único precio publicado para las tres';

  @override
  String get seriesCeutaHint => 'Tiene su propio precio publicado';

  @override
  String get generationTitle => 'La red hoy';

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
      'Para todo el día. No se publican datos por hora.';

  @override
  String get sharePlan => 'Compartir el plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: de $from a $to, unos $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'La hora más barata de mañana';

  @override
  String get alertTomorrowHint => 'Te avisamos la tarde en que se publica';

  @override
  String get digestTitle => 'Tu semana';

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
  String get digestSwitch => 'Resumen semanal';

  @override
  String get digestHint =>
      'Un repaso el domingo por la tarde a lo que has puesto';

  @override
  String get updateTitle => 'Hay una versión nueva';

  @override
  String get updateBody =>
      'Esta versión ya no es la más reciente. Al actualizar obtienes las últimas correcciones y mejoras.';

  @override
  String updateVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get updateNow => 'Actualizar';

  @override
  String get updateLater => 'Más tarde';

  @override
  String get tomorrowAverageLabel => 'Mañana, de media';

  @override
  String tomorrowPendingValue(String time) {
    return 'Después de las $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Cuando se publiquen los precios del día siguiente';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % más barato que hoy';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % más caro que hoy';
  }

  @override
  String get tomorrowLevel => 'Más o menos como hoy';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Más barato: $period';
  }

  @override
  String get windowCostLabel => 'Cuesta unos';

  @override
  String get windowSavingLabel => 'Ahorras unos';

  @override
  String get windowSavingDetail => 'frente a la franja más cara';

  @override
  String get quietHoursTitle => 'Horas de silencio';

  @override
  String get quietHoursHint =>
      'Los avisos llegan igual, sin sonido ni vibración';

  @override
  String get quietHoursFrom => 'Desde';

  @override
  String get quietHoursUntil => 'Hasta';

  @override
  String get notificationShow => 'Ver';

  @override
  String startNowUntil(String end) {
    return 'Empiece ya, barato hasta las $end';
  }

  @override
  String get cheapestStillToCome => 'Más barato de lo que queda';

  @override
  String get pricesIncludeTax => 'Los precios mostrados incluyen impuestos.';

  @override
  String get compareTaxNote =>
      'Las tarifas incluyen impuestos. El mercado mayorista se muestra sin impuestos.';

  @override
  String sameAsSourceToday(String source) {
    return 'Hoy, los mismos precios que $source';
  }
}

/// The translations for Spanish Castilian, as used in Nicaragua (`es_NI`).
class AppLocalizationsEsNi extends AppLocalizationsEs {
  AppLocalizationsEsNi() : super('es_NI');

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
    return '$cost $currency (incl. impuesto)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. impuesto)';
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
  String get settings => 'Configuración';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Todos los derechos reservados.';

  @override
  String get detailBrief =>
      'PowerBill es una aplicación de gestión de facturas de energía que permite a los usuarios rastrear y administrar sus facturas de energía de manera eficiente.\nCon una interfaz fácil de usar';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucraniano';

  @override
  String get polish => 'Polaco';

  @override
  String get unitedKingdom => 'Reino Unido';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalán';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Vasco';

  @override
  String get galician => 'Gallego';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'España';

  @override
  String get germany => 'Alemania';

  @override
  String get france => 'Francia';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rusia';

  @override
  String get japan => 'Japón';

  @override
  String get china => 'China';

  @override
  String get korea => 'Korea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brazil';

  @override
  String get mexico => 'Mexico';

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
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Dom. Rep.';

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
  String get trinidadAndTobago => 'Tr & Tob';

  @override
  String get guyana => 'Guyana';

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
  String get belgium => 'Bélgica';

  @override
  String get switzerland => 'Suiza';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canadá';

  @override
  String get thailand => 'Tailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sur';

  @override
  String get taiwan => 'Taiwán';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Países Bajos';

  @override
  String get changeLanguage => 'Cambiar idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Cambiar tema';

  @override
  String get selectTheme => 'Seleccionar tema';

  @override
  String get font => 'Fuente';

  @override
  String get changeFont => 'Cambiar fuente';

  @override
  String get selectFont => 'Seleccionar fuente';

  @override
  String get colorBlindness => 'Visión del color';

  @override
  String get selectColorBlindness => 'Seleccionar modo de daltonismo';

  @override
  String get changeColorBlindness => 'Cambiar modo de daltonismo';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Cambiar color';

  @override
  String get selectColor => 'Seleccionar color';

  @override
  String get none => 'Ninguno';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Achromatopsia';

  @override
  String get achromatomaly => 'Achromatomaly';

  @override
  String get tritanomaly => 'Tritanomaly';

  @override
  String get deuteranomaly => 'Deuteranomaly';

  @override
  String get protanomaly => 'Protanomaly';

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
      'No se ha podido acceder a los ajustes de notificaciones. Se reintentará la próxima vez que abra esta pantalla.';

  @override
  String get peakTime => 'Hora pico';

  @override
  String get detailPeakTime => 'Costo es mayor que el promedio';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Recogida de datos';

  @override
  String get accept => 'Aceptar';

  @override
  String get decline => 'Rechazar';

  @override
  String get update => 'Actualizar';

  @override
  String get dayPrices => 'Los precios del día';

  @override
  String get chronologicalPrice => 'Precio cronológico';

  @override
  String get history => 'Historial';

  @override
  String get historySubtitle =>
      'Consulte días anteriores. Toque uno para ver el desglose completo.';

  @override
  String get monthAverage => 'Media del mes';

  @override
  String get cheapestDay => 'Día más barato';

  @override
  String get dearestDay => 'Día más caro';

  @override
  String get noHistoryForMonth => 'No hay precios publicados para este mes.';

  @override
  String get previousMonth => 'Mes anterior';

  @override
  String get nextMonth => 'Mes siguiente';

  @override
  String get todayBadge => 'Hoy';

  @override
  String get cheaperLegend => 'Más barato';

  @override
  String get dearerLegend => 'Más caro';

  @override
  String get bestHours => 'Mejores horas';

  @override
  String get bestHoursSubtitle => 'El momento más barato para ponerlo';

  @override
  String get compareSources => 'Comparar';

  @override
  String get compareSourcesSubtitle =>
      'Tarifa regulada frente a mercado mayorista';

  @override
  String get washingMachine => 'Lavadora';

  @override
  String get dishwasher => 'Lavaplatos';

  @override
  String get tumbleDryer => 'Secadora';

  @override
  String get waterHeater => 'Calentador de agua';

  @override
  String get electricCar => 'Carro eléctrico';

  @override
  String recommendedSlot(String start) {
    return 'Empiece a las $start';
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
    return 'Unos $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimación, suponiendo unos $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Ahorra unos $amount € frente al tramo más caro';
  }

  @override
  String get otherGoodSlots => 'Otras buenas horas';

  @override
  String get tomorrowBadge => 'Mañana';

  @override
  String get paidToUse => 'El precio baja de cero en este tramo';

  @override
  String get noWindowAvailable =>
      'No quedan horas publicadas suficientes hoy para esto. Pruebe con un programa más corto o vuelva cuando lleguen los precios de mañana.';

  @override
  String get noPricesYet =>
      'Aún no hay precios guardados. Conéctese y actualice.';

  @override
  String get averagePriceLabel => 'Media';

  @override
  String get cheapestLabel => 'Más barato';

  @override
  String get dearestLabel => 'Más caro';

  @override
  String intervalsPublished(int count) {
    return '$count intervalos';
  }

  @override
  String get regulatedTariff => 'Regulada';

  @override
  String get wholesaleMarket => 'Mayorista';

  @override
  String get defaultSourceBadge => 'Predeterminada';

  @override
  String get noDataPublished => 'No hay datos publicados para este día';

  @override
  String get compareExplainer =>
      'La tarifa regulada (PVPC) es la que paga la mayoría de los hogares. El mercado mayorista es lo que se paga a los generadores: se mueve más y puede bajar de cero cuando hay mucha producción solar.';

  @override
  String get retry => 'Reintentar';

  @override
  String get badRequest => 'La solicitud no era válida.';

  @override
  String get somethingWentWrong =>
      'No se ha podido contactar con el servicio de precios.';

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
  String get dark => 'Oscuro';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Vidrio líquido';

  @override
  String get descriptionLiquidGlass =>
      'Esmerila las barras para que se vea lo que hay detrás. Vuelve a sólido con Reducir transparencia o Aumentar contraste.';

  @override
  String get bandCheap => 'Barato';

  @override
  String get bandAverage => 'Medio';

  @override
  String get bandAbove => 'Caro';

  @override
  String get bandTop => 'Punta';

  @override
  String get widgetNoData => 'Aún sin precios';

  @override
  String get sectionAppearance => 'Apariencia';

  @override
  String get sectionNotifications => 'Notificaciones';

  @override
  String get sectionPrivacy => 'Privacidad';

  @override
  String get sectionAbout => 'Acerca de';

  @override
  String get nowLabel => 'Ahora';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get privacyPolicyUnavailable =>
      'No se ha podido cargar la política de privacidad. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get analyticsTitle => '¿Nos ayudas a mejorar PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill no tiene cuentas. Nunca recogemos tu nombre, tu correo ni tu ubicación.';

  @override
  String get analyticsWhat =>
      'Si lo permites, contamos qué pantallas se abren y con qué frecuencia, asociado a un identificador aleatorio de esta instalación, nunca a ti.';

  @override
  String get analyticsCrashes =>
      'Si lo permites, un cierre inesperado también envía un informe con la versión de la app, el idioma y la serie de precios, para poder arreglarlo.';

  @override
  String get analyticsWhy =>
      'Nos dice qué partes de la app merece la pena mejorar. Nada de esto se comparte ni se vende, y puedes cambiar de opinión en Ajustes cuando quieras.';

  @override
  String get analyticsAllow => 'Permitir';

  @override
  String get analyticsDecline => 'No, gracias';

  @override
  String get termsOfService => 'Términos del servicio';

  @override
  String get addWidget => 'Widget en la pantalla de inicio';

  @override
  String get addWidgetAction => 'Añadir';

  @override
  String get addWidgetIosSteps =>
      'iOS no permite que una app añada su propio widget. Mantén pulsada la pantalla de inicio, toca Editar, luego Añadir widget y elige PowerBill.';

  @override
  String get gotIt => 'Entendido';

  @override
  String get sectionSupport => 'Asistencia';

  @override
  String get rateApp => 'Valora PowerBill';

  @override
  String get reportProblem => 'Informar de un problema';

  @override
  String get reportEmailSubject => 'PowerBill: informe de problema';

  @override
  String get reportEmailBody =>
      'Describe qué ha pasado y qué esperabas que pasara.\n\n---\nLas líneas de abajo ayudan a identificar la versión. Por favor, no las borres.\n';

  @override
  String get reportEmailUnavailable =>
      'En este dispositivo no hay ninguna aplicación de correo configurada.';

  @override
  String get discoverTitle => 'Qué hace PowerBill';

  @override
  String get discoverSubtitle =>
      'Todo lo que sabe hacer la aplicación, en un solo sitio.';

  @override
  String get discoverEntry => 'Funciones';

  @override
  String get discoverNowDetail =>
      'El precio ahora mismo, y si para hoy es bajo, medio o alto.';

  @override
  String get discoverForecastDetail =>
      'Cada hora del día en un gráfico, con la lista completa debajo.';

  @override
  String get discoverBestHoursDetail =>
      'La franja más barata para la lavadora, el lavavajillas o la secadora, y cuánto ahorras.';

  @override
  String get discoverCompareDetail =>
      'La tarifa regulada frente al mercado mayorista, una al lado del otro.';

  @override
  String get discoverHistoryDetail =>
      'Días y meses pasados, para ver cómo queda el de hoy.';

  @override
  String get discoverNotificationsDetail =>
      'Avisos cuando empieza la hora más barata, cuando empieza la mejor franja para una carga larga o antes de que el precio suba con fuerza.';

  @override
  String get discoverWidgetDetail =>
      'El precio de hoy en tu pantalla de inicio, sin abrir la aplicación.';

  @override
  String get discoverColorVisionDetail =>
      'Recolorea las franjas de precio para ocho tipos de visión del color, y nunca deja que el color solo lleve el significado.';

  @override
  String get discoverGlassDetail =>
      'Barras translúcidas que dejan ver los precios, en iOS.';

  @override
  String get discoverHapticsDetail =>
      'Mantén pulsado el precio para sentir la franja de hoy marcada en código Morse.';

  @override
  String get bandHapticHint => 'Mantén pulsado para sentir la franja';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band es $morse en Morse';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Precio actual $price, $band para hoy';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'en la media';

  @override
  String get a11yBandAbove => 'por encima de la media';

  @override
  String get a11yChart =>
      'Gráfico de los precios de hoy hora por hora. Recorre la lista de abajo para cada hora.';

  @override
  String get a11yRefresh => 'Recargar los precios de hoy';

  @override
  String get bandHapticTitle => 'Siente el precio';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'el más caro del día';

  @override
  String get romania => 'Rumanía';

  @override
  String get saudiArabia => 'Arabia Saudí';

  @override
  String costRenderedWithTax(String price) {
    return '$price (incl. impuesto)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (excl. impuesto)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (incl. impuesto)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (excl. impuesto)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Hoy va de $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Ahora, $period';
  }

  @override
  String get pricesExcludeTax => 'Los precios mostrados no incluyen impuestos.';

  @override
  String get hapticTitle => '¿Sentir el precio?';

  @override
  String get hapticWhat =>
      'Mantén pulsado el precio en la pantalla principal y PowerBill marca el nivel de hoy en Morse: una sola letra, menos de un segundo.';

  @override
  String get hapticWhy =>
      'El nivel se muestra con un color, una palabra y una barra: todo requiere mirar. Esto es lo mismo a través del tacto, para comprobarlo al salir por la puerta.';

  @override
  String get hapticEnable => 'Activar';

  @override
  String get hapticSkip => 'Ahora no';

  @override
  String get hapticSetting => 'Aviso háptico del precio';

  @override
  String get alertCheapestHourTitle => 'Hora más barata';

  @override
  String get alertCheapestHourBody =>
      'Empieza ahora la hora más barata del día.';

  @override
  String get alertCheapestWindowTitle => 'Mejor franja';

  @override
  String get alertCheapestWindowBody =>
      'Empieza ahora la mejor franja para la lavadora o la secadora.';

  @override
  String get alertPriceSpikeTitle => 'La luz va a subir';

  @override
  String get alertPriceSpikeBody =>
      'El precio sube con fuerza en la próxima hora.';

  @override
  String get alertBelowThresholdTitle => 'Por debajo de tu precio';

  @override
  String get alertBelowThresholdBody =>
      'El precio ha bajado hasta la cifra que fijaste.';

  @override
  String get alertThresholdDecrease => 'Bajar el precio';

  @override
  String get alertThresholdIncrease => 'Subir el precio';

  @override
  String get applianceAdd => 'Añadir';

  @override
  String get applianceNewTitle => 'Añadir un aparato';

  @override
  String get applianceNameLabel => 'Nombre';

  @override
  String get applianceWattsLabel => 'Vatios';

  @override
  String applianceWattsRange(String min, String max) {
    return 'De $min a $max W';
  }

  @override
  String get applianceRunLabel => 'Cuánto tarda';

  @override
  String get applianceSave => 'Guardar';

  @override
  String get widgetCheapestToday => 'Lo más barato hoy';

  @override
  String get countdownStart => 'Seguir en la pantalla de bloqueo';

  @override
  String get countdownStop => 'Dejar de seguir';

  @override
  String get countdownWaiting => 'Llegan las horas baratas';

  @override
  String get countdownRunning => 'Horas baratas ahora';

  @override
  String get ranIt => 'Lo he puesto';

  @override
  String get ranItDone => 'Registrado';

  @override
  String get thisMonthTitle => 'Este mes';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usos registrados',
      one: '$count uso registrado',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Han costado $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € menos que en las peores horas';
  }

  @override
  String get thisMonthBasis =>
      'Frente a la franja más cara de la misma duración, cada día';

  @override
  String get yourTariffTitle => 'Tu tarifa';

  @override
  String get yourTariffInvite =>
      'Dinos lo que pagas y lo comparamos con el PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Aún no hay días suficientes para comparar.';

  @override
  String get yourTariffAdd => 'Añadir mi tarifa';

  @override
  String get yourTariffEdit => 'Editar';

  @override
  String yourTariffDearer(String gap) {
    return 'La tuya cuesta $gap €/kWh más';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'La tuya cuesta $gap €/kWh menos';
  }

  @override
  String get yourTariffLevel => 'Están igualadas';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'La tuya $mine, PVPC $market, por kWh sin impuestos';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Sobre $days días, suponiendo el mismo consumo cada hora';
  }

  @override
  String get yourTariffSheetTitle => 'Lo que pagas';

  @override
  String get yourTariffBanded => 'Tres precios por periodo';

  @override
  String get yourTariffBandedHint => 'Para un contrato 2.0TD';

  @override
  String get yourTariffFlat => 'Precio por kWh';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Llano';

  @override
  String get yourTariffValle => 'Valle';

  @override
  String get yourTariffBeforeTax => 'Sin impuestos';

  @override
  String get yourTariffForget => 'Olvidar mi tarifa';

  @override
  String get chargeTitle => 'Cargar el coche';

  @override
  String get chargeOpen => 'Planificar una carga';

  @override
  String get chargeSubtitle =>
      'Las horas más baratas antes de tu hora límite, aunque no sean seguidas.';

  @override
  String get chargeTarget => 'Energía necesaria (kWh)';

  @override
  String get chargePower => 'Potencia del cargador (kW)';

  @override
  String get chargeReadyBy => 'Listo a las';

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
    return '$price $unit de media';
  }

  @override
  String chargeShort(String energy) {
    return 'Faltan $energy kWh para entonces';
  }

  @override
  String get sectionPrices => 'Precios';

  @override
  String get seriesLabel => 'Serie del PVPC';

  @override
  String get seriesMainland => 'Península, Canarias y Baleares';

  @override
  String get seriesMainlandHint => 'Un único precio publicado para las tres';

  @override
  String get seriesCeutaHint => 'Tiene su propio precio publicado';

  @override
  String get generationTitle => 'La red hoy';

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
      'Para todo el día. No se publican datos por hora.';

  @override
  String get sharePlan => 'Compartir el plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: de $from a $to, unos $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'La hora más barata de mañana';

  @override
  String get alertTomorrowHint => 'Te avisamos la tarde en que se publica';

  @override
  String get digestTitle => 'Tu semana';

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
  String get digestSwitch => 'Resumen semanal';

  @override
  String get digestHint =>
      'Un repaso el domingo por la tarde a lo que has puesto';

  @override
  String get updateTitle => 'Hay una versión nueva';

  @override
  String get updateBody =>
      'Esta versión ya no es la más reciente. Al actualizar obtienes las últimas correcciones y mejoras.';

  @override
  String updateVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get updateNow => 'Actualizar';

  @override
  String get updateLater => 'Más tarde';

  @override
  String get tomorrowAverageLabel => 'Mañana, de media';

  @override
  String tomorrowPendingValue(String time) {
    return 'Después de las $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Cuando se publiquen los precios del día siguiente';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % más barato que hoy';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % más caro que hoy';
  }

  @override
  String get tomorrowLevel => 'Más o menos como hoy';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Más barato: $period';
  }

  @override
  String get windowCostLabel => 'Cuesta unos';

  @override
  String get windowSavingLabel => 'Ahorras unos';

  @override
  String get windowSavingDetail => 'frente a la franja más cara';

  @override
  String get quietHoursTitle => 'Horas de silencio';

  @override
  String get quietHoursHint =>
      'Los avisos llegan igual, sin sonido ni vibración';

  @override
  String get quietHoursFrom => 'Desde';

  @override
  String get quietHoursUntil => 'Hasta';

  @override
  String get notificationShow => 'Ver';

  @override
  String startNowUntil(String end) {
    return 'Empiece ya, barato hasta las $end';
  }

  @override
  String get cheapestStillToCome => 'Más barato de lo que queda';

  @override
  String get pricesIncludeTax => 'Los precios mostrados incluyen impuestos.';

  @override
  String get compareTaxNote =>
      'Las tarifas incluyen impuestos. El mercado mayorista se muestra sin impuestos.';

  @override
  String sameAsSourceToday(String source) {
    return 'Hoy, los mismos precios que $source';
  }
}
