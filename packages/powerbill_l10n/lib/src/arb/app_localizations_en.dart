// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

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
    return '$cost $currency (incl. tax)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. tax)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'from $fromString to $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Settings';

  @override
  String get openSourceLicenses => 'Open Source Licenses';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. All rights reserved.';

  @override
  String get detailBrief =>
      'PowerBill is a powerful tool for managing and analyzing your energy consumption. It provides detailed insights into your energy usage patterns, helping you make informed decisions about your energy consumption.';

  @override
  String get language => 'Language';

  @override
  String get ukrainian => 'Ukraine';

  @override
  String get polish => 'Poland';

  @override
  String get unitedKingdom => 'United Kingdom';

  @override
  String get valencian => 'Valencian';

  @override
  String get catalan => 'Catalan';

  @override
  String get asturian => 'Asturian';

  @override
  String get basque => 'Basque';

  @override
  String get galician => 'Galician';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italy';

  @override
  String get spain => 'Spain';

  @override
  String get germany => 'Germany';

  @override
  String get france => 'France';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Russia';

  @override
  String get japan => 'Japan';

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
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Sweden';

  @override
  String get norway => 'Norway';

  @override
  String get denmark => 'Denmark';

  @override
  String get finland => 'Finland';

  @override
  String get iceland => 'Iceland';

  @override
  String get turkey => 'Turkey';

  @override
  String get belgium => 'Belgium';

  @override
  String get switzerland => 'Switzerland';

  @override
  String get poland => 'Poland';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thailand';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'South Korea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Netherlands';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get selectLanguage => 'Select language';

  @override
  String get theme => 'Theme';

  @override
  String get changeTheme => 'Change theme';

  @override
  String get selectTheme => 'Select theme';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Change font';

  @override
  String get selectFont => 'Select font';

  @override
  String get colorBlindness => 'Color vision';

  @override
  String get selectColorBlindness => 'Select color blindness mode';

  @override
  String get changeColorBlindness => 'Change color blindness mode';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Change color';

  @override
  String get selectColor => 'Select color';

  @override
  String get none => 'None';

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
      'Notification settings could not be reached. They will be retried the next time you open this screen.';

  @override
  String get peakTime => 'Peak time';

  @override
  String get detailPeakTime => 'Cost is higher than the average cost.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Data Collection and Usage';

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Decline';

  @override
  String get update => 'Update';

  @override
  String get dayPrices => 'The day\'s prices';

  @override
  String get chronologicalPrice => 'Chronological price';

  @override
  String get history => 'History';

  @override
  String get historySubtitle =>
      'Browse past days. Tap one to see the full breakdown.';

  @override
  String get monthAverage => 'Month average';

  @override
  String get cheapestDay => 'Cheapest day';

  @override
  String get dearestDay => 'Priciest day';

  @override
  String get noHistoryForMonth => 'No prices published for this month.';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get todayBadge => 'Today';

  @override
  String get cheaperLegend => 'Cheaper';

  @override
  String get dearerLegend => 'Pricier';

  @override
  String get bestHours => 'Best hours';

  @override
  String get bestHoursSubtitle => 'The cheapest time to run it';

  @override
  String get compareSources => 'Compare';

  @override
  String get compareSourcesSubtitle => 'Regulated tariff vs wholesale market';

  @override
  String get washingMachine => 'Washing machine';

  @override
  String get dishwasher => 'Dishwasher';

  @override
  String get tumbleDryer => 'Tumble dryer';

  @override
  String get waterHeater => 'Water heater';

  @override
  String get electricCar => 'Electric car';

  @override
  String recommendedSlot(String start) {
    return 'Start at $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start to $end';
  }

  @override
  String durationHours(String hours) {
    return '${hours}h';
  }

  @override
  String estimatedCost(String cost) {
    return 'About €$cost';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimate, assuming about $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Saves about €$amount against the priciest slot';
  }

  @override
  String get otherGoodSlots => 'Other good times';

  @override
  String get tomorrowBadge => 'Tomorrow';

  @override
  String get paidToUse => 'Price goes negative in this window';

  @override
  String get noWindowAvailable =>
      'Not enough published hours left today for this one. Try a shorter load, or check back once tomorrow\'s prices arrive.';

  @override
  String get noPricesYet => 'No prices cached yet. Reconnect and refresh.';

  @override
  String get averagePriceLabel => 'Average';

  @override
  String get cheapestLabel => 'Cheapest';

  @override
  String get dearestLabel => 'Priciest';

  @override
  String intervalsPublished(int count) {
    return '$count intervals';
  }

  @override
  String get regulatedTariff => 'Regulated';

  @override
  String get wholesaleMarket => 'Wholesale';

  @override
  String get defaultSourceBadge => 'Default';

  @override
  String get noDataPublished => 'Nothing published for this day';

  @override
  String get compareExplainer =>
      'The regulated tariff (PVPC) is what most homes pay. The wholesale market is what generators are paid. It moves further, and can go below zero when solar output is high.';

  @override
  String get retry => 'Try again';

  @override
  String get badRequest => 'That request was not valid.';

  @override
  String get somethingWentWrong => 'Could not reach the price service.';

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
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Frosts the bars so what is behind them shows through. Falls back to solid with Reduce Transparency or Increase Contrast.';

  @override
  String get bandCheap => 'Low';

  @override
  String get bandAverage => 'Average';

  @override
  String get bandAbove => 'High';

  @override
  String get bandTop => 'Peak';

  @override
  String get widgetNoData => 'No prices yet';

  @override
  String get sectionAppearance => 'Appearance';

  @override
  String get sectionNotifications => 'Notifications';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get sectionAbout => 'About';

  @override
  String get nowLabel => 'Now';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get privacyPolicyUnavailable =>
      'The privacy policy could not be loaded. Check your connection and try again.';

  @override
  String get analyticsTitle => 'Help improve PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill has no accounts. We never collect your name, email address or location.';

  @override
  String get analyticsWhat =>
      'If you allow it, we count which screens get opened and how often, tied to a random identifier for this install, never to you.';

  @override
  String get analyticsCrashes =>
      'If you allow it, a crash also sends a report with the app version, language and price series, so we can fix it.';

  @override
  String get analyticsWhy =>
      'It tells us which parts of the app are worth improving. Nothing you do here is shared or sold, and you can change your mind in Settings at any time.';

  @override
  String get analyticsAllow => 'Allow';

  @override
  String get analyticsDecline => 'No thanks';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get addWidget => 'Home screen widget';

  @override
  String get addWidgetAction => 'Add';

  @override
  String get addWidgetIosSteps =>
      'iOS does not let an app add its own widget. Touch and hold the home screen, tap Edit, then Add Widget, and choose PowerBill.';

  @override
  String get gotIt => 'Got it';

  @override
  String get sectionSupport => 'Support';

  @override
  String get rateApp => 'Rate PowerBill';

  @override
  String get reportProblem => 'Report a problem';

  @override
  String get reportEmailSubject => 'PowerBill: problem report';

  @override
  String get reportEmailBody =>
      'Describe what happened, and what you expected instead.\n\n---\nThe lines below help identify the build. Please keep them.\n';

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
      'Get told when the cheapest hour starts, when the best block for a long load begins, or before the price climbs sharply.';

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
  String get saudiArabia => 'Saudi Arabia';

  @override
  String costRenderedWithTax(String price) {
    return '$price (incl. tax)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (excl. tax)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (incl. tax)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (excl. tax)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Today runs from $low to $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Now, $period';
  }

  @override
  String get pricesExcludeTax => 'Prices shown exclude tax.';

  @override
  String get hapticTitle => 'Feel the price?';

  @override
  String get hapticWhat =>
      'Hold the price on the dashboard and PowerBill taps out today\'s level in Morse, one short letter, under a second.';

  @override
  String get hapticWhy =>
      'The level is otherwise carried by a colour, a word and a bar, all of which want eyes. This is the same fact through touch, so you can check on the way out of the door.';

  @override
  String get hapticEnable => 'Turn it on';

  @override
  String get hapticSkip => 'Not now';

  @override
  String get hapticSetting => 'Haptic price cue';

  @override
  String get alertCheapestHourTitle => 'Cheapest hour';

  @override
  String get alertCheapestHourBody =>
      'The cheapest hour of the day starts now.';

  @override
  String get alertCheapestWindowTitle => 'Cheapest stretch';

  @override
  String get alertCheapestWindowBody =>
      'The best block for a washing machine or dryer starts now.';

  @override
  String get alertPriceSpikeTitle => 'Price about to rise';

  @override
  String get alertPriceSpikeBody =>
      'The price climbs sharply in the next hour.';

  @override
  String get alertBelowThresholdTitle => 'Below your price';

  @override
  String get alertBelowThresholdBody =>
      'The price has dropped to the figure you set.';

  @override
  String get alertThresholdDecrease => 'Lower the price';

  @override
  String get alertThresholdIncrease => 'Raise the price';

  @override
  String get applianceAdd => 'Add';

  @override
  String get applianceNewTitle => 'Add an appliance';

  @override
  String get applianceNameLabel => 'Name';

  @override
  String get applianceWattsLabel => 'Watts';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min to $max W';
  }

  @override
  String get applianceRunLabel => 'How long it runs';

  @override
  String get applianceSave => 'Save';

  @override
  String get widgetCheapestToday => 'Cheapest today';

  @override
  String get countdownStart => 'Track on lock screen';

  @override
  String get countdownStop => 'Stop tracking';

  @override
  String get countdownWaiting => 'Cheap hours coming';

  @override
  String get countdownRunning => 'Cheap hours now';

  @override
  String get ranIt => 'I ran it';

  @override
  String get ranItDone => 'Recorded';

  @override
  String get thisMonthTitle => 'This month';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs recorded',
      one: '$count run recorded',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'They came to €$cost';
  }

  @override
  String thisMonthSaved(String saved) {
    return '€$saved less than the worst hours';
  }

  @override
  String get thisMonthBasis =>
      'Against the dearest slot of the same length, each day';

  @override
  String get yourTariffTitle => 'Your tariff';

  @override
  String get yourTariffInvite =>
      'Tell the app what you pay and it will compare it with PVPC.';

  @override
  String get yourTariffNotEnough => 'Not enough days cached yet to compare.';

  @override
  String get yourTariffAdd => 'Add my tariff';

  @override
  String get yourTariffEdit => 'Edit';

  @override
  String yourTariffDearer(String gap) {
    return 'Yours costs $gap €/kWh more';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Yours costs $gap €/kWh less';
  }

  @override
  String get yourTariffLevel => 'The two are level';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Yours $mine, PVPC $market, per kWh before tax';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Over $days days, assuming the same use every hour';
  }

  @override
  String get yourTariffSheetTitle => 'What you pay';

  @override
  String get yourTariffBanded => 'Three prices by band';

  @override
  String get yourTariffBandedHint => 'For a 2.0TD contract';

  @override
  String get yourTariffFlat => 'Price per kWh';

  @override
  String get yourTariffPunta => 'Peak (punta)';

  @override
  String get yourTariffLlano => 'Mid (llano)';

  @override
  String get yourTariffValle => 'Off-peak (valle)';

  @override
  String get yourTariffBeforeTax => 'Before tax';

  @override
  String get yourTariffForget => 'Forget my tariff';

  @override
  String get chargeTitle => 'Charge the car';

  @override
  String get chargeOpen => 'Plan a charge';

  @override
  String get chargeSubtitle =>
      'The cheapest hours before your deadline, even if they are not in a row.';

  @override
  String get chargeTarget => 'Energy needed (kWh)';

  @override
  String get chargePower => 'Charger power (kW)';

  @override
  String get chargeReadyBy => 'Ready by';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Delivers $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit on average';
  }

  @override
  String chargeShort(String energy) {
    return '$energy kWh short by then';
  }

  @override
  String get sectionPrices => 'Prices';

  @override
  String get seriesLabel => 'PVPC series';

  @override
  String get seriesMainland => 'Peninsula, Canarias and Baleares';

  @override
  String get seriesMainlandHint => 'One published price for all three';

  @override
  String get seriesCeutaHint => 'Its own published price';

  @override
  String get generationTitle => 'Today\'s grid';

  @override
  String generationRenewable(String share) {
    return '$share renewable';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily =>
      'For the whole day. Hourly figures are not published.';

  @override
  String get sharePlan => 'Share the plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: $from to $to, about €$cost';
  }

  @override
  String get alertTomorrowSwitch => 'Tomorrow\'s cheapest hour';

  @override
  String get alertTomorrowHint => 'Told the evening the day ahead is published';

  @override
  String get digestTitle => 'Your week';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs, €$cost.',
      one: '$count run, €$cost.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days days in a row.';
  }

  @override
  String get digestSwitch => 'Weekly summary';

  @override
  String get digestHint => 'A Sunday evening look at what you ran';

  @override
  String get updateTitle => 'A new version is available';

  @override
  String get updateBody =>
      'This build is no longer the newest one. Updating brings the latest fixes and corrections.';

  @override
  String updateVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updateNow => 'Update';

  @override
  String get updateLater => 'Later';

  @override
  String get tomorrowAverageLabel => 'Tomorrow, on average';

  @override
  String tomorrowPendingValue(String time) {
    return 'After $time';
  }

  @override
  String get tomorrowPendingDetail => 'When the day-ahead prices are published';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% below today';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% above today';
  }

  @override
  String get tomorrowLevel => 'About the same as today';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Cheapest at $period';
  }

  @override
  String get windowCostLabel => 'Costs about';

  @override
  String get windowSavingLabel => 'Saves about';

  @override
  String get windowSavingDetail => 'against the priciest slot';

  @override
  String get quietHoursTitle => 'Quiet hours';

  @override
  String get quietHoursHint =>
      'Alerts still arrive, without sound or vibration';

  @override
  String get quietHoursFrom => 'From';

  @override
  String get quietHoursUntil => 'Until';

  @override
  String get notificationShow => 'Show';

  @override
  String startNowUntil(String end) {
    return 'Start now, cheap until $end';
  }

  @override
  String get cheapestStillToCome => 'Cheapest still to come';

  @override
  String get pricesIncludeTax => 'Prices shown include tax.';

  @override
  String get compareTaxNote =>
      'Tariff prices include tax. The wholesale market is shown before tax.';

  @override
  String sameAsSourceToday(String source) {
    return 'Same prices as $source today';
  }
}

/// The translations for English (`en_EN`).
class AppLocalizationsEnEn extends AppLocalizationsEn {
  AppLocalizationsEnEn() : super('en_EN');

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
    return '$cost $currency (incl. tax)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. tax)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'from $fromString to $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Settings';

  @override
  String get openSourceLicenses => 'Open Source Licenses';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. All rights reserved.';

  @override
  String get detailBrief =>
      'PowerBill is a powerful tool for managing and analyzing your energy consumption. It provides detailed insights into your energy usage patterns, helping you make informed decisions about your energy consumption.';

  @override
  String get language => 'Language';

  @override
  String get ukrainian => 'Ukraine';

  @override
  String get polish => 'Poland';

  @override
  String get unitedKingdom => 'United Kingdom';

  @override
  String get valencian => 'Valencian';

  @override
  String get catalan => 'Catalan';

  @override
  String get asturian => 'Asturian';

  @override
  String get basque => 'Basque';

  @override
  String get galician => 'Galician';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italy';

  @override
  String get spain => 'Spain';

  @override
  String get germany => 'Germany';

  @override
  String get france => 'France';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Russia';

  @override
  String get japan => 'Japan';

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
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Sweden';

  @override
  String get norway => 'Norway';

  @override
  String get denmark => 'Denmark';

  @override
  String get finland => 'Finland';

  @override
  String get iceland => 'Iceland';

  @override
  String get turkey => 'Turkey';

  @override
  String get belgium => 'Belgium';

  @override
  String get switzerland => 'Switzerland';

  @override
  String get poland => 'Poland';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thailand';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'South Korea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Netherlands';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get selectLanguage => 'Select language';

  @override
  String get theme => 'Theme';

  @override
  String get changeTheme => 'Change theme';

  @override
  String get selectTheme => 'Select theme';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Change font';

  @override
  String get selectFont => 'Select font';

  @override
  String get colorBlindness => 'Color vision';

  @override
  String get selectColorBlindness => 'Select color blindness mode';

  @override
  String get changeColorBlindness => 'Change color blindness mode';

  @override
  String get color => 'Color';

  @override
  String get changeColor => 'Change color';

  @override
  String get selectColor => 'Select color';

  @override
  String get none => 'None';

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
      'Notification settings could not be reached. They will be retried the next time you open this screen.';

  @override
  String get peakTime => 'Peak time';

  @override
  String get detailPeakTime => 'Cost is higher than the average cost.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Data Collection and Usage';

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Decline';

  @override
  String get update => 'Update';

  @override
  String get dayPrices => 'The day\'s prices';

  @override
  String get chronologicalPrice => 'Chronological price';

  @override
  String get history => 'History';

  @override
  String get historySubtitle =>
      'Browse past days. Tap one to see the full breakdown.';

  @override
  String get monthAverage => 'Month average';

  @override
  String get cheapestDay => 'Cheapest day';

  @override
  String get dearestDay => 'Priciest day';

  @override
  String get noHistoryForMonth => 'No prices published for this month.';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get todayBadge => 'Today';

  @override
  String get cheaperLegend => 'Cheaper';

  @override
  String get dearerLegend => 'Pricier';

  @override
  String get bestHours => 'Best hours';

  @override
  String get bestHoursSubtitle => 'The cheapest time to run it';

  @override
  String get compareSources => 'Compare';

  @override
  String get compareSourcesSubtitle => 'Regulated tariff vs wholesale market';

  @override
  String get washingMachine => 'Washing machine';

  @override
  String get dishwasher => 'Dishwasher';

  @override
  String get tumbleDryer => 'Tumble dryer';

  @override
  String get waterHeater => 'Water heater';

  @override
  String get electricCar => 'Electric car';

  @override
  String recommendedSlot(String start) {
    return 'Start at $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start to $end';
  }

  @override
  String durationHours(String hours) {
    return '${hours}h';
  }

  @override
  String estimatedCost(String cost) {
    return 'About €$cost';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimate, assuming about $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Saves about €$amount against the priciest slot';
  }

  @override
  String get otherGoodSlots => 'Other good times';

  @override
  String get tomorrowBadge => 'Tomorrow';

  @override
  String get paidToUse => 'Price goes negative in this window';

  @override
  String get noWindowAvailable =>
      'Not enough published hours left today for this one. Try a shorter load, or check back once tomorrow\'s prices arrive.';

  @override
  String get noPricesYet => 'No prices cached yet. Reconnect and refresh.';

  @override
  String get averagePriceLabel => 'Average';

  @override
  String get cheapestLabel => 'Cheapest';

  @override
  String get dearestLabel => 'Priciest';

  @override
  String intervalsPublished(int count) {
    return '$count intervals';
  }

  @override
  String get regulatedTariff => 'Regulated';

  @override
  String get wholesaleMarket => 'Wholesale';

  @override
  String get defaultSourceBadge => 'Default';

  @override
  String get noDataPublished => 'Nothing published for this day';

  @override
  String get compareExplainer =>
      'The regulated tariff (PVPC) is what most homes pay. The wholesale market is what generators are paid. It moves further, and can go below zero when solar output is high.';

  @override
  String get retry => 'Try again';

  @override
  String get badRequest => 'That request was not valid.';

  @override
  String get somethingWentWrong => 'Could not reach the price service.';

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
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Frosts the bars so what is behind them shows through. Falls back to solid with Reduce Transparency or Increase Contrast.';

  @override
  String get bandCheap => 'Low';

  @override
  String get bandAverage => 'Average';

  @override
  String get bandAbove => 'High';

  @override
  String get bandTop => 'Peak';

  @override
  String get widgetNoData => 'No prices yet';

  @override
  String get sectionAppearance => 'Appearance';

  @override
  String get sectionNotifications => 'Notifications';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get sectionAbout => 'About';

  @override
  String get nowLabel => 'Now';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get privacyPolicyUnavailable =>
      'The privacy policy could not be loaded. Check your connection and try again.';

  @override
  String get analyticsTitle => 'Help improve PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill has no accounts. We never collect your name, email address or location.';

  @override
  String get analyticsWhat =>
      'If you allow it, we count which screens get opened and how often, tied to a random identifier for this install, never to you.';

  @override
  String get analyticsCrashes =>
      'If you allow it, a crash also sends a report with the app version, language and price series, so we can fix it.';

  @override
  String get analyticsWhy =>
      'It tells us which parts of the app are worth improving. Nothing you do here is shared or sold, and you can change your mind in Settings at any time.';

  @override
  String get analyticsAllow => 'Allow';

  @override
  String get analyticsDecline => 'No thanks';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get addWidget => 'Home screen widget';

  @override
  String get addWidgetAction => 'Add';

  @override
  String get addWidgetIosSteps =>
      'iOS does not let an app add its own widget. Touch and hold the home screen, tap Edit, then Add Widget, and choose PowerBill.';

  @override
  String get gotIt => 'Got it';

  @override
  String get sectionSupport => 'Support';

  @override
  String get rateApp => 'Rate PowerBill';

  @override
  String get reportProblem => 'Report a problem';

  @override
  String get reportEmailSubject => 'PowerBill: problem report';

  @override
  String get reportEmailBody =>
      'Describe what happened, and what you expected instead.\n\n---\nThe lines below help identify the build. Please keep them.\n';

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
      'Get told when the cheapest hour starts, when the best block for a long load begins, or before the price climbs sharply.';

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
  String get saudiArabia => 'Saudi Arabia';

  @override
  String costRenderedWithTax(String price) {
    return '$price (incl. tax)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (excl. tax)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (incl. tax)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (excl. tax)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Today runs from $low to $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Now, $period';
  }

  @override
  String get pricesExcludeTax => 'Prices shown exclude tax.';

  @override
  String get hapticTitle => 'Feel the price?';

  @override
  String get hapticWhat =>
      'Hold the price on the dashboard and PowerBill taps out today\'s level in Morse, one short letter, under a second.';

  @override
  String get hapticWhy =>
      'The level is otherwise carried by a colour, a word and a bar, all of which want eyes. This is the same fact through touch, so you can check on the way out of the door.';

  @override
  String get hapticEnable => 'Turn it on';

  @override
  String get hapticSkip => 'Not now';

  @override
  String get hapticSetting => 'Haptic price cue';

  @override
  String get alertCheapestHourTitle => 'Cheapest hour';

  @override
  String get alertCheapestHourBody =>
      'The cheapest hour of the day starts now.';

  @override
  String get alertCheapestWindowTitle => 'Cheapest stretch';

  @override
  String get alertCheapestWindowBody =>
      'The best block for a washing machine or dryer starts now.';

  @override
  String get alertPriceSpikeTitle => 'Price about to rise';

  @override
  String get alertPriceSpikeBody =>
      'The price climbs sharply in the next hour.';

  @override
  String get alertBelowThresholdTitle => 'Below your price';

  @override
  String get alertBelowThresholdBody =>
      'The price has dropped to the figure you set.';

  @override
  String get alertThresholdDecrease => 'Lower the price';

  @override
  String get alertThresholdIncrease => 'Raise the price';

  @override
  String get applianceAdd => 'Add';

  @override
  String get applianceNewTitle => 'Add an appliance';

  @override
  String get applianceNameLabel => 'Name';

  @override
  String get applianceWattsLabel => 'Watts';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min to $max W';
  }

  @override
  String get applianceRunLabel => 'How long it runs';

  @override
  String get applianceSave => 'Save';

  @override
  String get widgetCheapestToday => 'Cheapest today';

  @override
  String get countdownStart => 'Track on lock screen';

  @override
  String get countdownStop => 'Stop tracking';

  @override
  String get countdownWaiting => 'Cheap hours coming';

  @override
  String get countdownRunning => 'Cheap hours now';

  @override
  String get ranIt => 'I ran it';

  @override
  String get ranItDone => 'Recorded';

  @override
  String get thisMonthTitle => 'This month';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs recorded',
      one: '$count run recorded',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'They came to €$cost';
  }

  @override
  String thisMonthSaved(String saved) {
    return '€$saved less than the worst hours';
  }

  @override
  String get thisMonthBasis =>
      'Against the dearest slot of the same length, each day';

  @override
  String get yourTariffTitle => 'Your tariff';

  @override
  String get yourTariffInvite =>
      'Tell the app what you pay and it will compare it with PVPC.';

  @override
  String get yourTariffNotEnough => 'Not enough days cached yet to compare.';

  @override
  String get yourTariffAdd => 'Add my tariff';

  @override
  String get yourTariffEdit => 'Edit';

  @override
  String yourTariffDearer(String gap) {
    return 'Yours costs $gap €/kWh more';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Yours costs $gap €/kWh less';
  }

  @override
  String get yourTariffLevel => 'The two are level';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Yours $mine, PVPC $market, per kWh before tax';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Over $days days, assuming the same use every hour';
  }

  @override
  String get yourTariffSheetTitle => 'What you pay';

  @override
  String get yourTariffBanded => 'Three prices by band';

  @override
  String get yourTariffBandedHint => 'For a 2.0TD contract';

  @override
  String get yourTariffFlat => 'Price per kWh';

  @override
  String get yourTariffPunta => 'Peak (punta)';

  @override
  String get yourTariffLlano => 'Mid (llano)';

  @override
  String get yourTariffValle => 'Off-peak (valle)';

  @override
  String get yourTariffBeforeTax => 'Before tax';

  @override
  String get yourTariffForget => 'Forget my tariff';

  @override
  String get chargeTitle => 'Charge the car';

  @override
  String get chargeOpen => 'Plan a charge';

  @override
  String get chargeSubtitle =>
      'The cheapest hours before your deadline, even if they are not in a row.';

  @override
  String get chargeTarget => 'Energy needed (kWh)';

  @override
  String get chargePower => 'Charger power (kW)';

  @override
  String get chargeReadyBy => 'Ready by';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Delivers $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit on average';
  }

  @override
  String chargeShort(String energy) {
    return '$energy kWh short by then';
  }

  @override
  String get sectionPrices => 'Prices';

  @override
  String get seriesLabel => 'PVPC series';

  @override
  String get seriesMainland => 'Peninsula, Canarias and Baleares';

  @override
  String get seriesMainlandHint => 'One published price for all three';

  @override
  String get seriesCeutaHint => 'Its own published price';

  @override
  String get generationTitle => 'Today\'s grid';

  @override
  String generationRenewable(String share) {
    return '$share renewable';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily =>
      'For the whole day. Hourly figures are not published.';

  @override
  String get sharePlan => 'Share the plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: $from to $to, about €$cost';
  }

  @override
  String get alertTomorrowSwitch => 'Tomorrow\'s cheapest hour';

  @override
  String get alertTomorrowHint => 'Told the evening the day ahead is published';

  @override
  String get digestTitle => 'Your week';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs, €$cost.',
      one: '$count run, €$cost.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days days in a row.';
  }

  @override
  String get digestSwitch => 'Weekly summary';

  @override
  String get digestHint => 'A Sunday evening look at what you ran';

  @override
  String get updateTitle => 'A new version is available';

  @override
  String get updateBody =>
      'This build is no longer the newest one. Updating brings the latest fixes and corrections.';

  @override
  String updateVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updateNow => 'Update';

  @override
  String get updateLater => 'Later';

  @override
  String get tomorrowAverageLabel => 'Tomorrow, on average';

  @override
  String tomorrowPendingValue(String time) {
    return 'After $time';
  }

  @override
  String get tomorrowPendingDetail => 'When the day-ahead prices are published';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% below today';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% above today';
  }

  @override
  String get tomorrowLevel => 'About the same as today';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Cheapest at $period';
  }

  @override
  String get windowCostLabel => 'Costs about';

  @override
  String get windowSavingLabel => 'Saves about';

  @override
  String get windowSavingDetail => 'against the priciest slot';

  @override
  String get quietHoursTitle => 'Quiet hours';

  @override
  String get quietHoursHint =>
      'Alerts still arrive, without sound or vibration';

  @override
  String get quietHoursFrom => 'From';

  @override
  String get quietHoursUntil => 'Until';

  @override
  String get notificationShow => 'Show';

  @override
  String startNowUntil(String end) {
    return 'Start now, cheap until $end';
  }

  @override
  String get cheapestStillToCome => 'Cheapest still to come';

  @override
  String get pricesIncludeTax => 'Prices shown include tax.';

  @override
  String get compareTaxNote =>
      'Tariff prices include tax. The wholesale market is shown before tax.';

  @override
  String sameAsSourceToday(String source) {
    return 'Same prices as $source today';
  }
}

/// The translations for English, as used in the United Kingdom (`en_GB`).
class AppLocalizationsEnGb extends AppLocalizationsEn {
  AppLocalizationsEnGb() : super('en_GB');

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
    return '$cost $currency (incl. VAT)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (excl. VAT)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'from $fromString to $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'Settings';

  @override
  String get openSourceLicenses => 'Open Source Licences';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. All rights reserved.';

  @override
  String get detailBrief =>
      'PowerBill is a powerful tool for managing and analysing your energy consumption. It provides detailed insights into your energy usage patterns, helping you make informed decisions about your energy consumption.';

  @override
  String get language => 'Language';

  @override
  String get ukrainian => 'Ukraine';

  @override
  String get polish => 'Poland';

  @override
  String get unitedKingdom => 'United Kingdom';

  @override
  String get valencian => 'Valencian';

  @override
  String get catalan => 'Catalan';

  @override
  String get asturian => 'Asturian';

  @override
  String get basque => 'Basque';

  @override
  String get galician => 'Galician';

  @override
  String get usa => 'USA';

  @override
  String get italy => 'Italy';

  @override
  String get spain => 'Spain';

  @override
  String get germany => 'Germany';

  @override
  String get france => 'France';

  @override
  String get portugal => 'Portugal';

  @override
  String get russia => 'Russia';

  @override
  String get japan => 'Japan';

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
  String get suriname => 'Suriname';

  @override
  String get sweden => 'Sweden';

  @override
  String get norway => 'Norway';

  @override
  String get denmark => 'Denmark';

  @override
  String get finland => 'Finland';

  @override
  String get iceland => 'Iceland';

  @override
  String get turkey => 'Turkey';

  @override
  String get belgium => 'Belgium';

  @override
  String get switzerland => 'Switzerland';

  @override
  String get poland => 'Poland';

  @override
  String get canada => 'Canada';

  @override
  String get thailand => 'Thailand';

  @override
  String get vietnam => 'Vietnam';

  @override
  String get southKorea => 'South Korea';

  @override
  String get taiwan => 'Taiwan';

  @override
  String get indonesia => 'Indonesia';

  @override
  String get netherlands => 'Netherlands';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get selectLanguage => 'Select language';

  @override
  String get theme => 'Theme';

  @override
  String get changeTheme => 'Change theme';

  @override
  String get selectTheme => 'Select theme';

  @override
  String get font => 'Font';

  @override
  String get changeFont => 'Change font';

  @override
  String get selectFont => 'Select font';

  @override
  String get colorBlindness => 'Colour vision';

  @override
  String get selectColorBlindness => 'Select colour blindness mode';

  @override
  String get changeColorBlindness => 'Change colour blindness mode';

  @override
  String get color => 'Colour';

  @override
  String get changeColor => 'Change colour';

  @override
  String get selectColor => 'Select colour';

  @override
  String get none => 'None';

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
      'Notification settings could not be reached. They will be retried the next time you open this screen.';

  @override
  String get peakTime => 'Peak time';

  @override
  String get detailPeakTime => 'Cost is higher than the average cost.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Data Collection and Usage';

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Decline';

  @override
  String get update => 'Update';

  @override
  String get dayPrices => 'The day\'s prices';

  @override
  String get chronologicalPrice => 'Chronological price';

  @override
  String get history => 'History';

  @override
  String get historySubtitle =>
      'Browse past days. Tap one to see the full breakdown.';

  @override
  String get monthAverage => 'Month average';

  @override
  String get cheapestDay => 'Cheapest day';

  @override
  String get dearestDay => 'Priciest day';

  @override
  String get noHistoryForMonth => 'No prices published for this month.';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get todayBadge => 'Today';

  @override
  String get cheaperLegend => 'Cheaper';

  @override
  String get dearerLegend => 'Pricier';

  @override
  String get bestHours => 'Best hours';

  @override
  String get bestHoursSubtitle => 'The cheapest time to run it';

  @override
  String get compareSources => 'Compare';

  @override
  String get compareSourcesSubtitle => 'Regulated tariff vs wholesale market';

  @override
  String get washingMachine => 'Washing machine';

  @override
  String get dishwasher => 'Dishwasher';

  @override
  String get tumbleDryer => 'Tumble dryer';

  @override
  String get waterHeater => 'Water heater';

  @override
  String get electricCar => 'Electric car';

  @override
  String recommendedSlot(String start) {
    return 'Start at $start';
  }

  @override
  String slotRange(String start, String end) {
    return '$start to $end';
  }

  @override
  String durationHours(String hours) {
    return '${hours}h';
  }

  @override
  String estimatedCost(String cost) {
    return 'About €$cost';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimate, assuming about $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Saves about €$amount against the priciest slot';
  }

  @override
  String get otherGoodSlots => 'Other good times';

  @override
  String get tomorrowBadge => 'Tomorrow';

  @override
  String get paidToUse => 'Price goes negative in this window';

  @override
  String get noWindowAvailable =>
      'Not enough published hours left today for this one. Try a shorter load, or check back once tomorrow\'s prices arrive.';

  @override
  String get noPricesYet => 'No prices cached yet. Reconnect and refresh.';

  @override
  String get averagePriceLabel => 'Average';

  @override
  String get cheapestLabel => 'Cheapest';

  @override
  String get dearestLabel => 'Priciest';

  @override
  String intervalsPublished(int count) {
    return '$count intervals';
  }

  @override
  String get regulatedTariff => 'Regulated';

  @override
  String get wholesaleMarket => 'Wholesale';

  @override
  String get defaultSourceBadge => 'Default';

  @override
  String get noDataPublished => 'Nothing published for this day';

  @override
  String get compareExplainer =>
      'The regulated tariff (PVPC) is what most homes pay. The wholesale market is what generators are paid. It moves further, and can go below zero when solar output is high.';

  @override
  String get retry => 'Try again';

  @override
  String get badRequest => 'That request was not valid.';

  @override
  String get somethingWentWrong => 'Could not reach the price service.';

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
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'Frosts the bars so what is behind them shows through. Falls back to solid with Reduce Transparency or Increase Contrast.';

  @override
  String get bandCheap => 'Low';

  @override
  String get bandAverage => 'Average';

  @override
  String get bandAbove => 'High';

  @override
  String get bandTop => 'Peak';

  @override
  String get widgetNoData => 'No prices yet';

  @override
  String get sectionAppearance => 'Appearance';

  @override
  String get sectionNotifications => 'Notifications';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get sectionAbout => 'About';

  @override
  String get nowLabel => 'Now';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get privacyPolicyUnavailable =>
      'The privacy policy could not be loaded. Check your connection and try again.';

  @override
  String get analyticsTitle => 'Help improve PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'PowerBill has no accounts. We never collect your name, email address or location.';

  @override
  String get analyticsWhat =>
      'If you allow it, we count which screens get opened and how often, tied to a random identifier for this install, never to you.';

  @override
  String get analyticsCrashes =>
      'If you allow it, a crash also sends a report with the app version, language and price series, so we can fix it.';

  @override
  String get analyticsWhy =>
      'It tells us which parts of the app are worth improving. Nothing you do here is shared or sold, and you can change your mind in Settings at any time.';

  @override
  String get analyticsAllow => 'Allow';

  @override
  String get analyticsDecline => 'No thanks';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get addWidget => 'Home screen widget';

  @override
  String get addWidgetAction => 'Add';

  @override
  String get addWidgetIosSteps =>
      'iOS does not let an app add its own widget. Touch and hold the home screen, tap Edit, then Add Widget, and choose PowerBill.';

  @override
  String get gotIt => 'Got it';

  @override
  String get sectionSupport => 'Support';

  @override
  String get rateApp => 'Rate PowerBill';

  @override
  String get reportProblem => 'Report a problem';

  @override
  String get reportEmailSubject => 'PowerBill: problem report';

  @override
  String get reportEmailBody =>
      'Describe what happened, and what you expected instead.\n\n---\nThe lines below help identify the build. Please keep them.\n';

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
      'Get told when the cheapest hour starts, when the best block for a long load begins, or before the price climbs sharply.';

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
  String get saudiArabia => 'Saudi Arabia';

  @override
  String costRenderedWithTax(String price) {
    return '$price (incl. VAT)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (excl. VAT)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (incl. VAT)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (excl. VAT)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Today runs from $low to $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Now, $period';
  }

  @override
  String get pricesExcludeTax => 'Prices shown exclude tax.';

  @override
  String get hapticTitle => 'Feel the price?';

  @override
  String get hapticWhat =>
      'Hold the price on the dashboard and PowerBill taps out today\'s level in Morse, one short letter, under a second.';

  @override
  String get hapticWhy =>
      'The level is otherwise carried by a colour, a word and a bar, all of which want eyes. This is the same fact through touch, so you can check on the way out of the door.';

  @override
  String get hapticEnable => 'Turn it on';

  @override
  String get hapticSkip => 'Not now';

  @override
  String get hapticSetting => 'Haptic price cue';

  @override
  String get alertCheapestHourTitle => 'Cheapest hour';

  @override
  String get alertCheapestHourBody =>
      'The cheapest hour of the day starts now.';

  @override
  String get alertCheapestWindowTitle => 'Cheapest stretch';

  @override
  String get alertCheapestWindowBody =>
      'The best block for a washing machine or dryer starts now.';

  @override
  String get alertPriceSpikeTitle => 'Price about to rise';

  @override
  String get alertPriceSpikeBody =>
      'The price climbs sharply in the next hour.';

  @override
  String get alertBelowThresholdTitle => 'Below your price';

  @override
  String get alertBelowThresholdBody =>
      'The price has dropped to the figure you set.';

  @override
  String get alertThresholdDecrease => 'Lower the price';

  @override
  String get alertThresholdIncrease => 'Raise the price';

  @override
  String get applianceAdd => 'Add';

  @override
  String get applianceNewTitle => 'Add an appliance';

  @override
  String get applianceNameLabel => 'Name';

  @override
  String get applianceWattsLabel => 'Watts';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min to $max W';
  }

  @override
  String get applianceRunLabel => 'How long it runs';

  @override
  String get applianceSave => 'Save';

  @override
  String get widgetCheapestToday => 'Cheapest today';

  @override
  String get countdownStart => 'Track on lock screen';

  @override
  String get countdownStop => 'Stop tracking';

  @override
  String get countdownWaiting => 'Cheap hours coming';

  @override
  String get countdownRunning => 'Cheap hours now';

  @override
  String get ranIt => 'I ran it';

  @override
  String get ranItDone => 'Recorded';

  @override
  String get thisMonthTitle => 'This month';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs recorded',
      one: '$count run recorded',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'They came to €$cost';
  }

  @override
  String thisMonthSaved(String saved) {
    return '€$saved less than the worst hours';
  }

  @override
  String get thisMonthBasis =>
      'Against the dearest slot of the same length, each day';

  @override
  String get yourTariffTitle => 'Your tariff';

  @override
  String get yourTariffInvite =>
      'Tell the app what you pay and it will compare it with PVPC.';

  @override
  String get yourTariffNotEnough => 'Not enough days cached yet to compare.';

  @override
  String get yourTariffAdd => 'Add my tariff';

  @override
  String get yourTariffEdit => 'Edit';

  @override
  String yourTariffDearer(String gap) {
    return 'Yours costs $gap €/kWh more';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Yours costs $gap €/kWh less';
  }

  @override
  String get yourTariffLevel => 'The two are level';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Yours $mine, PVPC $market, per kWh before tax';
  }

  @override
  String yourTariffBasis(String days) {
    return 'Over $days days, assuming the same use every hour';
  }

  @override
  String get yourTariffSheetTitle => 'What you pay';

  @override
  String get yourTariffBanded => 'Three prices by band';

  @override
  String get yourTariffBandedHint => 'For a 2.0TD contract';

  @override
  String get yourTariffFlat => 'Price per kWh';

  @override
  String get yourTariffPunta => 'Peak (punta)';

  @override
  String get yourTariffLlano => 'Mid (llano)';

  @override
  String get yourTariffValle => 'Off-peak (valle)';

  @override
  String get yourTariffBeforeTax => 'Before tax';

  @override
  String get yourTariffForget => 'Forget my tariff';

  @override
  String get chargeTitle => 'Charge the car';

  @override
  String get chargeOpen => 'Plan a charge';

  @override
  String get chargeSubtitle =>
      'The cheapest hours before your deadline, even if they are not in a row.';

  @override
  String get chargeTarget => 'Energy needed (kWh)';

  @override
  String get chargePower => 'Charger power (kW)';

  @override
  String get chargeReadyBy => 'Ready by';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Delivers $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit on average';
  }

  @override
  String chargeShort(String energy) {
    return '$energy kWh short by then';
  }

  @override
  String get sectionPrices => 'Prices';

  @override
  String get seriesLabel => 'PVPC series';

  @override
  String get seriesMainland => 'Peninsula, Canarias and Baleares';

  @override
  String get seriesMainlandHint => 'One published price for all three';

  @override
  String get seriesCeutaHint => 'Its own published price';

  @override
  String get generationTitle => 'Today\'s grid';

  @override
  String generationRenewable(String share) {
    return '$share renewable';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams per kWh';
  }

  @override
  String get generationDaily =>
      'For the whole day. Hourly figures are not published.';

  @override
  String get sharePlan => 'Share the plan';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: $from to $to, about €$cost';
  }

  @override
  String get alertTomorrowSwitch => 'Tomorrow\'s cheapest hour';

  @override
  String get alertTomorrowHint => 'Told the evening the day ahead is published';

  @override
  String get digestTitle => 'Your week';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs, €$cost.',
      one: '$count run, €$cost.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days days in a row.';
  }

  @override
  String get digestSwitch => 'Weekly summary';

  @override
  String get digestHint => 'A Sunday evening look at what you ran';

  @override
  String get updateTitle => 'A new version is available';

  @override
  String get updateBody =>
      'This build is no longer the newest one. Updating brings the latest fixes and corrections.';

  @override
  String updateVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updateNow => 'Update';

  @override
  String get updateLater => 'Later';

  @override
  String get tomorrowAverageLabel => 'Tomorrow, on average';

  @override
  String tomorrowPendingValue(String time) {
    return 'After $time';
  }

  @override
  String get tomorrowPendingDetail => 'When the day-ahead prices are published';

  @override
  String tomorrowBelow(String percent) {
    return '$percent% below today';
  }

  @override
  String tomorrowAbove(String percent) {
    return '$percent% above today';
  }

  @override
  String get tomorrowLevel => 'About the same as today';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Cheapest at $period';
  }

  @override
  String get windowCostLabel => 'Costs about';

  @override
  String get windowSavingLabel => 'Saves about';

  @override
  String get windowSavingDetail => 'against the priciest slot';

  @override
  String get quietHoursTitle => 'Quiet hours';

  @override
  String get quietHoursHint =>
      'Alerts still arrive, without sound or vibration';

  @override
  String get quietHoursFrom => 'From';

  @override
  String get quietHoursUntil => 'Until';

  @override
  String get notificationShow => 'Show';

  @override
  String startNowUntil(String end) {
    return 'Start now, cheap until $end';
  }

  @override
  String get cheapestStillToCome => 'Cheapest still to come';

  @override
  String get pricesIncludeTax => 'Prices shown include tax.';

  @override
  String get compareTaxNote =>
      'Tariff prices include tax. The wholesale market is shown before tax.';

  @override
  String sameAsSourceToday(String source) {
    return 'Same prices as $source today';
  }
}
