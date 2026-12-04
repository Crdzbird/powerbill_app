// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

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
    return '$cost $currency (sem IVA)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'das $fromString às $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Definições';

  @override
  String get openSourceLicenses => 'Licenças de código aberto';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Todos os direitos reservados.';

  @override
  String get detailBrief =>
      'O PowerBill é uma ferramenta poderosa para gerir e analisar o seu consumo de energia. Dá-lhe uma visão detalhada dos seus hábitos de consumo e ajuda-o a tomar decisões informadas.';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucrânia';

  @override
  String get polish => 'Polónia';

  @override
  String get unitedKingdom => 'Reino Unido';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalão';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Basco';

  @override
  String get galician => 'Galego';

  @override
  String get usa => 'EUA';

  @override
  String get italy => 'Itália';

  @override
  String get spain => 'Espanha';

  @override
  String get germany => 'Alemanha';

  @override
  String get france => 'França';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rússia';

  @override
  String get japan => 'Japão';

  @override
  String get china => 'China';

  @override
  String get korea => 'Coreia';

  @override
  String get india => 'Índia';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'México';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Colômbia';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Venezuela';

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
  String get panama => 'Panamá';

  @override
  String get nicaragua => 'Nicarágua';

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
  String get bahamas => 'Baamas';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. e Tob.';

  @override
  String get guyana => 'Guiana';

  @override
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Suécia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlândia';

  @override
  String get iceland => 'Islândia';

  @override
  String get turkey => 'Turquia';

  @override
  String get belgium => 'Bélgica';

  @override
  String get switzerland => 'Suíça';

  @override
  String get poland => 'Polónia';

  @override
  String get canada => 'Canadá';

  @override
  String get thailand => 'Tailândia';

  @override
  String get vietnam => 'Vietname';

  @override
  String get southKorea => 'Coreia do Sul';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonésia';

  @override
  String get netherlands => 'Países Baixos';

  @override
  String get changeLanguage => 'Mudar de idioma';

  @override
  String get selectLanguage => 'Escolher idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Mudar de tema';

  @override
  String get selectTheme => 'Escolher tema';

  @override
  String get font => 'Tipo de letra';

  @override
  String get changeFont => 'Mudar tipo de letra';

  @override
  String get selectFont => 'Escolher tipo de letra';

  @override
  String get colorBlindness => 'Visão das cores';

  @override
  String get selectColorBlindness => 'Escolher modo de visão das cores';

  @override
  String get changeColorBlindness => 'Mudar modo de visão das cores';

  @override
  String get color => 'Cor';

  @override
  String get changeColor => 'Mudar cor';

  @override
  String get selectColor => 'Escolher cor';

  @override
  String get none => 'Nenhum';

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
      'Não foi possível aceder às definições de notificações. Voltaremos a tentar da próxima vez que abrir este ecrã.';

  @override
  String get peakTime => 'Hora de ponta';

  @override
  String get detailPeakTime => 'O custo é superior ao custo médio.';

  @override
  String get gdpr => 'RGPD';

  @override
  String get dataCollection => 'Recolha e utilização de dados';

  @override
  String get accept => 'Aceitar';

  @override
  String get decline => 'Recusar';

  @override
  String get update => 'Atualizar';

  @override
  String get dayPrices => 'Os preços do dia';

  @override
  String get chronologicalPrice => 'Preço cronológico';

  @override
  String get history => 'Histórico';

  @override
  String get historySubtitle =>
      'Consulte dias anteriores. Toque num para ver o detalhe completo.';

  @override
  String get monthAverage => 'Média do mês';

  @override
  String get cheapestDay => 'Dia mais barato';

  @override
  String get dearestDay => 'Dia mais caro';

  @override
  String get noHistoryForMonth => 'Não há preços publicados para este mês.';

  @override
  String get previousMonth => 'Mês anterior';

  @override
  String get nextMonth => 'Mês seguinte';

  @override
  String get todayBadge => 'Hoje';

  @override
  String get cheaperLegend => 'Mais barato';

  @override
  String get dearerLegend => 'Mais caro';

  @override
  String get bestHours => 'Melhores horas';

  @override
  String get bestHoursSubtitle => 'A altura mais barata para o ligar';

  @override
  String get compareSources => 'Comparar';

  @override
  String get compareSourcesSubtitle => 'Tarifa regulada vs mercado grossista';

  @override
  String get washingMachine => 'Máquina de lavar roupa';

  @override
  String get dishwasher => 'Máquina de lavar loiça';

  @override
  String get tumbleDryer => 'Máquina de secar';

  @override
  String get waterHeater => 'Termoacumulador';

  @override
  String get electricCar => 'Carro elétrico';

  @override
  String recommendedSlot(String start) {
    return 'Comece às $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start às $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Cerca de $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimativa, assumindo cerca de $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Poupa cerca de $amount € face ao período mais caro';
  }

  @override
  String get otherGoodSlots => 'Outras boas alturas';

  @override
  String get tomorrowBadge => 'Amanhã';

  @override
  String get paidToUse => 'O preço fica negativo neste período';

  @override
  String get noWindowAvailable =>
      'Já não restam horas publicadas suficientes hoje para isto. Experimente uma carga mais curta ou volte quando chegarem os preços de amanhã.';

  @override
  String get noPricesYet =>
      'Ainda não há preços guardados. Volte a ligar-se e atualize.';

  @override
  String get averagePriceLabel => 'Média';

  @override
  String get cheapestLabel => 'Mais barato';

  @override
  String get dearestLabel => 'Mais caro';

  @override
  String intervalsPublished(int count) {
    return '$count intervalos';
  }

  @override
  String get regulatedTariff => 'Regulada';

  @override
  String get wholesaleMarket => 'Grossista';

  @override
  String get defaultSourceBadge => 'Predefinida';

  @override
  String get noDataPublished => 'Nada publicado para este dia';

  @override
  String get compareExplainer =>
      'A tarifa regulada (PVPC) é a que a maioria das casas paga. O mercado grossista é o que os produtores recebem. Oscila mais e pode ficar abaixo de zero quando a produção solar é alta.';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get badRequest => 'Esse pedido não era válido.';

  @override
  String get somethingWentWrong =>
      'Não foi possível contactar o serviço de preços.';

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
      'Torna as barras foscas para que se veja o que está por trás. Volta ao sólido com Reduzir transparência ou Aumentar contraste.';

  @override
  String get bandCheap => 'Baixo';

  @override
  String get bandAverage => 'Médio';

  @override
  String get bandAbove => 'Alto';

  @override
  String get bandTop => 'Pico';

  @override
  String get widgetNoData => 'Ainda sem preços';

  @override
  String get sectionAppearance => 'Aspeto';

  @override
  String get sectionNotifications => 'Notificações';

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
      'Não foi possível carregar a política de privacidade. Verifique a ligação e tente novamente.';

  @override
  String get analyticsTitle => 'Ajudar a melhorar o PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'O PowerBill não tem contas. Nunca recolhemos o seu nome, email ou localização.';

  @override
  String get analyticsWhat =>
      'Se permitir, contamos que ecrãs são abertos e com que frequência, associados a um identificador aleatório desta instalação, nunca a si.';

  @override
  String get analyticsCrashes =>
      'Se permitir, uma falha da app também envia um relatório com a versão da app, o idioma e a série de preços, para a podermos corrigir.';

  @override
  String get analyticsWhy =>
      'Diz-nos que partes da app vale a pena melhorar. Nada do que faz aqui é partilhado ou vendido, e pode mudar de ideias nas Definições a qualquer momento.';

  @override
  String get analyticsAllow => 'Permitir';

  @override
  String get analyticsDecline => 'Não, obrigado';

  @override
  String get termsOfService => 'Termos de serviço';

  @override
  String get addWidget => 'Widget do ecrã principal';

  @override
  String get addWidgetAction => 'Adicionar';

  @override
  String get addWidgetIosSteps =>
      'O iOS não deixa uma app adicionar o seu próprio widget. Mantenha premido o ecrã principal, toque em Editar, depois em Adicionar widget, e escolha o PowerBill.';

  @override
  String get gotIt => 'Percebi';

  @override
  String get sectionSupport => 'Suporte';

  @override
  String get rateApp => 'Avaliar o PowerBill';

  @override
  String get reportProblem => 'Comunicar um problema';

  @override
  String get reportEmailSubject => 'PowerBill: comunicação de problema';

  @override
  String get reportEmailBody =>
      'Descreva o que aconteceu e o que esperava que acontecesse.\n\n---\nAs linhas abaixo ajudam a identificar a versão. Mantenha-as, por favor.\n';

  @override
  String get reportEmailUnavailable =>
      'Não há nenhuma app de email configurada neste dispositivo.';

  @override
  String get discoverTitle => 'O que o PowerBill faz';

  @override
  String get discoverSubtitle => 'Tudo o que a app faz, num só sítio.';

  @override
  String get discoverEntry => 'Funcionalidades';

  @override
  String get discoverNowDetail =>
      'O preço neste momento, e se é barato, médio ou caro para hoje.';

  @override
  String get discoverForecastDetail =>
      'Cada hora do dia num gráfico, com a lista completa por baixo.';

  @override
  String get discoverBestHoursDetail =>
      'O período mais barato para ligar a máquina de lavar roupa, a de loiça ou a de secar, e quanto poupa.';

  @override
  String get discoverCompareDetail =>
      'A tarifa regulada frente ao mercado grossista, lado a lado.';

  @override
  String get discoverHistoryDetail =>
      'Dias e meses anteriores, para ver como hoje se compara.';

  @override
  String get discoverNotificationsDetail =>
      'Seja avisado quando começa a hora mais barata, quando começa o melhor bloco para uma carga longa, ou antes de o preço subir muito.';

  @override
  String get discoverWidgetDetail =>
      'O preço de hoje no ecrã principal, sem abrir a app.';

  @override
  String get discoverColorVisionDetail =>
      'Recolore as faixas de preço para oito tipos de visão das cores, e nunca deixa só a cor transmitir o significado.';

  @override
  String get discoverGlassDetail =>
      'Barras foscas que deixam ver os preços, no iOS.';

  @override
  String get discoverHapticsDetail =>
      'Mantenha premido o preço para sentir a faixa de hoje em Morse.';

  @override
  String get bandHapticHint => 'Mantenha premido para sentir a faixa';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band é $morse em Morse';
  }

  @override
  String get bandCheapLetter => 'B';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'A';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Preço atual $price, $band para hoje';
  }

  @override
  String get a11yBandCheap => 'barato';

  @override
  String get a11yBandAverage => 'médio';

  @override
  String get a11yBandAbove => 'acima da média';

  @override
  String get a11yChart =>
      'Gráfico dos preços de hoje por hora. Percorra a lista abaixo para cada hora.';

  @override
  String get a11yRefresh => 'Recarregar os preços de hoje';

  @override
  String get bandHapticTitle => 'Sentir o preço';

  @override
  String get bandTopLetter => 'P';

  @override
  String get a11yBandTop => 'o mais caro do dia';

  @override
  String get romania => 'Roménia';

  @override
  String get saudiArabia => 'Arábia Saudita';

  @override
  String costRenderedWithTax(String price) {
    return '$price (IVA incl.)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (sem IVA)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (IVA incl.)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (sem IVA)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Hoje vai de $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Agora, $period';
  }

  @override
  String get pricesExcludeTax => 'Os preços apresentados não incluem impostos.';

  @override
  String get hapticTitle => 'Sentir o preço?';

  @override
  String get hapticWhat =>
      'Mantenha premido o preço no painel e o PowerBill marca o nível de hoje em Morse: uma só letra curta, em menos de um segundo.';

  @override
  String get hapticWhy =>
      'De outra forma o nível é dado por uma cor, uma palavra e uma barra, e tudo isso pede os olhos. Isto é a mesma informação pelo toque, para confirmar a caminho da porta.';

  @override
  String get hapticEnable => 'Ativar';

  @override
  String get hapticSkip => 'Agora não';

  @override
  String get hapticSetting => 'Sinal háptico do preço';

  @override
  String get alertCheapestHourTitle => 'Hora mais barata';

  @override
  String get alertCheapestHourBody => 'A hora mais barata do dia começa agora.';

  @override
  String get alertCheapestWindowTitle => 'Período mais barato';

  @override
  String get alertCheapestWindowBody =>
      'O melhor bloco para a máquina de lavar ou de secar começa agora.';

  @override
  String get alertPriceSpikeTitle => 'O preço vai subir';

  @override
  String get alertPriceSpikeBody => 'O preço sobe muito na próxima hora.';

  @override
  String get alertBelowThresholdTitle => 'Abaixo do seu preço';

  @override
  String get alertBelowThresholdBody =>
      'O preço desceu até ao valor que definiu.';

  @override
  String get alertThresholdDecrease => 'Baixar o preço';

  @override
  String get alertThresholdIncrease => 'Subir o preço';

  @override
  String get applianceAdd => 'Adicionar';

  @override
  String get applianceNewTitle => 'Adicionar um eletrodoméstico';

  @override
  String get applianceNameLabel => 'Nome';

  @override
  String get applianceWattsLabel => 'Watts';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min a $max W';
  }

  @override
  String get applianceRunLabel => 'Quanto tempo funciona';

  @override
  String get applianceSave => 'Guardar';

  @override
  String get widgetCheapestToday => 'O mais barato hoje';

  @override
  String get countdownStart => 'Acompanhar no ecrã bloqueado';

  @override
  String get countdownStop => 'Deixar de acompanhar';

  @override
  String get countdownWaiting => 'Aí vêm horas baratas';

  @override
  String get countdownRunning => 'Horas baratas agora';

  @override
  String get ranIt => 'Liguei';

  @override
  String get ranItDone => 'Registado';

  @override
  String get thisMonthTitle => 'Este mês';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count utilizações registadas',
      one: '$count utilização registada',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Custaram $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € a menos do que nas piores horas';
  }

  @override
  String get thisMonthBasis =>
      'Face ao período mais caro com a mesma duração, em cada dia';

  @override
  String get yourTariffTitle => 'A sua tarifa';

  @override
  String get yourTariffInvite =>
      'Diga à app quanto paga e ela compara com o PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Ainda não há dias guardados suficientes para comparar.';

  @override
  String get yourTariffAdd => 'Adicionar a minha tarifa';

  @override
  String get yourTariffEdit => 'Editar';

  @override
  String yourTariffDearer(String gap) {
    return 'A sua custa mais $gap €/kWh';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'A sua custa menos $gap €/kWh';
  }

  @override
  String get yourTariffLevel => 'As duas estão iguais';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'A sua $mine, PVPC $market, por kWh sem impostos';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Em $days dias, assumindo o mesmo consumo a cada hora';
  }

  @override
  String get yourTariffSheetTitle => 'O que paga';

  @override
  String get yourTariffBanded => 'Três preços por período';

  @override
  String get yourTariffBandedHint => 'Para um contrato 2.0TD';

  @override
  String get yourTariffFlat => 'Preço por kWh';

  @override
  String get yourTariffPunta => 'Ponta (punta)';

  @override
  String get yourTariffLlano => 'Cheia (llano)';

  @override
  String get yourTariffValle => 'Vazio (valle)';

  @override
  String get yourTariffBeforeTax => 'Sem impostos';

  @override
  String get yourTariffForget => 'Esquecer a minha tarifa';

  @override
  String get chargeTitle => 'Carregar o carro';

  @override
  String get chargeOpen => 'Planear um carregamento';

  @override
  String get chargeSubtitle =>
      'As horas mais baratas antes do seu prazo, mesmo que não sejam seguidas.';

  @override
  String get chargeTarget => 'Energia necessária (kWh)';

  @override
  String get chargePower => 'Potência do carregador (kW)';

  @override
  String get chargeReadyBy => 'Pronto até';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Fornece $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit em média';
  }

  @override
  String chargeShort(String energy) {
    return 'Faltam $energy kWh até lá';
  }

  @override
  String get sectionPrices => 'Preços';

  @override
  String get seriesLabel => 'Série do PVPC';

  @override
  String get seriesMainland => 'Península, Canárias e Baleares';

  @override
  String get seriesMainlandHint => 'Um só preço publicado para as três';

  @override
  String get seriesCeutaHint => 'Tem o seu próprio preço publicado';

  @override
  String get generationTitle => 'A rede hoje';

  @override
  String generationRenewable(String share) {
    return '$share renovável';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams por kWh';
  }

  @override
  String get generationDaily =>
      'Para o dia inteiro. Não são publicados valores por hora.';

  @override
  String get sharePlan => 'Partilhar o plano';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: das $from às $to, cerca de $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'A hora mais barata de amanhã';

  @override
  String get alertTomorrowHint =>
      'Avisado ao fim do dia, quando o dia seguinte é publicado';

  @override
  String get digestTitle => 'A sua semana';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count utilizações, $cost €.',
      one: '$count utilização, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days dias seguidos.';
  }

  @override
  String get digestSwitch => 'Resumo semanal';

  @override
  String get digestHint => 'Um olhar ao domingo à noite sobre o que ligou';

  @override
  String get updateTitle => 'Há uma nova versão disponível';

  @override
  String get updateBody =>
      'Esta versão já não é a mais recente. Atualizar traz as últimas correções.';

  @override
  String updateVersion(String version) {
    return 'Versão $version';
  }

  @override
  String get updateNow => 'Atualizar';

  @override
  String get updateLater => 'Mais tarde';

  @override
  String get tomorrowAverageLabel => 'Amanhã, em média';

  @override
  String tomorrowPendingValue(String time) {
    return 'Depois das $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Quando os preços do dia seguinte forem publicados';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% abaixo de hoje';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% acima de hoje';
  }

  @override
  String get tomorrowLevel => 'Mais ou menos como hoje';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Mais barato às $period';
  }

  @override
  String get windowCostLabel => 'Custa cerca de';

  @override
  String get windowSavingLabel => 'Poupa cerca de';

  @override
  String get windowSavingDetail => 'face ao período mais caro';

  @override
  String get quietHoursTitle => 'Horas de silêncio';

  @override
  String get quietHoursHint =>
      'Os alertas chegam na mesma, sem som nem vibração';

  @override
  String get quietHoursFrom => 'De';

  @override
  String get quietHoursUntil => 'Até';

  @override
  String get notificationShow => 'Ver';

  @override
  String startNowUntil(String end) {
    return 'Comece já, barato até às $end';
  }

  @override
  String get cheapestStillToCome => 'Mais barato do que falta';

  @override
  String get pricesIncludeTax => 'Os preços apresentados incluem impostos.';

  @override
  String get compareTaxNote =>
      'As tarifas incluem impostos. O mercado grossista é apresentado sem impostos.';

  @override
  String sameAsSourceToday(String source) {
    return 'Hoje, os mesmos preços que $source';
  }
}

/// The translations for Portuguese, as used in Portugal (`pt_PT`).
class AppLocalizationsPtPt extends AppLocalizationsPt {
  AppLocalizationsPtPt() : super('pt_PT');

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
    return '$cost $currency (sem IVA)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'das $fromString às $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Definições';

  @override
  String get openSourceLicenses => 'Licenças de código aberto';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Todos os direitos reservados.';

  @override
  String get detailBrief =>
      'O PowerBill é uma ferramenta poderosa para gerir e analisar o seu consumo de energia. Dá-lhe uma visão detalhada dos seus hábitos de consumo e ajuda-o a tomar decisões informadas.';

  @override
  String get language => 'Idioma';

  @override
  String get ukrainian => 'Ucrânia';

  @override
  String get polish => 'Polónia';

  @override
  String get unitedKingdom => 'Reino Unido';

  @override
  String get valencian => 'Valenciano';

  @override
  String get catalan => 'Catalão';

  @override
  String get asturian => 'Asturiano';

  @override
  String get basque => 'Basco';

  @override
  String get galician => 'Galego';

  @override
  String get usa => 'EUA';

  @override
  String get italy => 'Itália';

  @override
  String get spain => 'Espanha';

  @override
  String get germany => 'Alemanha';

  @override
  String get france => 'França';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Rússia';

  @override
  String get japan => 'Japão';

  @override
  String get china => 'China';

  @override
  String get korea => 'Coreia';

  @override
  String get india => 'Índia';

  @override
  String get brazil => 'Brasil';

  @override
  String get mexico => 'México';

  @override
  String get argentina => 'Argentina';

  @override
  String get chile => 'Chile';

  @override
  String get colombia => 'Colômbia';

  @override
  String get peru => 'Peru';

  @override
  String get venezuela => 'Venezuela';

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
  String get panama => 'Panamá';

  @override
  String get nicaragua => 'Nicarágua';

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
  String get bahamas => 'Baamas';

  @override
  String get barbados => 'Barbados';

  @override
  String get trinidadAndTobago => 'Tr. e Tob.';

  @override
  String get guyana => 'Guiana';

  @override
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Suécia';

  @override
  String get norway => 'Noruega';

  @override
  String get denmark => 'Dinamarca';

  @override
  String get finland => 'Finlândia';

  @override
  String get iceland => 'Islândia';

  @override
  String get turkey => 'Turquia';

  @override
  String get belgium => 'Bélgica';

  @override
  String get switzerland => 'Suíça';

  @override
  String get poland => 'Polónia';

  @override
  String get canada => 'Canadá';

  @override
  String get thailand => 'Tailândia';

  @override
  String get vietnam => 'Vietname';

  @override
  String get southKorea => 'Coreia do Sul';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonésia';

  @override
  String get netherlands => 'Países Baixos';

  @override
  String get changeLanguage => 'Mudar de idioma';

  @override
  String get selectLanguage => 'Escolher idioma';

  @override
  String get theme => 'Tema';

  @override
  String get changeTheme => 'Mudar de tema';

  @override
  String get selectTheme => 'Escolher tema';

  @override
  String get font => 'Tipo de letra';

  @override
  String get changeFont => 'Mudar tipo de letra';

  @override
  String get selectFont => 'Escolher tipo de letra';

  @override
  String get colorBlindness => 'Visão das cores';

  @override
  String get selectColorBlindness => 'Escolher modo de visão das cores';

  @override
  String get changeColorBlindness => 'Mudar modo de visão das cores';

  @override
  String get color => 'Cor';

  @override
  String get changeColor => 'Mudar cor';

  @override
  String get selectColor => 'Escolher cor';

  @override
  String get none => 'Nenhum';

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
      'Não foi possível aceder às definições de notificações. Voltaremos a tentar da próxima vez que abrir este ecrã.';

  @override
  String get peakTime => 'Hora de ponta';

  @override
  String get detailPeakTime => 'O custo é superior ao custo médio.';

  @override
  String get gdpr => 'RGPD';

  @override
  String get dataCollection => 'Recolha e utilização de dados';

  @override
  String get accept => 'Aceitar';

  @override
  String get decline => 'Recusar';

  @override
  String get update => 'Atualizar';

  @override
  String get dayPrices => 'Os preços do dia';

  @override
  String get chronologicalPrice => 'Preço cronológico';

  @override
  String get history => 'Histórico';

  @override
  String get historySubtitle =>
      'Consulte dias anteriores. Toque num para ver o detalhe completo.';

  @override
  String get monthAverage => 'Média do mês';

  @override
  String get cheapestDay => 'Dia mais barato';

  @override
  String get dearestDay => 'Dia mais caro';

  @override
  String get noHistoryForMonth => 'Não há preços publicados para este mês.';

  @override
  String get previousMonth => 'Mês anterior';

  @override
  String get nextMonth => 'Mês seguinte';

  @override
  String get todayBadge => 'Hoje';

  @override
  String get cheaperLegend => 'Mais barato';

  @override
  String get dearerLegend => 'Mais caro';

  @override
  String get bestHours => 'Melhores horas';

  @override
  String get bestHoursSubtitle => 'A altura mais barata para o ligar';

  @override
  String get compareSources => 'Comparar';

  @override
  String get compareSourcesSubtitle => 'Tarifa regulada vs mercado grossista';

  @override
  String get washingMachine => 'Máquina de lavar roupa';

  @override
  String get dishwasher => 'Máquina de lavar loiça';

  @override
  String get tumbleDryer => 'Máquina de secar';

  @override
  String get waterHeater => 'Termoacumulador';

  @override
  String get electricCar => 'Carro elétrico';

  @override
  String recommendedSlot(String start) {
    return 'Comece às $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start às $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Cerca de $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimativa, assumindo cerca de $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Poupa cerca de $amount € face ao período mais caro';
  }

  @override
  String get otherGoodSlots => 'Outras boas alturas';

  @override
  String get tomorrowBadge => 'Amanhã';

  @override
  String get paidToUse => 'O preço fica negativo neste período';

  @override
  String get noWindowAvailable =>
      'Já não restam horas publicadas suficientes hoje para isto. Experimente uma carga mais curta ou volte quando chegarem os preços de amanhã.';

  @override
  String get noPricesYet =>
      'Ainda não há preços guardados. Volte a ligar-se e atualize.';

  @override
  String get averagePriceLabel => 'Média';

  @override
  String get cheapestLabel => 'Mais barato';

  @override
  String get dearestLabel => 'Mais caro';

  @override
  String intervalsPublished(int count) {
    return '$count intervalos';
  }

  @override
  String get regulatedTariff => 'Regulada';

  @override
  String get wholesaleMarket => 'Grossista';

  @override
  String get defaultSourceBadge => 'Predefinida';

  @override
  String get noDataPublished => 'Nada publicado para este dia';

  @override
  String get compareExplainer =>
      'A tarifa regulada (PVPC) é a que a maioria das casas paga. O mercado grossista é o que os produtores recebem. Oscila mais e pode ficar abaixo de zero quando a produção solar é alta.';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get badRequest => 'Esse pedido não era válido.';

  @override
  String get somethingWentWrong =>
      'Não foi possível contactar o serviço de preços.';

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
      'Torna as barras foscas para que se veja o que está por trás. Volta ao sólido com Reduzir transparência ou Aumentar contraste.';

  @override
  String get bandCheap => 'Baixo';

  @override
  String get bandAverage => 'Médio';

  @override
  String get bandAbove => 'Alto';

  @override
  String get bandTop => 'Pico';

  @override
  String get widgetNoData => 'Ainda sem preços';

  @override
  String get sectionAppearance => 'Aspeto';

  @override
  String get sectionNotifications => 'Notificações';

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
      'Não foi possível carregar a política de privacidade. Verifique a ligação e tente novamente.';

  @override
  String get analyticsTitle => 'Ajudar a melhorar o PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'O PowerBill não tem contas. Nunca recolhemos o seu nome, email ou localização.';

  @override
  String get analyticsWhat =>
      'Se permitir, contamos que ecrãs são abertos e com que frequência, associados a um identificador aleatório desta instalação, nunca a si.';

  @override
  String get analyticsCrashes =>
      'Se permitir, uma falha da app também envia um relatório com a versão da app, o idioma e a série de preços, para a podermos corrigir.';

  @override
  String get analyticsWhy =>
      'Diz-nos que partes da app vale a pena melhorar. Nada do que faz aqui é partilhado ou vendido, e pode mudar de ideias nas Definições a qualquer momento.';

  @override
  String get analyticsAllow => 'Permitir';

  @override
  String get analyticsDecline => 'Não, obrigado';

  @override
  String get termsOfService => 'Termos de serviço';

  @override
  String get addWidget => 'Widget do ecrã principal';

  @override
  String get addWidgetAction => 'Adicionar';

  @override
  String get addWidgetIosSteps =>
      'O iOS não deixa uma app adicionar o seu próprio widget. Mantenha premido o ecrã principal, toque em Editar, depois em Adicionar widget, e escolha o PowerBill.';

  @override
  String get gotIt => 'Percebi';

  @override
  String get sectionSupport => 'Suporte';

  @override
  String get rateApp => 'Avaliar o PowerBill';

  @override
  String get reportProblem => 'Comunicar um problema';

  @override
  String get reportEmailSubject => 'PowerBill: comunicação de problema';

  @override
  String get reportEmailBody =>
      'Descreva o que aconteceu e o que esperava que acontecesse.\n\n---\nAs linhas abaixo ajudam a identificar a versão. Mantenha-as, por favor.\n';

  @override
  String get reportEmailUnavailable =>
      'Não há nenhuma app de email configurada neste dispositivo.';

  @override
  String get discoverTitle => 'O que o PowerBill faz';

  @override
  String get discoverSubtitle => 'Tudo o que a app faz, num só sítio.';

  @override
  String get discoverEntry => 'Funcionalidades';

  @override
  String get discoverNowDetail =>
      'O preço neste momento, e se é barato, médio ou caro para hoje.';

  @override
  String get discoverForecastDetail =>
      'Cada hora do dia num gráfico, com a lista completa por baixo.';

  @override
  String get discoverBestHoursDetail =>
      'O período mais barato para ligar a máquina de lavar roupa, a de loiça ou a de secar, e quanto poupa.';

  @override
  String get discoverCompareDetail =>
      'A tarifa regulada frente ao mercado grossista, lado a lado.';

  @override
  String get discoverHistoryDetail =>
      'Dias e meses anteriores, para ver como hoje se compara.';

  @override
  String get discoverNotificationsDetail =>
      'Seja avisado quando começa a hora mais barata, quando começa o melhor bloco para uma carga longa, ou antes de o preço subir muito.';

  @override
  String get discoverWidgetDetail =>
      'O preço de hoje no ecrã principal, sem abrir a app.';

  @override
  String get discoverColorVisionDetail =>
      'Recolore as faixas de preço para oito tipos de visão das cores, e nunca deixa só a cor transmitir o significado.';

  @override
  String get discoverGlassDetail =>
      'Barras foscas que deixam ver os preços, no iOS.';

  @override
  String get discoverHapticsDetail =>
      'Mantenha premido o preço para sentir a faixa de hoje em Morse.';

  @override
  String get bandHapticHint => 'Mantenha premido para sentir a faixa';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band é $morse em Morse';
  }

  @override
  String get bandCheapLetter => 'B';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'A';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Preço atual $price, $band para hoje';
  }

  @override
  String get a11yBandCheap => 'barato';

  @override
  String get a11yBandAverage => 'médio';

  @override
  String get a11yBandAbove => 'acima da média';

  @override
  String get a11yChart =>
      'Gráfico dos preços de hoje por hora. Percorra a lista abaixo para cada hora.';

  @override
  String get a11yRefresh => 'Recarregar os preços de hoje';

  @override
  String get bandHapticTitle => 'Sentir o preço';

  @override
  String get bandTopLetter => 'P';

  @override
  String get a11yBandTop => 'o mais caro do dia';

  @override
  String get romania => 'Roménia';

  @override
  String get saudiArabia => 'Arábia Saudita';

  @override
  String costRenderedWithTax(String price) {
    return '$price (IVA incl.)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (sem IVA)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (IVA incl.)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (sem IVA)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Hoje vai de $low a $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Agora, $period';
  }

  @override
  String get pricesExcludeTax => 'Os preços apresentados não incluem impostos.';

  @override
  String get hapticTitle => 'Sentir o preço?';

  @override
  String get hapticWhat =>
      'Mantenha premido o preço no painel e o PowerBill marca o nível de hoje em Morse: uma só letra curta, em menos de um segundo.';

  @override
  String get hapticWhy =>
      'De outra forma o nível é dado por uma cor, uma palavra e uma barra, e tudo isso pede os olhos. Isto é a mesma informação pelo toque, para confirmar a caminho da porta.';

  @override
  String get hapticEnable => 'Ativar';

  @override
  String get hapticSkip => 'Agora não';

  @override
  String get hapticSetting => 'Sinal háptico do preço';

  @override
  String get alertCheapestHourTitle => 'Hora mais barata';

  @override
  String get alertCheapestHourBody => 'A hora mais barata do dia começa agora.';

  @override
  String get alertCheapestWindowTitle => 'Período mais barato';

  @override
  String get alertCheapestWindowBody =>
      'O melhor bloco para a máquina de lavar ou de secar começa agora.';

  @override
  String get alertPriceSpikeTitle => 'O preço vai subir';

  @override
  String get alertPriceSpikeBody => 'O preço sobe muito na próxima hora.';

  @override
  String get alertBelowThresholdTitle => 'Abaixo do seu preço';

  @override
  String get alertBelowThresholdBody =>
      'O preço desceu até ao valor que definiu.';

  @override
  String get alertThresholdDecrease => 'Baixar o preço';

  @override
  String get alertThresholdIncrease => 'Subir o preço';

  @override
  String get applianceAdd => 'Adicionar';

  @override
  String get applianceNewTitle => 'Adicionar um eletrodoméstico';

  @override
  String get applianceNameLabel => 'Nome';

  @override
  String get applianceWattsLabel => 'Watts';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min a $max W';
  }

  @override
  String get applianceRunLabel => 'Quanto tempo funciona';

  @override
  String get applianceSave => 'Guardar';

  @override
  String get widgetCheapestToday => 'O mais barato hoje';

  @override
  String get countdownStart => 'Acompanhar no ecrã bloqueado';

  @override
  String get countdownStop => 'Deixar de acompanhar';

  @override
  String get countdownWaiting => 'Aí vêm horas baratas';

  @override
  String get countdownRunning => 'Horas baratas agora';

  @override
  String get ranIt => 'Liguei';

  @override
  String get ranItDone => 'Registado';

  @override
  String get thisMonthTitle => 'Este mês';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count utilizações registadas',
      one: '$count utilização registada',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Custaram $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € a menos do que nas piores horas';
  }

  @override
  String get thisMonthBasis =>
      'Face ao período mais caro com a mesma duração, em cada dia';

  @override
  String get yourTariffTitle => 'A sua tarifa';

  @override
  String get yourTariffInvite =>
      'Diga à app quanto paga e ela compara com o PVPC.';

  @override
  String get yourTariffNotEnough =>
      'Ainda não há dias guardados suficientes para comparar.';

  @override
  String get yourTariffAdd => 'Adicionar a minha tarifa';

  @override
  String get yourTariffEdit => 'Editar';

  @override
  String yourTariffDearer(String gap) {
    return 'A sua custa mais $gap €/kWh';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'A sua custa menos $gap €/kWh';
  }

  @override
  String get yourTariffLevel => 'As duas estão iguais';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'A sua $mine, PVPC $market, por kWh sem impostos';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Em $days dias, assumindo o mesmo consumo a cada hora';
  }

  @override
  String get yourTariffSheetTitle => 'O que paga';

  @override
  String get yourTariffBanded => 'Três preços por período';

  @override
  String get yourTariffBandedHint => 'Para um contrato 2.0TD';

  @override
  String get yourTariffFlat => 'Preço por kWh';

  @override
  String get yourTariffPunta => 'Ponta (punta)';

  @override
  String get yourTariffLlano => 'Cheia (llano)';

  @override
  String get yourTariffValle => 'Vazio (valle)';

  @override
  String get yourTariffBeforeTax => 'Sem impostos';

  @override
  String get yourTariffForget => 'Esquecer a minha tarifa';

  @override
  String get chargeTitle => 'Carregar o carro';

  @override
  String get chargeOpen => 'Planear um carregamento';

  @override
  String get chargeSubtitle =>
      'As horas mais baratas antes do seu prazo, mesmo que não sejam seguidas.';

  @override
  String get chargeTarget => 'Energia necessária (kWh)';

  @override
  String get chargePower => 'Potência do carregador (kW)';

  @override
  String get chargeReadyBy => 'Pronto até';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Fornece $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit em média';
  }

  @override
  String chargeShort(String energy) {
    return 'Faltam $energy kWh até lá';
  }

  @override
  String get sectionPrices => 'Preços';

  @override
  String get seriesLabel => 'Série do PVPC';

  @override
  String get seriesMainland => 'Península, Canárias e Baleares';

  @override
  String get seriesMainlandHint => 'Um só preço publicado para as três';

  @override
  String get seriesCeutaHint => 'Tem o seu próprio preço publicado';

  @override
  String get generationTitle => 'A rede hoje';

  @override
  String generationRenewable(String share) {
    return '$share renovável';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams por kWh';
  }

  @override
  String get generationDaily =>
      'Para o dia inteiro. Não são publicados valores por hora.';

  @override
  String get sharePlan => 'Partilhar o plano';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: das $from às $to, cerca de $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'A hora mais barata de amanhã';

  @override
  String get alertTomorrowHint =>
      'Avisado ao fim do dia, quando o dia seguinte é publicado';

  @override
  String get digestTitle => 'A sua semana';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count utilizações, $cost €.',
      one: '$count utilização, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days dias seguidos.';
  }

  @override
  String get digestSwitch => 'Resumo semanal';

  @override
  String get digestHint => 'Um olhar ao domingo à noite sobre o que ligou';

  @override
  String get updateTitle => 'Há uma nova versão disponível';

  @override
  String get updateBody =>
      'Esta versão já não é a mais recente. Atualizar traz as últimas correções.';

  @override
  String updateVersion(String version) {
    return 'Versão $version';
  }

  @override
  String get updateNow => 'Atualizar';

  @override
  String get updateLater => 'Mais tarde';

  @override
  String get tomorrowAverageLabel => 'Amanhã, em média';

  @override
  String tomorrowPendingValue(String time) {
    return 'Depois das $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Quando os preços do dia seguinte forem publicados';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% abaixo de hoje';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% acima de hoje';
  }

  @override
  String get tomorrowLevel => 'Mais ou menos como hoje';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Mais barato às $period';
  }

  @override
  String get windowCostLabel => 'Custa cerca de';

  @override
  String get windowSavingLabel => 'Poupa cerca de';

  @override
  String get windowSavingDetail => 'face ao período mais caro';

  @override
  String get quietHoursTitle => 'Horas de silêncio';

  @override
  String get quietHoursHint =>
      'Os alertas chegam na mesma, sem som nem vibração';

  @override
  String get quietHoursFrom => 'De';

  @override
  String get quietHoursUntil => 'Até';

  @override
  String get notificationShow => 'Ver';

  @override
  String startNowUntil(String end) {
    return 'Comece já, barato até às $end';
  }

  @override
  String get cheapestStillToCome => 'Mais barato do que falta';

  @override
  String get pricesIncludeTax => 'Os preços apresentados incluem impostos.';

  @override
  String get compareTaxNote =>
      'As tarifas incluem impostos. O mercado grossista é apresentado sem impostos.';

  @override
  String sameAsSourceToday(String source) {
    return 'Hoje, os mesmos preços que $source';
  }
}
