// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'd.MM.yyyy',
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
    return '$cost $currency (с НДС)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (без НДС)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'с $fromString до $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get openSourceLicenses => 'Лицензии открытого исходного кода';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Все права защищены.';

  @override
  String get detailBrief =>
      'PowerBill — это мощный инструмент для управления и анализа потребления энергии. Он предоставляет подробную информацию о ваших моделях потребления энергии, помогая принимать обоснованные решения о вашем энергопотреблении.';

  @override
  String get language => 'Язык';

  @override
  String get ukrainian => 'Украинский';

  @override
  String get polish => 'Польский';

  @override
  String get unitedKingdom => 'Великобритания';

  @override
  String get valencian => 'Валенсийский';

  @override
  String get catalan => 'Каталонский';

  @override
  String get asturian => 'Астурийский';

  @override
  String get basque => 'Баскский';

  @override
  String get galician => 'Галисийский';

  @override
  String get usa => 'США';

  @override
  String get italy => 'Италия';

  @override
  String get spain => 'Испания';

  @override
  String get germany => 'Германия';

  @override
  String get france => 'Франция';

  @override
  String get portugal => 'Португалия';

  @override
  String get russia => 'Россия';

  @override
  String get japan => 'Япония';

  @override
  String get china => 'Китай';

  @override
  String get korea => 'Корея';

  @override
  String get india => 'Индия';

  @override
  String get brazil => 'Бразилия';

  @override
  String get mexico => 'Мексика';

  @override
  String get argentina => 'Аргентина';

  @override
  String get chile => 'Чили';

  @override
  String get colombia => 'Колумбия';

  @override
  String get peru => 'Перу';

  @override
  String get venezuela => 'Венесуэла';

  @override
  String get ecuador => 'Эквадор';

  @override
  String get bolivia => 'Боливия';

  @override
  String get paraguay => 'Парагвай';

  @override
  String get uruguay => 'Уругвай';

  @override
  String get costaRica => 'Коста-Рика';

  @override
  String get panama => 'Панама';

  @override
  String get nicaragua => 'Никарагуа';

  @override
  String get honduras => 'Гондурас';

  @override
  String get elSalvador => 'Эль Сальвадор';

  @override
  String get guatemala => 'Гватемала';

  @override
  String get belize => 'Белиз';

  @override
  String get cuba => 'Куба';

  @override
  String get dominicanRepublic => 'Дом. Респ.';

  @override
  String get puertoRico => 'Пуэрто-Рико';

  @override
  String get haiti => 'Гаити';

  @override
  String get jamaica => 'Ямайка';

  @override
  String get bahamas => 'Багамы';

  @override
  String get barbados => 'Барбадос';

  @override
  String get trinidadAndTobago => 'Тр. и Тоб.';

  @override
  String get guyana => 'Гайана';

  @override
  String get suriname => 'Суринам';

  @override
  String get sweden => 'Швеция';

  @override
  String get norway => 'Норвегия';

  @override
  String get denmark => 'Дания';

  @override
  String get finland => 'Финляндия';

  @override
  String get iceland => 'Исландия';

  @override
  String get turkey => 'Турция';

  @override
  String get belgium => 'Бельгия';

  @override
  String get switzerland => 'Швейцария';

  @override
  String get poland => 'Польша';

  @override
  String get canada => 'Канада';

  @override
  String get thailand => 'Таиланд';

  @override
  String get vietnam => 'Вьетнам';

  @override
  String get southKorea => 'Южная Корея';

  @override
  String get taiwan => 'Тайвань';

  @override
  String get indonesia => 'Индонезия';

  @override
  String get netherlands => 'Нидерланды';

  @override
  String get changeLanguage => 'Изменить язык';

  @override
  String get selectLanguage => 'Выбрать язык';

  @override
  String get theme => 'Тема';

  @override
  String get changeTheme => 'Изменить тему';

  @override
  String get selectTheme => 'Выбрать тему';

  @override
  String get font => 'Шрифт';

  @override
  String get changeFont => 'Изменить шрифт';

  @override
  String get selectFont => 'Выбрать шрифт';

  @override
  String get colorBlindness => 'Режим дальтонизма';

  @override
  String get selectColorBlindness => 'Выбрать режим дальтонизма';

  @override
  String get changeColorBlindness => 'Изменить режим дальтонизма';

  @override
  String get color => 'Цвет';

  @override
  String get changeColor => 'Изменить цвет';

  @override
  String get selectColor => 'Выбрать цвет';

  @override
  String get none => 'Нет';

  @override
  String get protanopia => 'Протанопия';

  @override
  String get deuteranopia => 'Дейтеранопия';

  @override
  String get tritanopia => 'Тританопия';

  @override
  String get achromatopsia => 'Ахроматопсия';

  @override
  String get achromatomaly => 'Ахроматомалия';

  @override
  String get tritanomaly => 'Тританомалия';

  @override
  String get deuteranomaly => 'Дейтераномалия';

  @override
  String get protanomaly => 'Протаномалия';

  @override
  String get kansas => 'Канзас';

  @override
  String get polar => 'Полярная';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Динамические уведомления';

  @override
  String get descriptionDynamicNotification =>
      'Включите динамические уведомления, чтобы получать обновления в реальном времени о том, когда стоимость выше/ниже. Будьте в курсе и принимайте более разумные решения относительно использования энергии.';

  @override
  String get lowestFareNotification => 'Cheapest hour';

  @override
  String get descriptionLowestFareNotification =>
      'Get notified when the cheapest hour of the day begins, so you can run the washing machine, the dishwasher or the car charger while power costs least.';

  @override
  String get aboveAvgNotification => 'Above average price';

  @override
  String get descriptionAboveAvgNotification =>
      'Get notified when the price rises above today\'s average, so you can put off anything that can wait.';

  @override
  String get notificationsUnavailable =>
      'Notification settings could not be reached. They will be retried the next time you open this screen.';

  @override
  String get peakTime => 'Пиковое время';

  @override
  String get detailPeakTime => 'Стоимость выше средней стоимости.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Сбор и использование данных';

  @override
  String get accept => 'Принять';

  @override
  String get decline => 'Отклонить';

  @override
  String get update => 'Обновить';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Прогноз потребления энергии';

  @override
  String get chronologicalPrice => 'Хронологическая цена';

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
    return 'About $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Estimate, assuming about $watts W';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Saves about $amount EUR against the priciest slot';
  }

  @override
  String get otherGoodSlots => 'Other good times';

  @override
  String get tomorrowBadge => 'Tomorrow';

  @override
  String get paidToUse => 'Price goes negative in this window';

  @override
  String get noWindowAvailable =>
      'Not enough published hours left today for this one. Try a shorter load, or check back once tomorrow’s prices arrive.';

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
      'The regulated tariff (PVPC) is what most homes pay. The wholesale market is what generators are paid — it moves further, and can go below zero when solar output is high.';

  @override
  String get retry => 'Retry';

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
      customPattern: '¤#0.00',
    );
    final String costString = costNumberFormat.format(cost);

    return '$costString';
  }

  @override
  String get light => 'Светлая';

  @override
  String get dark => 'Темная';

  @override
  String get system => 'Системная';
}

/// The translations for Russian, as used in Russian Federation (`ru_RU`).
class AppLocalizationsRuRu extends AppLocalizationsRu {
  AppLocalizationsRuRu() : super('ru_RU');

  @override
  String get powerbill => 'PowerBill';

  @override
  String today(DateTime today) {
    final intl.DateFormat todayDateFormat = intl.DateFormat(
      'd.MM.yyyy',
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
    return '$cost $currency (с НДС)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (без НДС)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'с $fromString до $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get openSourceLicenses => 'Лицензии открытого исходного кода';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Все права защищены.';

  @override
  String get detailBrief =>
      'PowerBill — это мощный инструмент для управления и анализа потребления энергии. Он предоставляет подробную информацию о ваших моделях потребления энергии, помогая принимать обоснованные решения о вашем энергопотреблении.';

  @override
  String get language => 'Язык';

  @override
  String get ukrainian => 'Украинский';

  @override
  String get polish => 'Польский';

  @override
  String get unitedKingdom => 'Великобритания';

  @override
  String get valencian => 'Валенсийский';

  @override
  String get catalan => 'Каталонский';

  @override
  String get asturian => 'Астурийский';

  @override
  String get basque => 'Баскский';

  @override
  String get galician => 'Галисийский';

  @override
  String get usa => 'США';

  @override
  String get italy => 'Италия';

  @override
  String get spain => 'Испания';

  @override
  String get germany => 'Германия';

  @override
  String get france => 'Франция';

  @override
  String get portugal => 'Португалия';

  @override
  String get russia => 'Россия';

  @override
  String get japan => 'Япония';

  @override
  String get china => 'Китай';

  @override
  String get korea => 'Корея';

  @override
  String get india => 'Индия';

  @override
  String get brazil => 'Бразилия';

  @override
  String get mexico => 'Мексика';

  @override
  String get argentina => 'Аргентина';

  @override
  String get chile => 'Чили';

  @override
  String get colombia => 'Колумбия';

  @override
  String get peru => 'Перу';

  @override
  String get venezuela => 'Венесуэла';

  @override
  String get ecuador => 'Эквадор';

  @override
  String get bolivia => 'Боливия';

  @override
  String get paraguay => 'Парагвай';

  @override
  String get uruguay => 'Уругвай';

  @override
  String get costaRica => 'Коста-Рика';

  @override
  String get panama => 'Панама';

  @override
  String get nicaragua => 'Никарагуа';

  @override
  String get honduras => 'Гондурас';

  @override
  String get elSalvador => 'Эль Сальвадор';

  @override
  String get guatemala => 'Гватемала';

  @override
  String get belize => 'Белиз';

  @override
  String get cuba => 'Куба';

  @override
  String get dominicanRepublic => 'Дом. Респ.';

  @override
  String get puertoRico => 'Пуэрто-Рико';

  @override
  String get haiti => 'Гаити';

  @override
  String get jamaica => 'Ямайка';

  @override
  String get bahamas => 'Багамы';

  @override
  String get barbados => 'Барбадос';

  @override
  String get trinidadAndTobago => 'Тр. и Тоб.';

  @override
  String get guyana => 'Гайана';

  @override
  String get suriname => 'Суринам';

  @override
  String get sweden => 'Швеция';

  @override
  String get norway => 'Норвегия';

  @override
  String get denmark => 'Дания';

  @override
  String get finland => 'Финляндия';

  @override
  String get iceland => 'Исландия';

  @override
  String get turkey => 'Турция';

  @override
  String get belgium => 'Бельгия';

  @override
  String get switzerland => 'Швейцария';

  @override
  String get poland => 'Польша';

  @override
  String get canada => 'Канада';

  @override
  String get thailand => 'Таиланд';

  @override
  String get vietnam => 'Вьетнам';

  @override
  String get southKorea => 'Южная Корея';

  @override
  String get taiwan => 'Тайвань';

  @override
  String get indonesia => 'Индонезия';

  @override
  String get netherlands => 'Нидерланды';

  @override
  String get changeLanguage => 'Изменить язык';

  @override
  String get selectLanguage => 'Выбрать язык';

  @override
  String get theme => 'Тема';

  @override
  String get changeTheme => 'Изменить тему';

  @override
  String get selectTheme => 'Выбрать тему';

  @override
  String get font => 'Шрифт';

  @override
  String get changeFont => 'Изменить шрифт';

  @override
  String get selectFont => 'Выбрать шрифт';

  @override
  String get colorBlindness => 'Режим дальтонизма';

  @override
  String get selectColorBlindness => 'Выбрать режим дальтонизма';

  @override
  String get changeColorBlindness => 'Изменить режим дальтонизма';

  @override
  String get color => 'Цвет';

  @override
  String get changeColor => 'Изменить цвет';

  @override
  String get selectColor => 'Выбрать цвет';

  @override
  String get none => 'Нет';

  @override
  String get protanopia => 'Протанопия';

  @override
  String get deuteranopia => 'Дейтеранопия';

  @override
  String get tritanopia => 'Тританопия';

  @override
  String get achromatopsia => 'Ахроматопсия';

  @override
  String get achromatomaly => 'Ахроматомалия';

  @override
  String get tritanomaly => 'Тританомалия';

  @override
  String get deuteranomaly => 'Дейтераномалия';

  @override
  String get protanomaly => 'Протаномалия';

  @override
  String get kansas => 'Канзас';

  @override
  String get polar => 'Полярная';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Динамические уведомления';

  @override
  String get descriptionDynamicNotification =>
      'Включите динамические уведомления, чтобы получать обновления в реальном времени о том, когда стоимость выше/ниже. Будьте в курсе и принимайте более разумные решения относительно использования энергии.';

  @override
  String get peakTime => 'Пиковое время';

  @override
  String get detailPeakTime => 'Стоимость выше средней стоимости.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Сбор и использование данных';

  @override
  String get accept => 'Принять';

  @override
  String get decline => 'Отклонить';

  @override
  String get update => 'Обновить';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Прогноз потребления энергии';

  @override
  String get chronologicalPrice => 'Хронологическая цена';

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
  String get light => 'Светлая';

  @override
  String get dark => 'Темная';

  @override
  String get system => 'Системная';
}
