// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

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
    return '$cost $currency (IVA incl.)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (IVA escl.)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'dalle $fromString alle $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Impostazioni';

  @override
  String get openSourceLicenses => 'Licenze open source';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Tutti i diritti riservati.';

  @override
  String get detailBrief =>
      'PowerBill è uno strumento potente per gestire e analizzare i tuoi consumi energetici. Offre una visione dettagliata delle tue abitudini di consumo e ti aiuta a prendere decisioni consapevoli.';

  @override
  String get language => 'Lingua';

  @override
  String get ukrainian => 'Ucraina';

  @override
  String get polish => 'Polonia';

  @override
  String get unitedKingdom => 'Regno Unito';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalano';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Basco';

  @override
  String get galician => 'Galiziano';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'Spagna';

  @override
  String get germany => 'Germania';

  @override
  String get france => 'Francia';

  @override
  String get portugal => 'Portogallo';

  @override
  String get russia => 'Russia';

  @override
  String get japan => 'Giappone';

  @override
  String get china => 'Cina';

  @override
  String get korea => 'Corea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brasile';

  @override
  String get mexico => 'Messico';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Cile';

  @override
  String get colombia => 'Colombia';

  @override
  String get peru => 'Perù';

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
  String get jamaica => 'Giamaica';

  @override
  String get bahamas => 'Bahamas';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr e Tob';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Svezia';

  @override
  String get norway => 'Norvegia';

  @override
  String get denmark => 'Danimarca';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islanda';

  @override
  String get turkey => 'Turchia';

  @override
  String get belgium => 'Belgio';

  @override
  String get switzerland => 'Svizzera';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sud';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Paesi Bassi';

  @override
  String get changeLanguage => 'Cambia lingua';

  @override
  String get selectLanguage => 'Seleziona la lingua';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Cambia tema';

  @override
  String get selectTheme => 'Seleziona il tema';

  @override
  String get font => 'Carattere';

  @override
  String get changeFont => 'Cambia carattere';

  @override
  String get selectFont => 'Seleziona il carattere';

  @override
  String get colorBlindness => 'Visione dei colori';

  @override
  String get selectColorBlindness => 'Seleziona la modalità daltonismo';

  @override
  String get changeColorBlindness => 'Cambia la modalità daltonismo';

  @override
  String get color => 'Colore';

  @override
  String get changeColor => 'Cambia colore';

  @override
  String get selectColor => 'Seleziona il colore';

  @override
  String get none => 'Nessuna';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Acromatopsia';

  @override
  String get achromatomaly => 'Acromatomalia';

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
      'Non è stato possibile raggiungere le impostazioni delle notifiche. Riproveremo la prossima volta che apri questa schermata.';

  @override
  String get peakTime => 'Ora di punta';

  @override
  String get detailPeakTime => 'Il costo è superiore alla media.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Raccolta e uso dei dati';

  @override
  String get accept => 'Accetta';

  @override
  String get decline => 'Rifiuta';

  @override
  String get update => 'Aggiorna';

  @override
  String get dayPrices => 'I prezzi della giornata';

  @override
  String get chronologicalPrice => 'Prezzo per ora';

  @override
  String get history => 'Cronologia';

  @override
  String get historySubtitle =>
      'Sfoglia i giorni passati. Tocca un giorno per vedere il dettaglio.';

  @override
  String get monthAverage => 'Media del mese';

  @override
  String get cheapestDay => 'Giorno più economico';

  @override
  String get dearestDay => 'Giorno più caro';

  @override
  String get noHistoryForMonth => 'Nessun prezzo pubblicato per questo mese.';

  @override
  String get previousMonth => 'Mese precedente';

  @override
  String get nextMonth => 'Mese successivo';

  @override
  String get todayBadge => 'Oggi';

  @override
  String get cheaperLegend => 'Più economico';

  @override
  String get dearerLegend => 'Più caro';

  @override
  String get bestHours => 'Ore migliori';

  @override
  String get bestHoursSubtitle => 'Il momento più economico per usarlo';

  @override
  String get compareSources => 'Confronta';

  @override
  String get compareSourcesSubtitle =>
      'Tariffa regolata e mercato all\'ingrosso';

  @override
  String get washingMachine => 'Lavatrice';

  @override
  String get dishwasher => 'Lavastoviglie';

  @override
  String get tumbleDryer => 'Asciugatrice';

  @override
  String get waterHeater => 'Scaldabagno';

  @override
  String get electricCar => 'Auto elettrica';

  @override
  String recommendedSlot(String start) {
    return 'Inizia alle $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'dalle $start alle $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Circa $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Stima, ipotizzando circa $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Risparmi circa $amount € rispetto alla fascia più cara';
  }

  @override
  String get otherGoodSlots => 'Altri momenti buoni';

  @override
  String get tomorrowBadge => 'Domani';

  @override
  String get paidToUse => 'In questa fascia il prezzo scende sotto zero';

  @override
  String get noWindowAvailable =>
      'Non restano abbastanza ore pubblicate oggi per questo carico. Prova un ciclo più breve o riprova quando arrivano i prezzi di domani.';

  @override
  String get noPricesYet =>
      'Nessun prezzo in memoria. Riconnettiti e aggiorna.';

  @override
  String get averagePriceLabel => 'Media';

  @override
  String get cheapestLabel => 'Più economico';

  @override
  String get dearestLabel => 'Più caro';

  @override
  String intervalsPublished(int count) {
    return '$count intervalli';
  }

  @override
  String get regulatedTariff => 'Regolata';

  @override
  String get wholesaleMarket => 'All\'ingrosso';

  @override
  String get defaultSourceBadge => 'Predefinita';

  @override
  String get noDataPublished => 'Nessun dato pubblicato per questo giorno';

  @override
  String get compareExplainer =>
      'La tariffa regolata (PVPC) è quella che paga la maggior parte delle case. Il mercato all\'ingrosso è quanto ricevono i produttori: oscilla di più e può scendere sotto zero quando il solare produce molto.';

  @override
  String get retry => 'Riprova';

  @override
  String get badRequest => 'Richiesta non valida.';

  @override
  String get somethingWentWrong =>
      'Impossibile raggiungere il servizio prezzi.';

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
  String get light => 'Chiaro';

  @override
  String get dark => 'Scuro';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Rende opaline le barre, così si intravede ciò che sta dietro. Torna opaco con Riduci trasparenza o Aumenta contrasto.';

  @override
  String get bandCheap => 'Basso';

  @override
  String get bandAverage => 'Medio';

  @override
  String get bandAbove => 'Alto';

  @override
  String get bandTop => 'Picco';

  @override
  String get widgetNoData => 'Ancora nessun prezzo';

  @override
  String get sectionAppearance => 'Aspetto';

  @override
  String get sectionNotifications => 'Notifiche';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get sectionAbout => 'Informazioni';

  @override
  String get nowLabel => 'Ora';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get privacyPolicyUnavailable =>
      'Non è stato possibile caricare l\'informativa sulla privacy. Controlla la connessione e riprova.';

  @override
  String get analyticsTitle => 'Vuoi aiutarci a migliorare PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill non ha account. Non raccogliamo mai il tuo nome, la tua email o la tua posizione.';

  @override
  String get analyticsWhat =>
      'Se acconsenti, contiamo quali schermate vengono aperte e quanto spesso, collegandolo a un identificatore casuale di questa installazione, mai a te.';

  @override
  String get analyticsCrashes =>
      'Se acconsenti, un arresto anomalo invia anche un rapporto con la versione dell\'app, la lingua e la serie di prezzi, così possiamo correggerlo.';

  @override
  String get analyticsWhy =>
      'Ci dice quali parti dell\'app vale la pena migliorare. Nulla di ciò che fai qui viene condiviso o venduto, e puoi cambiare idea in qualsiasi momento nelle Impostazioni.';

  @override
  String get analyticsAllow => 'Consenti';

  @override
  String get analyticsDecline => 'No, grazie';

  @override
  String get termsOfService => 'Termini di servizio';

  @override
  String get addWidget => 'Widget nella schermata Home';

  @override
  String get addWidgetAction => 'Aggiungi';

  @override
  String get addWidgetIosSteps =>
      'iOS non permette a un\'app di aggiungere da sola il proprio widget. Tieni premuta la schermata Home, tocca Modifica, poi Aggiungi widget e scegli PowerBill.';

  @override
  String get gotIt => 'Ho capito';

  @override
  String get sectionSupport => 'Assistenza';

  @override
  String get rateApp => 'Valuta PowerBill';

  @override
  String get reportProblem => 'Segnala un problema';

  @override
  String get reportEmailSubject => 'PowerBill: segnalazione di un problema';

  @override
  String get reportEmailBody =>
      'Descrivi cosa è successo e cosa ti aspettavi invece.\n\n---\nLe righe qui sotto servono a identificare la build. Per favore non rimuoverle.\n';

  @override
  String get reportEmailUnavailable =>
      'Su questo dispositivo non è configurata nessuna app di posta.';

  @override
  String get discoverTitle => 'Cosa fa PowerBill';

  @override
  String get discoverSubtitle =>
      'Tutto ciò che l\'app sa fare, in un unico posto.';

  @override
  String get discoverEntry => 'Funzioni';

  @override
  String get discoverNowDetail =>
      'Il prezzo in questo momento, e se per oggi è basso, medio o alto.';

  @override
  String get discoverForecastDetail =>
      'Ogni ora della giornata in un grafico, con l\'elenco completo sotto.';

  @override
  String get discoverBestHoursDetail =>
      'La fascia più economica per lavatrice, lavastoviglie o asciugatrice, e quanto fa risparmiare.';

  @override
  String get discoverCompareDetail =>
      'La tariffa regolata e il mercato all\'ingrosso, affiancati.';

  @override
  String get discoverHistoryDetail =>
      'Giorni e mesi passati, per vedere come si colloca oggi.';

  @override
  String get discoverNotificationsDetail =>
      'Avvisi quando inizia l\'ora più economica, quando inizia la fascia migliore per un ciclo lungo o prima che il prezzo salga nettamente.';

  @override
  String get discoverWidgetDetail =>
      'Il prezzo di oggi nella schermata Home, senza aprire l\'app.';

  @override
  String get discoverColorVisionDetail =>
      'Ricolora le fasce di prezzo per otto tipi di visione dei colori, e non affida mai il significato al solo colore.';

  @override
  String get discoverGlassDetail =>
      'Barre opaline che lasciano intravedere i prezzi, su iOS.';

  @override
  String get discoverHapticsDetail =>
      'Tieni premuto il prezzo per sentire la fascia di oggi battuta in codice Morse.';

  @override
  String get bandHapticHint => 'Tieni premuto per sentire la fascia';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band in Morse è $morse';
  }

  @override
  String get bandCheapLetter => 'B';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'A';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Prezzo attuale $price, $band per oggi';
  }

  @override
  String get a11yBandCheap => 'basso';

  @override
  String get a11yBandAverage => 'nella media';

  @override
  String get a11yBandAbove => 'sopra la media';

  @override
  String get a11yChart =>
      'Grafico dei prezzi di oggi ora per ora. Scorri l\'elenco qui sotto per le singole ore.';

  @override
  String get a11yRefresh => 'Ricarica i prezzi di oggi';

  @override
  String get bandHapticTitle => 'Senti il prezzo';

  @override
  String get bandTopLetter => 'P';

  @override
  String get a11yBandTop => 'il più caro della giornata';

  @override
  String get romania => 'Romania';

  @override
  String get saudiArabia => 'Arabia Saudita';

  @override
  String costRenderedWithTax(String price) {
    return '$price (IVA incl.)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (IVA escl.)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (IVA incl.)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (IVA escl.)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Oggi da $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Ora, $period';
  }

  @override
  String get pricesExcludeTax =>
      'I prezzi mostrati sono al netto delle imposte.';

  @override
  String get hapticTitle => 'Sentire il prezzo?';

  @override
  String get hapticWhat =>
      'Tieni premuto il prezzo nella schermata principale e PowerBill batte il livello di oggi in codice Morse: una sola lettera, meno di un secondo.';

  @override
  String get hapticWhy =>
      'Il livello è altrimenti affidato a un colore, una parola e una barra: tutto richiede gli occhi. Questa è la stessa informazione al tatto, verificabile sulla porta di casa.';

  @override
  String get hapticEnable => 'Attiva';

  @override
  String get hapticSkip => 'Non ora';

  @override
  String get hapticSetting => 'Segnale aptico del prezzo';

  @override
  String get alertCheapestHourTitle => 'Ora più economica';

  @override
  String get alertCheapestHourBody =>
      'Inizia ora l\'ora più economica della giornata.';

  @override
  String get alertCheapestWindowTitle => 'Fascia migliore';

  @override
  String get alertCheapestWindowBody =>
      'Inizia ora la fascia migliore per lavatrice o asciugatrice.';

  @override
  String get alertPriceSpikeTitle => 'Il prezzo sta per salire';

  @override
  String get alertPriceSpikeBody =>
      'Il prezzo sale nettamente nella prossima ora.';

  @override
  String get alertBelowThresholdTitle => 'Sotto il tuo prezzo';

  @override
  String get alertBelowThresholdBody =>
      'Il prezzo è sceso alla cifra che hai impostato.';

  @override
  String get alertThresholdDecrease => 'Abbassa il prezzo';

  @override
  String get alertThresholdIncrease => 'Alza il prezzo';

  @override
  String get applianceAdd => 'Aggiungi';

  @override
  String get applianceNewTitle => 'Aggiungi un elettrodomestico';

  @override
  String get applianceNameLabel => 'Nome';

  @override
  String get applianceWattsLabel => 'Watt';

  @override
  String applianceWattsRange(String min, String max) {
    return 'Da $min a $max W';
  }

  @override
  String get applianceRunLabel => 'Quanto dura';

  @override
  String get applianceSave => 'Salva';

  @override
  String get widgetCheapestToday => 'Il più economico oggi';

  @override
  String get countdownStart => 'Segui sulla schermata di blocco';

  @override
  String get countdownStop => 'Smetti di seguire';

  @override
  String get countdownWaiting => 'Ore economiche in arrivo';

  @override
  String get countdownRunning => 'Ore economiche adesso';

  @override
  String get ranIt => 'L\'ho avviato';

  @override
  String get ranItDone => 'Registrato';

  @override
  String get thisMonthTitle => 'Questo mese';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avvii registrati',
      one: '$count avvio registrato',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Sono costati $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € in meno delle ore peggiori';
  }

  @override
  String get thisMonthBasis =>
      'Rispetto alla fascia più cara di pari durata, ogni giorno';

  @override
  String get yourTariffTitle => 'La tua tariffa';

  @override
  String get yourTariffInvite =>
      'Dicci quanto paghi e lo confronteremo con il PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Non ci sono ancora giorni sufficienti per confrontare.';

  @override
  String get yourTariffAdd => 'Aggiungi la mia tariffa';

  @override
  String get yourTariffEdit => 'Modifica';

  @override
  String yourTariffDearer(String gap) {
    return 'La tua costa $gap €/kWh in più';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'La tua costa $gap €/kWh in meno';
  }

  @override
  String get yourTariffLevel => 'Sono alla pari';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'La tua $mine, PVPC $market, per kWh senza imposte';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Su $days giorni, ipotizzando lo stesso consumo ogni ora';
  }

  @override
  String get yourTariffSheetTitle => 'Quanto paghi';

  @override
  String get yourTariffBanded => 'Tre prezzi per fascia';

  @override
  String get yourTariffBandedHint => 'Per un contratto 2.0TD';

  @override
  String get yourTariffFlat => 'Prezzo per kWh';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Intermedia (llano)';

  @override
  String get yourTariffValle => 'Fuori punta (valle)';

  @override
  String get yourTariffBeforeTax => 'Senza imposte';

  @override
  String get yourTariffForget => 'Dimentica la mia tariffa';

  @override
  String get chargeTitle => 'Ricaricare l\'auto';

  @override
  String get chargeOpen => 'Pianifica una ricarica';

  @override
  String get chargeSubtitle =>
      'Le ore più economiche prima della tua scadenza, anche se non consecutive.';

  @override
  String get chargeTarget => 'Energia necessaria (kWh)';

  @override
  String get chargePower => 'Potenza del caricatore (kW)';

  @override
  String get chargeReadyBy => 'Pronto per le';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Fornisce $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit in media';
  }

  @override
  String chargeShort(String energy) {
    return 'Mancano $energy kWh entro allora';
  }

  @override
  String get sectionPrices => 'Prezzi';

  @override
  String get seriesLabel => 'Serie PVPC';

  @override
  String get seriesMainland => 'Penisola, Canarie e Baleari';

  @override
  String get seriesMainlandHint => 'Un solo prezzo pubblicato per tutte e tre';

  @override
  String get seriesCeutaHint => 'Ha un prezzo pubblicato proprio';

  @override
  String get generationTitle => 'La rete oggi';

  @override
  String generationRenewable(String share) {
    return '$share rinnovabile';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily =>
      'Per l\'intera giornata. I dati orari non vengono pubblicati.';

  @override
  String get sharePlan => 'Condividi il piano';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: dalle $from alle $to, circa $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'L\'ora più economica di domani';

  @override
  String get alertTomorrowHint => 'La sera in cui vengono pubblicati';

  @override
  String get digestTitle => 'La tua settimana';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avvii, $cost €.',
      one: '$count avvio, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days giorni di fila.';
  }

  @override
  String get digestSwitch => 'Riepilogo settimanale';

  @override
  String get digestHint => 'La domenica sera, cosa hai avviato';

  @override
  String get updateTitle => 'È disponibile una nuova versione';

  @override
  String get updateBody =>
      'Questa versione non è più la più recente. Aggiornando ottieni le ultime correzioni e migliorie.';

  @override
  String updateVersion(String version) {
    return 'Versione $version';
  }

  @override
  String get updateNow => 'Aggiorna';

  @override
  String get updateLater => 'Più tardi';

  @override
  String get tomorrowAverageLabel => 'Domani, in media';

  @override
  String tomorrowPendingValue(String time) {
    return 'Dopo le $time';
  }

  @override
  String get tomorrowPendingDetail => 'Quando escono i prezzi del giorno dopo';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% in meno di oggi';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% in più di oggi';
  }

  @override
  String get tomorrowLevel => 'Più o meno come oggi';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Più economico: $period';
  }

  @override
  String get windowCostLabel => 'Costa circa';

  @override
  String get windowSavingLabel => 'Risparmi circa';

  @override
  String get windowSavingDetail => 'rispetto alla fascia più cara';

  @override
  String get quietHoursTitle => 'Ore di silenzio';

  @override
  String get quietHoursHint =>
      'Gli avvisi arrivano comunque, senza suono né vibrazione';

  @override
  String get quietHoursFrom => 'Dalle';

  @override
  String get quietHoursUntil => 'Alle';

  @override
  String get notificationShow => 'Mostra';

  @override
  String startNowUntil(String end) {
    return 'Inizia ora, conveniente fino alle $end';
  }

  @override
  String get cheapestStillToCome => 'Più economico da qui in poi';

  @override
  String get pricesIncludeTax =>
      'I prezzi mostrati sono comprensivi di imposte.';

  @override
  String get compareTaxNote =>
      'Le tariffe sono comprensive di imposte. Il mercato all\'ingrosso è al netto delle imposte.';

  @override
  String sameAsSourceToday(String source) {
    return 'Oggi, gli stessi prezzi di $source';
  }
}

/// The translations for Italian, as used in Italy (`it_IT`).
class AppLocalizationsItIt extends AppLocalizationsIt {
  AppLocalizationsItIt() : super('it_IT');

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
    return '$cost $currency (IVA incl.)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (IVA escl.)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'dalle $fromString alle $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Impostazioni';

  @override
  String get openSourceLicenses => 'Licenze open source';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Tutti i diritti riservati.';

  @override
  String get detailBrief =>
      'PowerBill è uno strumento potente per gestire e analizzare i tuoi consumi energetici. Offre una visione dettagliata delle tue abitudini di consumo e ti aiuta a prendere decisioni consapevoli.';

  @override
  String get language => 'Lingua';

  @override
  String get ukrainian => 'Ucraina';

  @override
  String get polish => 'Polonia';

  @override
  String get unitedKingdom => 'Regno Unito';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalano';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Basco';

  @override
  String get galician => 'Galiziano';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italia';

  @override
  String get spain => 'Spagna';

  @override
  String get germany => 'Germania';

  @override
  String get france => 'Francia';

  @override
  String get portugal => 'Portogallo';

  @override
  String get russia => 'Russia';

  @override
  String get japan => 'Giappone';

  @override
  String get china => 'Cina';

  @override
  String get korea => 'Corea';

  @override
  String get india => 'India';

  @override
  String get brazil => 'Brasile';

  @override
  String get mexico => 'Messico';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Cile';

  @override
  String get colombia => 'Colombia';

  @override
  String get peru => 'Perù';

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
  String get jamaica => 'Giamaica';

  @override
  String get bahamas => 'Bahamas';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr e Tob';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Svezia';

  @override
  String get norway => 'Norvegia';

  @override
  String get denmark => 'Danimarca';

  @override
  String get finland => 'Finlandia';

  @override
  String get iceland => 'Islanda';

  @override
  String get turkey => 'Turchia';

  @override
  String get belgium => 'Belgio';

  @override
  String get switzerland => 'Svizzera';

  @override
  String get poland => 'Polonia';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thailandia';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'Corea del Sud';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Paesi Bassi';

  @override
  String get changeLanguage => 'Cambia lingua';

  @override
  String get selectLanguage => 'Seleziona la lingua';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Cambia tema';

  @override
  String get selectTheme => 'Seleziona il tema';

  @override
  String get font => 'Carattere';

  @override
  String get changeFont => 'Cambia carattere';

  @override
  String get selectFont => 'Seleziona il carattere';

  @override
  String get colorBlindness => 'Visione dei colori';

  @override
  String get selectColorBlindness => 'Seleziona la modalità daltonismo';

  @override
  String get changeColorBlindness => 'Cambia la modalità daltonismo';

  @override
  String get color => 'Colore';

  @override
  String get changeColor => 'Cambia colore';

  @override
  String get selectColor => 'Seleziona il colore';

  @override
  String get none => 'Nessuna';

  @override
  String get protanopia => 'Protanopia';

  @override
  String get deuteranopia => 'Deuteranopia';

  @override
  String get tritanopia => 'Tritanopia';

  @override
  String get achromatopsia => 'Acromatopsia';

  @override
  String get achromatomaly => 'Acromatomalia';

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
      'Non è stato possibile raggiungere le impostazioni delle notifiche. Riproveremo la prossima volta che apri questa schermata.';

  @override
  String get peakTime => 'Ora di punta';

  @override
  String get detailPeakTime => 'Il costo è superiore alla media.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Raccolta e uso dei dati';

  @override
  String get accept => 'Accetta';

  @override
  String get decline => 'Rifiuta';

  @override
  String get update => 'Aggiorna';

  @override
  String get dayPrices => 'I prezzi della giornata';

  @override
  String get chronologicalPrice => 'Prezzo per ora';

  @override
  String get history => 'Cronologia';

  @override
  String get historySubtitle =>
      'Sfoglia i giorni passati. Tocca un giorno per vedere il dettaglio.';

  @override
  String get monthAverage => 'Media del mese';

  @override
  String get cheapestDay => 'Giorno più economico';

  @override
  String get dearestDay => 'Giorno più caro';

  @override
  String get noHistoryForMonth => 'Nessun prezzo pubblicato per questo mese.';

  @override
  String get previousMonth => 'Mese precedente';

  @override
  String get nextMonth => 'Mese successivo';

  @override
  String get todayBadge => 'Oggi';

  @override
  String get cheaperLegend => 'Più economico';

  @override
  String get dearerLegend => 'Più caro';

  @override
  String get bestHours => 'Ore migliori';

  @override
  String get bestHoursSubtitle => 'Il momento più economico per usarlo';

  @override
  String get compareSources => 'Confronta';

  @override
  String get compareSourcesSubtitle =>
      'Tariffa regolata e mercato all\'ingrosso';

  @override
  String get washingMachine => 'Lavatrice';

  @override
  String get dishwasher => 'Lavastoviglie';

  @override
  String get tumbleDryer => 'Asciugatrice';

  @override
  String get waterHeater => 'Scaldabagno';

  @override
  String get electricCar => 'Auto elettrica';

  @override
  String recommendedSlot(String start) {
    return 'Inizia alle $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'dalle $start alle $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Circa $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Stima, ipotizzando circa $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Risparmi circa $amount € rispetto alla fascia più cara';
  }

  @override
  String get otherGoodSlots => 'Altri momenti buoni';

  @override
  String get tomorrowBadge => 'Domani';

  @override
  String get paidToUse => 'In questa fascia il prezzo scende sotto zero';

  @override
  String get noWindowAvailable =>
      'Non restano abbastanza ore pubblicate oggi per questo carico. Prova un ciclo più breve o riprova quando arrivano i prezzi di domani.';

  @override
  String get noPricesYet =>
      'Nessun prezzo in memoria. Riconnettiti e aggiorna.';

  @override
  String get averagePriceLabel => 'Media';

  @override
  String get cheapestLabel => 'Più economico';

  @override
  String get dearestLabel => 'Più caro';

  @override
  String intervalsPublished(int count) {
    return '$count intervalli';
  }

  @override
  String get regulatedTariff => 'Regolata';

  @override
  String get wholesaleMarket => 'All\'ingrosso';

  @override
  String get defaultSourceBadge => 'Predefinita';

  @override
  String get noDataPublished => 'Nessun dato pubblicato per questo giorno';

  @override
  String get compareExplainer =>
      'La tariffa regolata (PVPC) è quella che paga la maggior parte delle case. Il mercato all\'ingrosso è quanto ricevono i produttori: oscilla di più e può scendere sotto zero quando il solare produce molto.';

  @override
  String get retry => 'Riprova';

  @override
  String get badRequest => 'Richiesta non valida.';

  @override
  String get somethingWentWrong =>
      'Impossibile raggiungere il servizio prezzi.';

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
  String get light => 'Chiaro';

  @override
  String get dark => 'Scuro';

  @override
  String get system => 'Sistema';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Rende opaline le barre, così si intravede ciò che sta dietro. Torna opaco con Riduci trasparenza o Aumenta contrasto.';

  @override
  String get bandCheap => 'Basso';

  @override
  String get bandAverage => 'Medio';

  @override
  String get bandAbove => 'Alto';

  @override
  String get bandTop => 'Picco';

  @override
  String get widgetNoData => 'Ancora nessun prezzo';

  @override
  String get sectionAppearance => 'Aspetto';

  @override
  String get sectionNotifications => 'Notifiche';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get sectionAbout => 'Informazioni';

  @override
  String get nowLabel => 'Ora';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get privacyPolicyUnavailable =>
      'Non è stato possibile caricare l\'informativa sulla privacy. Controlla la connessione e riprova.';

  @override
  String get analyticsTitle => 'Vuoi aiutarci a migliorare PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill non ha account. Non raccogliamo mai il tuo nome, la tua email o la tua posizione.';

  @override
  String get analyticsWhat =>
      'Se acconsenti, contiamo quali schermate vengono aperte e quanto spesso, collegandolo a un identificatore casuale di questa installazione, mai a te.';

  @override
  String get analyticsCrashes =>
      'Se acconsenti, un arresto anomalo invia anche un rapporto con la versione dell\'app, la lingua e la serie di prezzi, così possiamo correggerlo.';

  @override
  String get analyticsWhy =>
      'Ci dice quali parti dell\'app vale la pena migliorare. Nulla di ciò che fai qui viene condiviso o venduto, e puoi cambiare idea in qualsiasi momento nelle Impostazioni.';

  @override
  String get analyticsAllow => 'Consenti';

  @override
  String get analyticsDecline => 'No, grazie';

  @override
  String get termsOfService => 'Termini di servizio';

  @override
  String get addWidget => 'Widget nella schermata Home';

  @override
  String get addWidgetAction => 'Aggiungi';

  @override
  String get addWidgetIosSteps =>
      'iOS non permette a un\'app di aggiungere da sola il proprio widget. Tieni premuta la schermata Home, tocca Modifica, poi Aggiungi widget e scegli PowerBill.';

  @override
  String get gotIt => 'Ho capito';

  @override
  String get sectionSupport => 'Assistenza';

  @override
  String get rateApp => 'Valuta PowerBill';

  @override
  String get reportProblem => 'Segnala un problema';

  @override
  String get reportEmailSubject => 'PowerBill: segnalazione di un problema';

  @override
  String get reportEmailBody =>
      'Descrivi cosa è successo e cosa ti aspettavi invece.\n\n---\nLe righe qui sotto servono a identificare la build. Per favore non rimuoverle.\n';

  @override
  String get reportEmailUnavailable =>
      'Su questo dispositivo non è configurata nessuna app di posta.';

  @override
  String get discoverTitle => 'Cosa fa PowerBill';

  @override
  String get discoverSubtitle =>
      'Tutto ciò che l\'app sa fare, in un unico posto.';

  @override
  String get discoverEntry => 'Funzioni';

  @override
  String get discoverNowDetail =>
      'Il prezzo in questo momento, e se per oggi è basso, medio o alto.';

  @override
  String get discoverForecastDetail =>
      'Ogni ora della giornata in un grafico, con l\'elenco completo sotto.';

  @override
  String get discoverBestHoursDetail =>
      'La fascia più economica per lavatrice, lavastoviglie o asciugatrice, e quanto fa risparmiare.';

  @override
  String get discoverCompareDetail =>
      'La tariffa regolata e il mercato all\'ingrosso, affiancati.';

  @override
  String get discoverHistoryDetail =>
      'Giorni e mesi passati, per vedere come si colloca oggi.';

  @override
  String get discoverNotificationsDetail =>
      'Avvisi quando inizia l\'ora più economica, quando inizia la fascia migliore per un ciclo lungo o prima che il prezzo salga nettamente.';

  @override
  String get discoverWidgetDetail =>
      'Il prezzo di oggi nella schermata Home, senza aprire l\'app.';

  @override
  String get discoverColorVisionDetail =>
      'Ricolora le fasce di prezzo per otto tipi di visione dei colori, e non affida mai il significato al solo colore.';

  @override
  String get discoverGlassDetail =>
      'Barre opaline che lasciano intravedere i prezzi, su iOS.';

  @override
  String get discoverHapticsDetail =>
      'Tieni premuto il prezzo per sentire la fascia di oggi battuta in codice Morse.';

  @override
  String get bandHapticHint => 'Tieni premuto per sentire la fascia';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band in Morse è $morse';
  }

  @override
  String get bandCheapLetter => 'B';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'A';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Prezzo attuale $price, $band per oggi';
  }

  @override
  String get a11yBandCheap => 'basso';

  @override
  String get a11yBandAverage => 'nella media';

  @override
  String get a11yBandAbove => 'sopra la media';

  @override
  String get a11yChart =>
      'Grafico dei prezzi di oggi ora per ora. Scorri l\'elenco qui sotto per le singole ore.';

  @override
  String get a11yRefresh => 'Ricarica i prezzi di oggi';

  @override
  String get bandHapticTitle => 'Senti il prezzo';

  @override
  String get bandTopLetter => 'P';

  @override
  String get a11yBandTop => 'il più caro della giornata';

  @override
  String get romania => 'Romania';

  @override
  String get saudiArabia => 'Arabia Saudita';

  @override
  String costRenderedWithTax(String price) {
    return '$price (IVA incl.)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (IVA escl.)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (IVA incl.)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (IVA escl.)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Oggi da $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Ora, $period';
  }

  @override
  String get pricesExcludeTax =>
      'I prezzi mostrati sono al netto delle imposte.';

  @override
  String get hapticTitle => 'Sentire il prezzo?';

  @override
  String get hapticWhat =>
      'Tieni premuto il prezzo nella schermata principale e PowerBill batte il livello di oggi in codice Morse: una sola lettera, meno di un secondo.';

  @override
  String get hapticWhy =>
      'Il livello è altrimenti affidato a un colore, una parola e una barra: tutto richiede gli occhi. Questa è la stessa informazione al tatto, verificabile sulla porta di casa.';

  @override
  String get hapticEnable => 'Attiva';

  @override
  String get hapticSkip => 'Non ora';

  @override
  String get hapticSetting => 'Segnale aptico del prezzo';

  @override
  String get alertCheapestHourTitle => 'Ora più economica';

  @override
  String get alertCheapestHourBody =>
      'Inizia ora l\'ora più economica della giornata.';

  @override
  String get alertCheapestWindowTitle => 'Fascia migliore';

  @override
  String get alertCheapestWindowBody =>
      'Inizia ora la fascia migliore per lavatrice o asciugatrice.';

  @override
  String get alertPriceSpikeTitle => 'Il prezzo sta per salire';

  @override
  String get alertPriceSpikeBody =>
      'Il prezzo sale nettamente nella prossima ora.';

  @override
  String get alertBelowThresholdTitle => 'Sotto il tuo prezzo';

  @override
  String get alertBelowThresholdBody =>
      'Il prezzo è sceso alla cifra che hai impostato.';

  @override
  String get alertThresholdDecrease => 'Abbassa il prezzo';

  @override
  String get alertThresholdIncrease => 'Alza il prezzo';

  @override
  String get applianceAdd => 'Aggiungi';

  @override
  String get applianceNewTitle => 'Aggiungi un elettrodomestico';

  @override
  String get applianceNameLabel => 'Nome';

  @override
  String get applianceWattsLabel => 'Watt';

  @override
  String applianceWattsRange(String min, String max) {
    return 'Da $min a $max W';
  }

  @override
  String get applianceRunLabel => 'Quanto dura';

  @override
  String get applianceSave => 'Salva';

  @override
  String get widgetCheapestToday => 'Il più economico oggi';

  @override
  String get countdownStart => 'Segui sulla schermata di blocco';

  @override
  String get countdownStop => 'Smetti di seguire';

  @override
  String get countdownWaiting => 'Ore economiche in arrivo';

  @override
  String get countdownRunning => 'Ore economiche adesso';

  @override
  String get ranIt => 'L\'ho avviato';

  @override
  String get ranItDone => 'Registrato';

  @override
  String get thisMonthTitle => 'Questo mese';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avvii registrati',
      one: '$count avvio registrato',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Sono costati $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € in meno delle ore peggiori';
  }

  @override
  String get thisMonthBasis =>
      'Rispetto alla fascia più cara di pari durata, ogni giorno';

  @override
  String get yourTariffTitle => 'La tua tariffa';

  @override
  String get yourTariffInvite =>
      'Dicci quanto paghi e lo confronteremo con il PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Non ci sono ancora giorni sufficienti per confrontare.';

  @override
  String get yourTariffAdd => 'Aggiungi la mia tariffa';

  @override
  String get yourTariffEdit => 'Modifica';

  @override
  String yourTariffDearer(String gap) {
    return 'La tua costa $gap €/kWh in più';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'La tua costa $gap €/kWh in meno';
  }

  @override
  String get yourTariffLevel => 'Sono alla pari';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'La tua $mine, PVPC $market, per kWh senza imposte';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Su $days giorni, ipotizzando lo stesso consumo ogni ora';
  }

  @override
  String get yourTariffSheetTitle => 'Quanto paghi';

  @override
  String get yourTariffBanded => 'Tre prezzi per fascia';

  @override
  String get yourTariffBandedHint => 'Per un contratto 2.0TD';

  @override
  String get yourTariffFlat => 'Prezzo per kWh';

  @override
  String get yourTariffPunta => 'Punta';

  @override
  String get yourTariffLlano => 'Intermedia (llano)';

  @override
  String get yourTariffValle => 'Fuori punta (valle)';

  @override
  String get yourTariffBeforeTax => 'Senza imposte';

  @override
  String get yourTariffForget => 'Dimentica la mia tariffa';

  @override
  String get chargeTitle => 'Ricaricare l\'auto';

  @override
  String get chargeOpen => 'Pianifica una ricarica';

  @override
  String get chargeSubtitle =>
      'Le ore più economiche prima della tua scadenza, anche se non consecutive.';

  @override
  String get chargeTarget => 'Energia necessaria (kWh)';

  @override
  String get chargePower => 'Potenza del caricatore (kW)';

  @override
  String get chargeReadyBy => 'Pronto per le';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Fornisce $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit in media';
  }

  @override
  String chargeShort(String energy) {
    return 'Mancano $energy kWh entro allora';
  }

  @override
  String get sectionPrices => 'Prezzi';

  @override
  String get seriesLabel => 'Serie PVPC';

  @override
  String get seriesMainland => 'Penisola, Canarie e Baleari';

  @override
  String get seriesMainlandHint => 'Un solo prezzo pubblicato per tutte e tre';

  @override
  String get seriesCeutaHint => 'Ha un prezzo pubblicato proprio';

  @override
  String get generationTitle => 'La rete oggi';

  @override
  String generationRenewable(String share) {
    return '$share rinnovabile';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily =>
      'Per l\'intera giornata. I dati orari non vengono pubblicati.';

  @override
  String get sharePlan => 'Condividi il piano';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: dalle $from alle $to, circa $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'L\'ora più economica di domani';

  @override
  String get alertTomorrowHint => 'La sera in cui vengono pubblicati';

  @override
  String get digestTitle => 'La tua settimana';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avvii, $cost €.',
      one: '$count avvio, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days giorni di fila.';
  }

  @override
  String get digestSwitch => 'Riepilogo settimanale';

  @override
  String get digestHint => 'La domenica sera, cosa hai avviato';

  @override
  String get updateTitle => 'È disponibile una nuova versione';

  @override
  String get updateBody =>
      'Questa versione non è più la più recente. Aggiornando ottieni le ultime correzioni e migliorie.';

  @override
  String updateVersion(String version) {
    return 'Versione $version';
  }

  @override
  String get updateNow => 'Aggiorna';

  @override
  String get updateLater => 'Più tardi';

  @override
  String get tomorrowAverageLabel => 'Domani, in media';

  @override
  String tomorrowPendingValue(String time) {
    return 'Dopo le $time';
  }

  @override
  String get tomorrowPendingDetail => 'Quando escono i prezzi del giorno dopo';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% in meno di oggi';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% in più di oggi';
  }

  @override
  String get tomorrowLevel => 'Più o meno come oggi';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Più economico: $period';
  }

  @override
  String get windowCostLabel => 'Costa circa';

  @override
  String get windowSavingLabel => 'Risparmi circa';

  @override
  String get windowSavingDetail => 'rispetto alla fascia più cara';

  @override
  String get quietHoursTitle => 'Ore di silenzio';

  @override
  String get quietHoursHint =>
      'Gli avvisi arrivano comunque, senza suono né vibrazione';

  @override
  String get quietHoursFrom => 'Dalle';

  @override
  String get quietHoursUntil => 'Alle';

  @override
  String get notificationShow => 'Mostra';

  @override
  String startNowUntil(String end) {
    return 'Inizia ora, conveniente fino alle $end';
  }

  @override
  String get cheapestStillToCome => 'Più economico da qui in poi';

  @override
  String get pricesIncludeTax =>
      'I prezzi mostrati sono comprensivi di imposte.';

  @override
  String get compareTaxNote =>
      'Le tariffe sono comprensive di imposte. Il mercato all\'ingrosso è al netto delle imposte.';

  @override
  String sameAsSourceToday(String source) {
    return 'Oggi, gli stessi prezzi di $source';
  }
}
