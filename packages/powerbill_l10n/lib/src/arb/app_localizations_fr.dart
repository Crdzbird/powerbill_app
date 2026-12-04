// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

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
    return '$cost $currency (TTC)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (HT)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'de $fromString à $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Réglages';

  @override
  String get openSourceLicenses => 'Licences open source';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Tous droits réservés.';

  @override
  String get detailBrief =>
      'PowerBill est un outil puissant pour suivre et analyser votre consommation d\'énergie. Il détaille vos habitudes de consommation et vous aide à faire des choix éclairés.';

  @override
  String get language => 'Langue';

  @override
  String get ukrainian => 'Ukraine';

  @override
  String get polish => 'Pologne';

  @override
  String get unitedKingdom => 'Royaume-Uni';

  @override
  String get valencian => 'Valencien';

  @override
  String get catalan => 'Catalan';

  @override
  String get asturian => 'Asturien';

  @override
  String get basque => 'Basque';

  @override
  String get galician => 'Galicien';

  @override
  String get usa => 'États-Unis';

  @override
  String get italy => 'Italie';

  @override
  String get spain => 'Espagne';

  @override
  String get germany => 'Allemagne';

  @override
  String get france => 'France';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Russie';

  @override
  String get japan => 'Japon';

  @override
  String get china => 'Chine';

  @override
  String get korea => 'Corée';

  @override
  String get india => 'Inde';

  @override
  String get brazil => 'Brésil';

  @override
  String get mexico => 'Mexique';

  @override
  String get argentina => 'Argentine';

  @override
  String get chile => 'Chili';

  @override
  String get colombia => 'Colombie';

  @override
  String get peru => 'Pérou';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Équateur';

  @override
  String get bolivia => 'Bolivie';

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
  String get elSalvador => 'Salvador';

  @override
  String get guatemala => 'Guatemala';

  @override
  String get belize => 'Belize';

  @override
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Rép. dom.';

  @override
  String get puertoRico => 'P. Rico';

  @override
  String get haiti => 'Haïti';

  @override
  String get jamaica => 'Jamaïque';

  @override
  String get bahamas => 'Bahamas';

  @override
  String get barbados => 'Barbade';

  @override
  String get trinidadAndTobago => 'Tr.-et-Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Suède';

  @override
  String get norway => 'Norvège';

  @override
  String get denmark => 'Danemark';

  @override
  String get finland => 'Finlande';

  @override
  String get iceland => 'Islande';

  @override
  String get turkey => 'Turquie';

  @override
  String get belgium => 'Belgique';

  @override
  String get switzerland => 'Suisse';

  @override
  String get poland => 'Pologne';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thaïlande';

  @override
  String get vietnam => 'Viêt Nam';

  @override
  String get southKorea => 'Corée du Sud';

  @override
  String get taiwan => 'Taïwan';

  @override
  String get indonesia => 'Indonésie';

  @override
  String get netherlands => 'Pays-Bas';

  @override
  String get changeLanguage => 'Changer de langue';

  @override
  String get selectLanguage => 'Choisir la langue';

  @override
  String get theme => 'Thème';

  @override
  String get changeTheme => 'Changer de thème';

  @override
  String get selectTheme => 'Choisir le thème';

  @override
  String get font => 'Police';

  @override
  String get changeFont => 'Changer de police';

  @override
  String get selectFont => 'Choisir la police';

  @override
  String get colorBlindness => 'Vision des couleurs';

  @override
  String get selectColorBlindness => 'Choisir le mode daltonisme';

  @override
  String get changeColorBlindness => 'Changer le mode daltonisme';

  @override
  String get color => 'Couleur';

  @override
  String get changeColor => 'Changer de couleur';

  @override
  String get selectColor => 'Choisir la couleur';

  @override
  String get none => 'Aucun';

  @override
  String get protanopia => 'Protanopie';

  @override
  String get deuteranopia => 'Deutéranopie';

  @override
  String get tritanopia => 'Tritanopie';

  @override
  String get achromatopsia => 'Achromatopsie';

  @override
  String get achromatomaly => 'Achromatomalie';

  @override
  String get tritanomaly => 'Tritanomalie';

  @override
  String get deuteranomaly => 'Deutéranomalie';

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
      'Impossible d\'accéder aux réglages de notification. Nous réessaierons à votre prochaine visite sur cet écran.';

  @override
  String get peakTime => 'Heure de pointe';

  @override
  String get detailPeakTime => 'Le prix est supérieur à la moyenne.';

  @override
  String get gdpr => 'RGPD';

  @override
  String get dataCollection => 'Collecte et usage des données';

  @override
  String get accept => 'Accepter';

  @override
  String get decline => 'Refuser';

  @override
  String get update => 'Actualiser';

  @override
  String get dayPrices => 'Les prix de la journée';

  @override
  String get chronologicalPrice => 'Prix par heure';

  @override
  String get history => 'Historique';

  @override
  String get historySubtitle =>
      'Parcourez les jours passés. Touchez-en un pour le détail complet.';

  @override
  String get monthAverage => 'Moyenne du mois';

  @override
  String get cheapestDay => 'Jour le moins cher';

  @override
  String get dearestDay => 'Jour le plus cher';

  @override
  String get noHistoryForMonth => 'Aucun prix publié pour ce mois.';

  @override
  String get previousMonth => 'Mois précédent';

  @override
  String get nextMonth => 'Mois suivant';

  @override
  String get todayBadge => 'Aujourd\'hui';

  @override
  String get cheaperLegend => 'Moins cher';

  @override
  String get dearerLegend => 'Plus cher';

  @override
  String get bestHours => 'Meilleures heures';

  @override
  String get bestHoursSubtitle => 'Le moment le moins cher pour le lancer';

  @override
  String get compareSources => 'Comparer';

  @override
  String get compareSourcesSubtitle => 'Tarif réglementé et marché de gros';

  @override
  String get washingMachine => 'Lave-linge';

  @override
  String get dishwasher => 'Lave-vaisselle';

  @override
  String get tumbleDryer => 'Sèche-linge';

  @override
  String get waterHeater => 'Chauffe-eau';

  @override
  String get electricCar => 'Voiture électrique';

  @override
  String recommendedSlot(String start) {
    return 'Démarrer à $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'de $start à $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Environ $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimation, pour environ $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Économise environ $amount € par rapport au créneau le plus cher';
  }

  @override
  String get otherGoodSlots => 'Autres bons créneaux';

  @override
  String get tomorrowBadge => 'Demain';

  @override
  String get paidToUse => 'Le prix passe sous zéro sur ce créneau';

  @override
  String get noWindowAvailable =>
      'Il ne reste pas assez d\'heures publiées aujourd\'hui pour ce programme. Essayez un cycle plus court, ou revenez quand les prix de demain seront là.';

  @override
  String get noPricesYet =>
      'Aucun prix en mémoire. Reconnectez-vous et actualisez.';

  @override
  String get averagePriceLabel => 'Moyenne';

  @override
  String get cheapestLabel => 'Le moins cher';

  @override
  String get dearestLabel => 'Le plus cher';

  @override
  String intervalsPublished(int count) {
    return '$count intervalles';
  }

  @override
  String get regulatedTariff => 'Réglementé';

  @override
  String get wholesaleMarket => 'Marché de gros';

  @override
  String get defaultSourceBadge => 'Par défaut';

  @override
  String get noDataPublished => 'Rien de publié pour ce jour';

  @override
  String get compareExplainer =>
      'Le tarif réglementé (PVPC) est celui que paie la plupart des foyers. Le marché de gros est ce que perçoivent les producteurs : il varie davantage et peut passer sous zéro quand le solaire produit beaucoup.';

  @override
  String get retry => 'Réessayer';

  @override
  String get badRequest => 'Cette requête n\'était pas valide.';

  @override
  String get somethingWentWrong => 'Impossible de joindre le service de prix.';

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
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get system => 'Système';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Rend les barres translucides pour laisser voir ce qui passe derrière. Redevient opaque avec Réduire la transparence ou Augmenter le contraste.';

  @override
  String get bandCheap => 'Bas';

  @override
  String get bandAverage => 'Moyen';

  @override
  String get bandAbove => 'Haut';

  @override
  String get bandTop => 'Pointe';

  @override
  String get widgetNoData => 'Pas encore de prix';

  @override
  String get sectionAppearance => 'Apparence';

  @override
  String get sectionNotifications => 'Notifications';

  @override
  String get sectionPrivacy => 'Confidentialité';

  @override
  String get sectionAbout => 'À propos';

  @override
  String get nowLabel => 'Maintenant';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get privacyPolicyUnavailable =>
      'Impossible de charger la politique de confidentialité. Vérifiez votre connexion et réessayez.';

  @override
  String get analyticsTitle => 'Aider à améliorer PowerBill ?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill n\'a pas de comptes. Nous ne collectons jamais votre nom, votre adresse e-mail ni votre position.';

  @override
  String get analyticsWhat =>
      'Si vous l\'autorisez, nous comptons quels écrans sont ouverts et à quelle fréquence, rattachés à un identifiant aléatoire propre à cette installation, jamais à vous.';

  @override
  String get analyticsCrashes =>
      'Si vous l\'autorisez, un plantage envoie aussi un rapport avec la version de l\'app, la langue et la série de prix, pour que nous puissions le corriger.';

  @override
  String get analyticsWhy =>
      'Cela nous indique quelles parties de l\'app méritent d\'être améliorées. Rien de ce que vous faites ici n\'est partagé ni vendu, et vous pouvez changer d\'avis à tout moment dans les Réglages.';

  @override
  String get analyticsAllow => 'Autoriser';

  @override
  String get analyticsDecline => 'Non merci';

  @override
  String get termsOfService => 'Conditions d\'utilisation';

  @override
  String get addWidget => 'Widget sur l\'écran d\'accueil';

  @override
  String get addWidgetAction => 'Ajouter';

  @override
  String get addWidgetIosSteps =>
      'iOS ne permet pas à une app d\'ajouter elle-même son widget. Touchez l\'écran d\'accueil de manière prolongée, touchez Modifier, puis Ajouter un widget, et choisissez PowerBill.';

  @override
  String get gotIt => 'J\'ai compris';

  @override
  String get sectionSupport => 'Assistance';

  @override
  String get rateApp => 'Noter PowerBill';

  @override
  String get reportProblem => 'Signaler un problème';

  @override
  String get reportEmailSubject => 'PowerBill: signalement d\'un problème';

  @override
  String get reportEmailBody =>
      'Décrivez ce qui s\'est passé, et ce que vous attendiez à la place.\n\n---\nLes lignes ci-dessous servent à identifier la version. Merci de les conserver.\n';

  @override
  String get reportEmailUnavailable =>
      'Aucune application de messagerie n\'est configurée sur cet appareil.';

  @override
  String get discoverTitle => 'Ce que fait PowerBill';

  @override
  String get discoverSubtitle =>
      'Tout ce que l\'app sait faire, au même endroit.';

  @override
  String get discoverEntry => 'Fonctionnalités';

  @override
  String get discoverNowDetail =>
      'Le prix à l\'instant, et s\'il est bas, moyen ou élevé pour aujourd\'hui.';

  @override
  String get discoverForecastDetail =>
      'Chaque heure de la journée en graphique, avec la liste complète en dessous.';

  @override
  String get discoverBestHoursDetail =>
      'Le créneau le moins cher pour un lave-linge, un lave-vaisselle ou un sèche-linge, et ce qu\'il fait économiser.';

  @override
  String get discoverCompareDetail =>
      'Le tarif réglementé face au marché de gros, côte à côte.';

  @override
  String get discoverHistoryDetail =>
      'Les jours et les mois passés, pour situer aujourd\'hui.';

  @override
  String get discoverNotificationsDetail =>
      'Des alertes quand l\'heure la moins chère commence, quand le meilleur créneau pour un cycle long démarre, ou avant une forte hausse du prix.';

  @override
  String get discoverWidgetDetail =>
      'Le prix du jour sur votre écran d\'accueil, sans ouvrir l\'app.';

  @override
  String get discoverColorVisionDetail =>
      'Recolore les tranches de prix pour huit types de vision des couleurs, et ne confie jamais le sens à la seule couleur.';

  @override
  String get discoverGlassDetail =>
      'Des barres translucides qui laissent voir les prix, sur iOS.';

  @override
  String get discoverHapticsDetail =>
      'Maintenez le prix appuyé pour sentir la tranche du jour tapée en morse.';

  @override
  String get bandHapticHint => 'Maintenez pour sentir la tranche';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band en morse, c\'est $morse';
  }

  @override
  String get bandCheapLetter => 'B';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Prix actuel $price, $band pour aujourd\'hui';
  }

  @override
  String get a11yBandCheap => 'bas';

  @override
  String get a11yBandAverage => 'dans la moyenne';

  @override
  String get a11yBandAbove => 'au-dessus de la moyenne';

  @override
  String get a11yChart =>
      'Graphique des prix du jour heure par heure. Parcourez la liste ci-dessous pour le détail de chaque heure.';

  @override
  String get a11yRefresh => 'Recharger les prix du jour';

  @override
  String get bandHapticTitle => 'Sentir le prix';

  @override
  String get bandTopLetter => 'P';

  @override
  String get a11yBandTop => 'le plus cher de la journée';

  @override
  String get romania => 'Roumanie';

  @override
  String get saudiArabia => 'Arabie saoudite';

  @override
  String costRenderedWithTax(String price) {
    return '$price (TTC)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (HT)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (TTC)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (HT)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'De $low à $high sur la journée';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Maintenant, $period';
  }

  @override
  String get pricesExcludeTax => 'Les prix affichés sont hors taxes.';

  @override
  String get hapticTitle => 'Sentir le prix ?';

  @override
  String get hapticWhat =>
      'Maintenez le prix sur l\'écran principal et PowerBill tape le niveau du jour en morse : une seule lettre, moins d\'une seconde.';

  @override
  String get hapticWhy =>
      'Le niveau est sinon porté par une couleur, un mot et une barre, tout cela demande les yeux. Voici la même information par le toucher, vérifiable en passant la porte.';

  @override
  String get hapticEnable => 'Activer';

  @override
  String get hapticSkip => 'Pas maintenant';

  @override
  String get hapticSetting => 'Repère haptique du prix';

  @override
  String get alertCheapestHourTitle => 'Heure la moins chère';

  @override
  String get alertCheapestHourBody =>
      'L\'heure la moins chère de la journée commence.';

  @override
  String get alertCheapestWindowTitle => 'Meilleur créneau';

  @override
  String get alertCheapestWindowBody =>
      'Le meilleur créneau pour le lave-linge ou le sèche-linge commence.';

  @override
  String get alertPriceSpikeTitle => 'Le prix va monter';

  @override
  String get alertPriceSpikeBody =>
      'Le prix augmente fortement dans l\'heure qui vient.';

  @override
  String get alertBelowThresholdTitle => 'Sous votre prix';

  @override
  String get alertBelowThresholdBody =>
      'Le prix est descendu au montant que vous avez fixé.';

  @override
  String get alertThresholdDecrease => 'Baisser le prix';

  @override
  String get alertThresholdIncrease => 'Augmenter le prix';

  @override
  String get applianceAdd => 'Ajouter';

  @override
  String get applianceNewTitle => 'Ajouter un appareil';

  @override
  String get applianceNameLabel => 'Nom';

  @override
  String get applianceWattsLabel => 'Watts';

  @override
  String applianceWattsRange(String min, String max) {
    return 'De $min à $max W';
  }

  @override
  String get applianceRunLabel => 'Durée de fonctionnement';

  @override
  String get applianceSave => 'Enregistrer';

  @override
  String get widgetCheapestToday => 'Le moins cher aujourd\'hui';

  @override
  String get countdownStart => 'Suivre sur l\'écran verrouillé';

  @override
  String get countdownStop => 'Arrêter le suivi';

  @override
  String get countdownWaiting => 'Heures creuses bientôt';

  @override
  String get countdownRunning => 'Heures creuses maintenant';

  @override
  String get ranIt => 'Je l\'ai lancé';

  @override
  String get ranItDone => 'Enregistré';

  @override
  String get thisMonthTitle => 'Ce mois-ci';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lancements enregistrés',
      one: '$count lancement enregistré',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Ils ont coûté $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € de moins qu\'aux pires heures';
  }

  @override
  String get thisMonthBasis =>
      'Par rapport au créneau le plus cher de même durée, chaque jour';

  @override
  String get yourTariffTitle => 'Votre tarif';

  @override
  String get yourTariffInvite =>
      'Dites-nous ce que vous payez et nous le comparerons au PVPC.';

  @override
  String get yourTariffNotEnough => 'Pas encore assez de jours pour comparer.';

  @override
  String get yourTariffAdd => 'Ajouter mon tarif';

  @override
  String get yourTariffEdit => 'Modifier';

  @override
  String yourTariffDearer(String gap) {
    return 'Le vôtre coûte $gap €/kWh de plus';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Le vôtre coûte $gap €/kWh de moins';
  }

  @override
  String get yourTariffLevel => 'Les deux sont au coude à coude';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Le vôtre $mine, PVPC $market, par kWh hors taxes';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Sur $days jours, en supposant la même consommation chaque heure';
  }

  @override
  String get yourTariffSheetTitle => 'Ce que vous payez';

  @override
  String get yourTariffBanded => 'Trois prix par période';

  @override
  String get yourTariffBandedHint => 'Pour un contrat 2.0TD';

  @override
  String get yourTariffFlat => 'Prix par kWh';

  @override
  String get yourTariffPunta => 'Pointe (punta)';

  @override
  String get yourTariffLlano => 'Intermédiaire (llano)';

  @override
  String get yourTariffValle => 'Creuse (valle)';

  @override
  String get yourTariffBeforeTax => 'Hors taxes';

  @override
  String get yourTariffForget => 'Oublier mon tarif';

  @override
  String get chargeTitle => 'Recharger la voiture';

  @override
  String get chargeOpen => 'Planifier une recharge';

  @override
  String get chargeSubtitle =>
      'Les heures les moins chères avant votre échéance, même non consécutives.';

  @override
  String get chargeTarget => 'Énergie nécessaire (kWh)';

  @override
  String get chargePower => 'Puissance du chargeur (kW)';

  @override
  String get chargeReadyBy => 'Prêt à';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Apporte $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit en moyenne';
  }

  @override
  String chargeShort(String energy) {
    return 'Il manque $energy kWh d\'ici là';
  }

  @override
  String get sectionPrices => 'Prix';

  @override
  String get seriesLabel => 'Série PVPC';

  @override
  String get seriesMainland => 'Péninsule, Canaries et Baléares';

  @override
  String get seriesMainlandHint => 'Un seul prix publié pour les trois';

  @override
  String get seriesCeutaHint => 'A son propre prix publié';

  @override
  String get generationTitle => 'Le réseau aujourd\'hui';

  @override
  String generationRenewable(String share) {
    return '$share renouvelable';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams par kWh';
  }

  @override
  String get generationDaily =>
      'Pour la journée entière. Les valeurs horaires ne sont pas publiées.';

  @override
  String get sharePlan => 'Partager le plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance : de $from à $to, environ $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'L\'heure la moins chère demain';

  @override
  String get alertTomorrowHint => 'Le soir de la publication';

  @override
  String get digestTitle => 'Votre semaine';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lancements, $cost €.',
      one: '$count lancement, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days jours d\'affilée.';
  }

  @override
  String get digestSwitch => 'Résumé hebdomadaire';

  @override
  String get digestHint => 'Le dimanche soir, ce que vous avez lancé';

  @override
  String get updateTitle => 'Une nouvelle version est disponible';

  @override
  String get updateBody =>
      'Cette version n\'est plus la plus récente. La mise à jour apporte les derniers correctifs et améliorations.';

  @override
  String updateVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get updateLater => 'Plus tard';

  @override
  String get tomorrowAverageLabel => 'Demain, en moyenne';

  @override
  String tomorrowPendingValue(String time) {
    return 'Après $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Dès la publication des prix du lendemain';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % moins cher qu\'aujourd\'hui';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % plus cher qu\'aujourd\'hui';
  }

  @override
  String get tomorrowLevel => 'À peu près comme aujourd\'hui';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Le moins cher : $period';
  }

  @override
  String get windowCostLabel => 'Coûte environ';

  @override
  String get windowSavingLabel => 'Économise environ';

  @override
  String get windowSavingDetail => 'par rapport au créneau le plus cher';

  @override
  String get quietHoursTitle => 'Heures calmes';

  @override
  String get quietHoursHint =>
      'Les alertes arrivent quand même, sans son ni vibration';

  @override
  String get quietHoursFrom => 'De';

  @override
  String get quietHoursUntil => 'Jusqu\'à';

  @override
  String get notificationShow => 'Afficher';

  @override
  String startNowUntil(String end) {
    return 'Démarrez maintenant, bon marché jusqu\'à $end';
  }

  @override
  String get cheapestStillToCome => 'Le moins cher à venir';

  @override
  String get pricesIncludeTax =>
      'Les prix affichés sont toutes taxes comprises.';

  @override
  String get compareTaxNote =>
      'Les tarifs sont toutes taxes comprises. Le marché de gros est affiché hors taxes.';

  @override
  String sameAsSourceToday(String source) {
    return 'Aujourd\'hui, les mêmes prix que $source';
  }
}

/// The translations for French, as used in France (`fr_FR`).
class AppLocalizationsFrFr extends AppLocalizationsFr {
  AppLocalizationsFrFr() : super('fr_FR');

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
    return '$cost $currency (TTC)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (HT)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'de $fromString à $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Réglages';

  @override
  String get openSourceLicenses => 'Licences open source';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Tous droits réservés.';

  @override
  String get detailBrief =>
      'PowerBill est un outil puissant pour suivre et analyser votre consommation d\'énergie. Il détaille vos habitudes de consommation et vous aide à faire des choix éclairés.';

  @override
  String get language => 'Langue';

  @override
  String get ukrainian => 'Ukraine';

  @override
  String get polish => 'Pologne';

  @override
  String get unitedKingdom => 'Royaume-Uni';

  @override
  String get valencian => 'Valencien';

  @override
  String get catalan => 'Catalan';

  @override
  String get asturian => 'Asturien';

  @override
  String get basque => 'Basque';

  @override
  String get galician => 'Galicien';

  @override
  String get usa => 'États-Unis';

  @override
  String get italy => 'Italie';

  @override
  String get spain => 'Espagne';

  @override
  String get germany => 'Allemagne';

  @override
  String get france => 'France';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Russie';

  @override
  String get japan => 'Japon';

  @override
  String get china => 'Chine';

  @override
  String get korea => 'Corée';

  @override
  String get india => 'Inde';

  @override
  String get brazil => 'Brésil';

  @override
  String get mexico => 'Mexique';

  @override
  String get argentina => 'Argentine';

  @override
  String get chile => 'Chili';

  @override
  String get colombia => 'Colombie';

  @override
  String get peru => 'Pérou';

  @override
  String get venezuela => 'Venezuela';

  @override
  String get ecuador => 'Équateur';

  @override
  String get bolivia => 'Bolivie';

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
  String get elSalvador => 'Salvador';

  @override
  String get guatemala => 'Guatemala';

  @override
  String get belize => 'Belize';

  @override
  String get cuba => 'Cuba';

  @override
  String get dominicanRepublic => 'Rép. dom.';

  @override
  String get puertoRico => 'P. Rico';

  @override
  String get haiti => 'Haïti';

  @override
  String get jamaica => 'Jamaïque';

  @override
  String get bahamas => 'Bahamas';

  @override
  String get barbados => 'Barbade';

  @override
  String get trinidadAndTobago => 'Tr.-et-Tob.';

  @override
  String get guyana => 'Guyana';

  @override
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Suède';

  @override
  String get norway => 'Norvège';

  @override
  String get denmark => 'Danemark';

  @override
  String get finland => 'Finlande';

  @override
  String get iceland => 'Islande';

  @override
  String get turkey => 'Turquie';

  @override
  String get belgium => 'Belgique';

  @override
  String get switzerland => 'Suisse';

  @override
  String get poland => 'Pologne';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thaïlande';

  @override
  String get vietnam => 'Viêt Nam';

  @override
  String get southKorea => 'Corée du Sud';

  @override
  String get taiwan => 'Taïwan';

  @override
  String get indonesia => 'Indonésie';

  @override
  String get netherlands => 'Pays-Bas';

  @override
  String get changeLanguage => 'Changer de langue';

  @override
  String get selectLanguage => 'Choisir la langue';

  @override
  String get theme => 'Thème';

  @override
  String get changeTheme => 'Changer de thème';

  @override
  String get selectTheme => 'Choisir le thème';

  @override
  String get font => 'Police';

  @override
  String get changeFont => 'Changer de police';

  @override
  String get selectFont => 'Choisir la police';

  @override
  String get colorBlindness => 'Vision des couleurs';

  @override
  String get selectColorBlindness => 'Choisir le mode daltonisme';

  @override
  String get changeColorBlindness => 'Changer le mode daltonisme';

  @override
  String get color => 'Couleur';

  @override
  String get changeColor => 'Changer de couleur';

  @override
  String get selectColor => 'Choisir la couleur';

  @override
  String get none => 'Aucun';

  @override
  String get protanopia => 'Protanopie';

  @override
  String get deuteranopia => 'Deutéranopie';

  @override
  String get tritanopia => 'Tritanopie';

  @override
  String get achromatopsia => 'Achromatopsie';

  @override
  String get achromatomaly => 'Achromatomalie';

  @override
  String get tritanomaly => 'Tritanomalie';

  @override
  String get deuteranomaly => 'Deutéranomalie';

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
      'Impossible d\'accéder aux réglages de notification. Nous réessaierons à votre prochaine visite sur cet écran.';

  @override
  String get peakTime => 'Heure de pointe';

  @override
  String get detailPeakTime => 'Le prix est supérieur à la moyenne.';

  @override
  String get gdpr => 'RGPD';

  @override
  String get dataCollection => 'Collecte et usage des données';

  @override
  String get accept => 'Accepter';

  @override
  String get decline => 'Refuser';

  @override
  String get update => 'Actualiser';

  @override
  String get dayPrices => 'Les prix de la journée';

  @override
  String get chronologicalPrice => 'Prix par heure';

  @override
  String get history => 'Historique';

  @override
  String get historySubtitle =>
      'Parcourez les jours passés. Touchez-en un pour le détail complet.';

  @override
  String get monthAverage => 'Moyenne du mois';

  @override
  String get cheapestDay => 'Jour le moins cher';

  @override
  String get dearestDay => 'Jour le plus cher';

  @override
  String get noHistoryForMonth => 'Aucun prix publié pour ce mois.';

  @override
  String get previousMonth => 'Mois précédent';

  @override
  String get nextMonth => 'Mois suivant';

  @override
  String get todayBadge => 'Aujourd\'hui';

  @override
  String get cheaperLegend => 'Moins cher';

  @override
  String get dearerLegend => 'Plus cher';

  @override
  String get bestHours => 'Meilleures heures';

  @override
  String get bestHoursSubtitle => 'Le moment le moins cher pour le lancer';

  @override
  String get compareSources => 'Comparer';

  @override
  String get compareSourcesSubtitle => 'Tarif réglementé et marché de gros';

  @override
  String get washingMachine => 'Lave-linge';

  @override
  String get dishwasher => 'Lave-vaisselle';

  @override
  String get tumbleDryer => 'Sèche-linge';

  @override
  String get waterHeater => 'Chauffe-eau';

  @override
  String get electricCar => 'Voiture électrique';

  @override
  String recommendedSlot(String start) {
    return 'Démarrer à $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'de $start à $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours h';
  }

  @override
  String estimatedCost(String cost) {
    return 'Environ $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimation, pour environ $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Économise environ $amount € par rapport au créneau le plus cher';
  }

  @override
  String get otherGoodSlots => 'Autres bons créneaux';

  @override
  String get tomorrowBadge => 'Demain';

  @override
  String get paidToUse => 'Le prix passe sous zéro sur ce créneau';

  @override
  String get noWindowAvailable =>
      'Il ne reste pas assez d\'heures publiées aujourd\'hui pour ce programme. Essayez un cycle plus court, ou revenez quand les prix de demain seront là.';

  @override
  String get noPricesYet =>
      'Aucun prix en mémoire. Reconnectez-vous et actualisez.';

  @override
  String get averagePriceLabel => 'Moyenne';

  @override
  String get cheapestLabel => 'Le moins cher';

  @override
  String get dearestLabel => 'Le plus cher';

  @override
  String intervalsPublished(int count) {
    return '$count intervalles';
  }

  @override
  String get regulatedTariff => 'Réglementé';

  @override
  String get wholesaleMarket => 'Marché de gros';

  @override
  String get defaultSourceBadge => 'Par défaut';

  @override
  String get noDataPublished => 'Rien de publié pour ce jour';

  @override
  String get compareExplainer =>
      'Le tarif réglementé (PVPC) est celui que paie la plupart des foyers. Le marché de gros est ce que perçoivent les producteurs : il varie davantage et peut passer sous zéro quand le solaire produit beaucoup.';

  @override
  String get retry => 'Réessayer';

  @override
  String get badRequest => 'Cette requête n\'était pas valide.';

  @override
  String get somethingWentWrong => 'Impossible de joindre le service de prix.';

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
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get system => 'Système';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Rend les barres translucides pour laisser voir ce qui passe derrière. Redevient opaque avec Réduire la transparence ou Augmenter le contraste.';

  @override
  String get bandCheap => 'Bas';

  @override
  String get bandAverage => 'Moyen';

  @override
  String get bandAbove => 'Haut';

  @override
  String get bandTop => 'Pointe';

  @override
  String get widgetNoData => 'Pas encore de prix';

  @override
  String get sectionAppearance => 'Apparence';

  @override
  String get sectionNotifications => 'Notifications';

  @override
  String get sectionPrivacy => 'Confidentialité';

  @override
  String get sectionAbout => 'À propos';

  @override
  String get nowLabel => 'Maintenant';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get privacyPolicyUnavailable =>
      'Impossible de charger la politique de confidentialité. Vérifiez votre connexion et réessayez.';

  @override
  String get analyticsTitle => 'Aider à améliorer PowerBill ?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill n\'a pas de comptes. Nous ne collectons jamais votre nom, votre adresse e-mail ni votre position.';

  @override
  String get analyticsWhat =>
      'Si vous l\'autorisez, nous comptons quels écrans sont ouverts et à quelle fréquence, rattachés à un identifiant aléatoire propre à cette installation, jamais à vous.';

  @override
  String get analyticsCrashes =>
      'Si vous l\'autorisez, un plantage envoie aussi un rapport avec la version de l\'app, la langue et la série de prix, pour que nous puissions le corriger.';

  @override
  String get analyticsWhy =>
      'Cela nous indique quelles parties de l\'app méritent d\'être améliorées. Rien de ce que vous faites ici n\'est partagé ni vendu, et vous pouvez changer d\'avis à tout moment dans les Réglages.';

  @override
  String get analyticsAllow => 'Autoriser';

  @override
  String get analyticsDecline => 'Non merci';

  @override
  String get termsOfService => 'Conditions d\'utilisation';

  @override
  String get addWidget => 'Widget sur l\'écran d\'accueil';

  @override
  String get addWidgetAction => 'Ajouter';

  @override
  String get addWidgetIosSteps =>
      'iOS ne permet pas à une app d\'ajouter elle-même son widget. Touchez l\'écran d\'accueil de manière prolongée, touchez Modifier, puis Ajouter un widget, et choisissez PowerBill.';

  @override
  String get gotIt => 'J\'ai compris';

  @override
  String get sectionSupport => 'Assistance';

  @override
  String get rateApp => 'Noter PowerBill';

  @override
  String get reportProblem => 'Signaler un problème';

  @override
  String get reportEmailSubject => 'PowerBill: signalement d\'un problème';

  @override
  String get reportEmailBody =>
      'Décrivez ce qui s\'est passé, et ce que vous attendiez à la place.\n\n---\nLes lignes ci-dessous servent à identifier la version. Merci de les conserver.\n';

  @override
  String get reportEmailUnavailable =>
      'Aucune application de messagerie n\'est configurée sur cet appareil.';

  @override
  String get discoverTitle => 'Ce que fait PowerBill';

  @override
  String get discoverSubtitle =>
      'Tout ce que l\'app sait faire, au même endroit.';

  @override
  String get discoverEntry => 'Fonctionnalités';

  @override
  String get discoverNowDetail =>
      'Le prix à l\'instant, et s\'il est bas, moyen ou élevé pour aujourd\'hui.';

  @override
  String get discoverForecastDetail =>
      'Chaque heure de la journée en graphique, avec la liste complète en dessous.';

  @override
  String get discoverBestHoursDetail =>
      'Le créneau le moins cher pour un lave-linge, un lave-vaisselle ou un sèche-linge, et ce qu\'il fait économiser.';

  @override
  String get discoverCompareDetail =>
      'Le tarif réglementé face au marché de gros, côte à côte.';

  @override
  String get discoverHistoryDetail =>
      'Les jours et les mois passés, pour situer aujourd\'hui.';

  @override
  String get discoverNotificationsDetail =>
      'Des alertes quand l\'heure la moins chère commence, quand le meilleur créneau pour un cycle long démarre, ou avant une forte hausse du prix.';

  @override
  String get discoverWidgetDetail =>
      'Le prix du jour sur votre écran d\'accueil, sans ouvrir l\'app.';

  @override
  String get discoverColorVisionDetail =>
      'Recolore les tranches de prix pour huit types de vision des couleurs, et ne confie jamais le sens à la seule couleur.';

  @override
  String get discoverGlassDetail =>
      'Des barres translucides qui laissent voir les prix, sur iOS.';

  @override
  String get discoverHapticsDetail =>
      'Maintenez le prix appuyé pour sentir la tranche du jour tapée en morse.';

  @override
  String get bandHapticHint => 'Maintenez pour sentir la tranche';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band en morse, c\'est $morse';
  }

  @override
  String get bandCheapLetter => 'B';

  @override
  String get bandAverageLetter => 'M';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Prix actuel $price, $band pour aujourd\'hui';
  }

  @override
  String get a11yBandCheap => 'bas';

  @override
  String get a11yBandAverage => 'dans la moyenne';

  @override
  String get a11yBandAbove => 'au-dessus de la moyenne';

  @override
  String get a11yChart =>
      'Graphique des prix du jour heure par heure. Parcourez la liste ci-dessous pour le détail de chaque heure.';

  @override
  String get a11yRefresh => 'Recharger les prix du jour';

  @override
  String get bandHapticTitle => 'Sentir le prix';

  @override
  String get bandTopLetter => 'P';

  @override
  String get a11yBandTop => 'le plus cher de la journée';

  @override
  String get romania => 'Roumanie';

  @override
  String get saudiArabia => 'Arabie saoudite';

  @override
  String costRenderedWithTax(String price) {
    return '$price (TTC)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (HT)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (TTC)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (HT)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'De $low à $high sur la journée';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Maintenant, $period';
  }

  @override
  String get pricesExcludeTax => 'Les prix affichés sont hors taxes.';

  @override
  String get hapticTitle => 'Sentir le prix ?';

  @override
  String get hapticWhat =>
      'Maintenez le prix sur l\'écran principal et PowerBill tape le niveau du jour en morse : une seule lettre, moins d\'une seconde.';

  @override
  String get hapticWhy =>
      'Le niveau est sinon porté par une couleur, un mot et une barre, tout cela demande les yeux. Voici la même information par le toucher, vérifiable en passant la porte.';

  @override
  String get hapticEnable => 'Activer';

  @override
  String get hapticSkip => 'Pas maintenant';

  @override
  String get hapticSetting => 'Repère haptique du prix';

  @override
  String get alertCheapestHourTitle => 'Heure la moins chère';

  @override
  String get alertCheapestHourBody =>
      'L\'heure la moins chère de la journée commence.';

  @override
  String get alertCheapestWindowTitle => 'Meilleur créneau';

  @override
  String get alertCheapestWindowBody =>
      'Le meilleur créneau pour le lave-linge ou le sèche-linge commence.';

  @override
  String get alertPriceSpikeTitle => 'Le prix va monter';

  @override
  String get alertPriceSpikeBody =>
      'Le prix augmente fortement dans l\'heure qui vient.';

  @override
  String get alertBelowThresholdTitle => 'Sous votre prix';

  @override
  String get alertBelowThresholdBody =>
      'Le prix est descendu au montant que vous avez fixé.';

  @override
  String get alertThresholdDecrease => 'Baisser le prix';

  @override
  String get alertThresholdIncrease => 'Augmenter le prix';

  @override
  String get applianceAdd => 'Ajouter';

  @override
  String get applianceNewTitle => 'Ajouter un appareil';

  @override
  String get applianceNameLabel => 'Nom';

  @override
  String get applianceWattsLabel => 'Watts';

  @override
  String applianceWattsRange(String min, String max) {
    return 'De $min à $max W';
  }

  @override
  String get applianceRunLabel => 'Durée de fonctionnement';

  @override
  String get applianceSave => 'Enregistrer';

  @override
  String get widgetCheapestToday => 'Le moins cher aujourd\'hui';

  @override
  String get countdownStart => 'Suivre sur l\'écran verrouillé';

  @override
  String get countdownStop => 'Arrêter le suivi';

  @override
  String get countdownWaiting => 'Heures creuses bientôt';

  @override
  String get countdownRunning => 'Heures creuses maintenant';

  @override
  String get ranIt => 'Je l\'ai lancé';

  @override
  String get ranItDone => 'Enregistré';

  @override
  String get thisMonthTitle => 'Ce mois-ci';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lancements enregistrés',
      one: '$count lancement enregistré',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Ils ont coûté $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved € de moins qu\'aux pires heures';
  }

  @override
  String get thisMonthBasis =>
      'Par rapport au créneau le plus cher de même durée, chaque jour';

  @override
  String get yourTariffTitle => 'Votre tarif';

  @override
  String get yourTariffInvite =>
      'Dites-nous ce que vous payez et nous le comparerons au PVPC.';

  @override
  String get yourTariffNotEnough => 'Pas encore assez de jours pour comparer.';

  @override
  String get yourTariffAdd => 'Ajouter mon tarif';

  @override
  String get yourTariffEdit => 'Modifier';

  @override
  String yourTariffDearer(String gap) {
    return 'Le vôtre coûte $gap €/kWh de plus';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Le vôtre coûte $gap €/kWh de moins';
  }

  @override
  String get yourTariffLevel => 'Les deux sont au coude à coude';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Le vôtre $mine, PVPC $market, par kWh hors taxes';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Sur $days jours, en supposant la même consommation chaque heure';
  }

  @override
  String get yourTariffSheetTitle => 'Ce que vous payez';

  @override
  String get yourTariffBanded => 'Trois prix par période';

  @override
  String get yourTariffBandedHint => 'Pour un contrat 2.0TD';

  @override
  String get yourTariffFlat => 'Prix par kWh';

  @override
  String get yourTariffPunta => 'Pointe (punta)';

  @override
  String get yourTariffLlano => 'Intermédiaire (llano)';

  @override
  String get yourTariffValle => 'Creuse (valle)';

  @override
  String get yourTariffBeforeTax => 'Hors taxes';

  @override
  String get yourTariffForget => 'Oublier mon tarif';

  @override
  String get chargeTitle => 'Recharger la voiture';

  @override
  String get chargeOpen => 'Planifier une recharge';

  @override
  String get chargeSubtitle =>
      'Les heures les moins chères avant votre échéance, même non consécutives.';

  @override
  String get chargeTarget => 'Énergie nécessaire (kWh)';

  @override
  String get chargePower => 'Puissance du chargeur (kW)';

  @override
  String get chargeReadyBy => 'Prêt à';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Apporte $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit en moyenne';
  }

  @override
  String chargeShort(String energy) {
    return 'Il manque $energy kWh d\'ici là';
  }

  @override
  String get sectionPrices => 'Prix';

  @override
  String get seriesLabel => 'Série PVPC';

  @override
  String get seriesMainland => 'Péninsule, Canaries et Baléares';

  @override
  String get seriesMainlandHint => 'Un seul prix publié pour les trois';

  @override
  String get seriesCeutaHint => 'A son propre prix publié';

  @override
  String get generationTitle => 'Le réseau aujourd\'hui';

  @override
  String generationRenewable(String share) {
    return '$share renouvelable';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams par kWh';
  }

  @override
  String get generationDaily =>
      'Pour la journée entière. Les valeurs horaires ne sont pas publiées.';

  @override
  String get sharePlan => 'Partager le plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance : de $from à $to, environ $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'L\'heure la moins chère demain';

  @override
  String get alertTomorrowHint => 'Le soir de la publication';

  @override
  String get digestTitle => 'Votre semaine';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lancements, $cost €.',
      one: '$count lancement, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days jours d\'affilée.';
  }

  @override
  String get digestSwitch => 'Résumé hebdomadaire';

  @override
  String get digestHint => 'Le dimanche soir, ce que vous avez lancé';

  @override
  String get updateTitle => 'Une nouvelle version est disponible';

  @override
  String get updateBody =>
      'Cette version n\'est plus la plus récente. La mise à jour apporte les derniers correctifs et améliorations.';

  @override
  String updateVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get updateLater => 'Plus tard';

  @override
  String get tomorrowAverageLabel => 'Demain, en moyenne';

  @override
  String tomorrowPendingValue(String time) {
    return 'Après $time';
  }

  @override
  String get tomorrowPendingDetail =>
      'Dès la publication des prix du lendemain';

  @override
  String tomorrowBelow(String percent) {
    return '$percent % moins cher qu\'aujourd\'hui';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent % plus cher qu\'aujourd\'hui';
  }

  @override
  String get tomorrowLevel => 'À peu près comme aujourd\'hui';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Le moins cher : $period';
  }

  @override
  String get windowCostLabel => 'Coûte environ';

  @override
  String get windowSavingLabel => 'Économise environ';

  @override
  String get windowSavingDetail => 'par rapport au créneau le plus cher';

  @override
  String get quietHoursTitle => 'Heures calmes';

  @override
  String get quietHoursHint =>
      'Les alertes arrivent quand même, sans son ni vibration';

  @override
  String get quietHoursFrom => 'De';

  @override
  String get quietHoursUntil => 'Jusqu\'à';

  @override
  String get notificationShow => 'Afficher';

  @override
  String startNowUntil(String end) {
    return 'Démarrez maintenant, bon marché jusqu\'à $end';
  }

  @override
  String get cheapestStillToCome => 'Le moins cher à venir';

  @override
  String get pricesIncludeTax =>
      'Les prix affichés sont toutes taxes comprises.';

  @override
  String get compareTaxNote =>
      'Les tarifs sont toutes taxes comprises. Le marché de gros est affiché hors taxes.';

  @override
  String sameAsSourceToday(String source) {
    return 'Aujourd\'hui, les mêmes prix que $source';
  }
}
