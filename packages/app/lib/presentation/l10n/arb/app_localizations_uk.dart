// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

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
    return '$cost $currency (з ПДВ)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (без ПДВ)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'з $fromString до $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Налаштування';

  @override
  String get openSourceLicenses => 'Ліцензії відкритого коду';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Усі права захищено.';

  @override
  String get detailBrief =>
      'PowerBill - це потужний інструмент для управління та аналізу споживання енергії. Він надає детальну інформацію про ваші моделі споживання енергії, допомагаючи приймати обґрунтовані рішення щодо вашого енергоспоживання.';

  @override
  String get language => 'Мова';

  @override
  String get ukrainian => 'Українська';

  @override
  String get polish => 'Польська';

  @override
  String get unitedKingdom => 'Великобританія';

  @override
  String get valencian => 'Валенсійська';

  @override
  String get catalan => 'Каталонська';

  @override
  String get asturian => 'Астурійська';

  @override
  String get basque => 'Баскська';

  @override
  String get galician => 'Галісійська';

  @override
  String get usa => 'США';

  @override
  String get italy => 'Італія';

  @override
  String get spain => 'Іспанія';

  @override
  String get germany => 'Німеччина';

  @override
  String get france => 'Франція';

  @override
  String get portugal => 'Португалія';

  @override
  String get russia => 'Росія';

  @override
  String get japan => 'Японія';

  @override
  String get china => 'Китай';

  @override
  String get korea => 'Корея';

  @override
  String get india => 'Індія';

  @override
  String get brazil => 'Бразилія';

  @override
  String get mexico => 'Мексика';

  @override
  String get argentina => 'Аргентина';

  @override
  String get chile => 'Чилі';

  @override
  String get colombia => 'Колумбія';

  @override
  String get peru => 'Перу';

  @override
  String get venezuela => 'Венесуела';

  @override
  String get ecuador => 'Еквадор';

  @override
  String get bolivia => 'Болівія';

  @override
  String get paraguay => 'Парагвай';

  @override
  String get uruguay => 'Уругвай';

  @override
  String get costaRica => 'Коста-Ріка';

  @override
  String get panama => 'Панама';

  @override
  String get nicaragua => 'Нікарагуа';

  @override
  String get honduras => 'Гондурас';

  @override
  String get elSalvador => 'Ель Сальвадор';

  @override
  String get guatemala => 'Гватемала';

  @override
  String get belize => 'Беліз';

  @override
  String get cuba => 'Куба';

  @override
  String get dominicanRepublic => 'Дом. Респ.';

  @override
  String get puertoRico => 'Пуерто-Ріко';

  @override
  String get haiti => 'Гаїті';

  @override
  String get jamaica => 'Ямайка';

  @override
  String get bahamas => 'Багами';

  @override
  String get barbados => 'Барбадос';

  @override
  String get trinidadAndTobago => 'Тр. і Тоб.';

  @override
  String get guyana => 'Гаяна';

  @override
  String get suriname => 'Суринам';

  @override
  String get sweden => 'Швеція';

  @override
  String get norway => 'Норвегія';

  @override
  String get denmark => 'Данія';

  @override
  String get finland => 'Фінляндія';

  @override
  String get iceland => 'Ісландія';

  @override
  String get turkey => 'Туреччина';

  @override
  String get belgium => 'Бельгія';

  @override
  String get switzerland => 'Швейцарія';

  @override
  String get poland => 'Польща';

  @override
  String get canada => 'Канада';

  @override
  String get thailand => 'Таїланд';

  @override
  String get vietnam => 'В\'єтнам';

  @override
  String get southKorea => 'Південна Корея';

  @override
  String get taiwan => 'Тайвань';

  @override
  String get indonesia => 'Індонезія';

  @override
  String get netherlands => 'Нідерланди';

  @override
  String get changeLanguage => 'Змінити мову';

  @override
  String get selectLanguage => 'Вибрати мову';

  @override
  String get theme => 'Тема';

  @override
  String get changeTheme => 'Змінити тему';

  @override
  String get selectTheme => 'Вибрати тему';

  @override
  String get font => 'Шрифт';

  @override
  String get changeFont => 'Змінити шрифт';

  @override
  String get selectFont => 'Вибрати шрифт';

  @override
  String get colorBlindness => 'Режим дальтонізму';

  @override
  String get selectColorBlindness => 'Вибрати режим дальтонізму';

  @override
  String get changeColorBlindness => 'Змінити режим дальтонізму';

  @override
  String get color => 'Колір';

  @override
  String get changeColor => 'Змінити колір';

  @override
  String get selectColor => 'Вибрати колір';

  @override
  String get none => 'Немає';

  @override
  String get protanopia => 'Протанопія';

  @override
  String get deuteranopia => 'Дейтеранопія';

  @override
  String get tritanopia => 'Тританопія';

  @override
  String get achromatopsia => 'Ахроматопсія';

  @override
  String get achromatomaly => 'Ахроматомалія';

  @override
  String get tritanomaly => 'Тританомалія';

  @override
  String get deuteranomaly => 'Дейтераномалія';

  @override
  String get protanomaly => 'Протаномалія';

  @override
  String get kansas => 'Канзас';

  @override
  String get polar => 'Полярний';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Динамічні сповіщення';

  @override
  String get descriptionDynamicNotification =>
      'Увімкніть динамічні сповіщення, щоб отримувати оновлення в реальному часі про те, коли вартість вища/нижча. Будьте в курсі та приймайте розумніші рішення щодо використання енергії.';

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
  String get peakTime => 'Пікова година';

  @override
  String get detailPeakTime => 'Вартість вища за середню вартість.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Збір і використання даних';

  @override
  String get accept => 'Прийняти';

  @override
  String get decline => 'Відхилити';

  @override
  String get update => 'Оновити';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Прогноз споживання енергії';

  @override
  String get chronologicalPrice => 'Хронологічна ціна';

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
  String get light => 'Світла';

  @override
  String get dark => 'Темна';

  @override
  String get system => 'Система';
}

/// The translations for Ukrainian, as used in Ukraine (`uk_UA`).
class AppLocalizationsUkUa extends AppLocalizationsUk {
  AppLocalizationsUkUa() : super('uk_UA');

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
    return '$cost $currency (з ПДВ)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (без ПДВ)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat('H:mm', localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('H:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'з $fromString до $toString';
  }

  @override
  String zero(String currency) {
    return '0,0000 $currency';
  }

  @override
  String get settings => 'Налаштування';

  @override
  String get openSourceLicenses => 'Ліцензії відкритого коду';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill. Усі права захищено.';

  @override
  String get detailBrief =>
      'PowerBill - це потужний інструмент для управління та аналізу споживання енергії. Він надає детальну інформацію про ваші моделі споживання енергії, допомагаючи приймати обґрунтовані рішення щодо вашого енергоспоживання.';

  @override
  String get language => 'Мова';

  @override
  String get ukrainian => 'Українська';

  @override
  String get polish => 'Польська';

  @override
  String get unitedKingdom => 'Великобританія';

  @override
  String get valencian => 'Валенсійська';

  @override
  String get catalan => 'Каталонська';

  @override
  String get asturian => 'Астурійська';

  @override
  String get basque => 'Баскська';

  @override
  String get galician => 'Галісійська';

  @override
  String get usa => 'США';

  @override
  String get italy => 'Італія';

  @override
  String get spain => 'Іспанія';

  @override
  String get germany => 'Німеччина';

  @override
  String get france => 'Франція';

  @override
  String get portugal => 'Португалія';

  @override
  String get russia => 'Росія';

  @override
  String get japan => 'Японія';

  @override
  String get china => 'Китай';

  @override
  String get korea => 'Корея';

  @override
  String get india => 'Індія';

  @override
  String get brazil => 'Бразилія';

  @override
  String get mexico => 'Мексика';

  @override
  String get argentina => 'Аргентина';

  @override
  String get chile => 'Чилі';

  @override
  String get colombia => 'Колумбія';

  @override
  String get peru => 'Перу';

  @override
  String get venezuela => 'Венесуела';

  @override
  String get ecuador => 'Еквадор';

  @override
  String get bolivia => 'Болівія';

  @override
  String get paraguay => 'Парагвай';

  @override
  String get uruguay => 'Уругвай';

  @override
  String get costaRica => 'Коста-Ріка';

  @override
  String get panama => 'Панама';

  @override
  String get nicaragua => 'Нікарагуа';

  @override
  String get honduras => 'Гондурас';

  @override
  String get elSalvador => 'Ель Сальвадор';

  @override
  String get guatemala => 'Гватемала';

  @override
  String get belize => 'Беліз';

  @override
  String get cuba => 'Куба';

  @override
  String get dominicanRepublic => 'Дом. Респ.';

  @override
  String get puertoRico => 'Пуерто-Ріко';

  @override
  String get haiti => 'Гаїті';

  @override
  String get jamaica => 'Ямайка';

  @override
  String get bahamas => 'Багами';

  @override
  String get barbados => 'Барбадос';

  @override
  String get trinidadAndTobago => 'Тр. і Тоб.';

  @override
  String get guyana => 'Гаяна';

  @override
  String get suriname => 'Суринам';

  @override
  String get sweden => 'Швеція';

  @override
  String get norway => 'Норвегія';

  @override
  String get denmark => 'Данія';

  @override
  String get finland => 'Фінляндія';

  @override
  String get iceland => 'Ісландія';

  @override
  String get turkey => 'Туреччина';

  @override
  String get belgium => 'Бельгія';

  @override
  String get switzerland => 'Швейцарія';

  @override
  String get poland => 'Польща';

  @override
  String get canada => 'Канада';

  @override
  String get thailand => 'Таїланд';

  @override
  String get vietnam => 'В\'єтнам';

  @override
  String get southKorea => 'Південна Корея';

  @override
  String get taiwan => 'Тайвань';

  @override
  String get indonesia => 'Індонезія';

  @override
  String get netherlands => 'Нідерланди';

  @override
  String get changeLanguage => 'Змінити мову';

  @override
  String get selectLanguage => 'Вибрати мову';

  @override
  String get theme => 'Тема';

  @override
  String get changeTheme => 'Змінити тему';

  @override
  String get selectTheme => 'Вибрати тему';

  @override
  String get font => 'Шрифт';

  @override
  String get changeFont => 'Змінити шрифт';

  @override
  String get selectFont => 'Вибрати шрифт';

  @override
  String get colorBlindness => 'Режим дальтонізму';

  @override
  String get selectColorBlindness => 'Вибрати режим дальтонізму';

  @override
  String get changeColorBlindness => 'Змінити режим дальтонізму';

  @override
  String get color => 'Колір';

  @override
  String get changeColor => 'Змінити колір';

  @override
  String get selectColor => 'Вибрати колір';

  @override
  String get none => 'Немає';

  @override
  String get protanopia => 'Протанопія';

  @override
  String get deuteranopia => 'Дейтеранопія';

  @override
  String get tritanopia => 'Тританопія';

  @override
  String get achromatopsia => 'Ахроматопсія';

  @override
  String get achromatomaly => 'Ахроматомалія';

  @override
  String get tritanomaly => 'Тританомалія';

  @override
  String get deuteranomaly => 'Дейтераномалія';

  @override
  String get protanomaly => 'Протаномалія';

  @override
  String get kansas => 'Канзас';

  @override
  String get polar => 'Полярний';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get dynamicNotification => 'Динамічні сповіщення';

  @override
  String get descriptionDynamicNotification =>
      'Увімкніть динамічні сповіщення, щоб отримувати оновлення в реальному часі про те, коли вартість вища/нижча. Будьте в курсі та приймайте розумніші рішення щодо використання енергії.';

  @override
  String get peakTime => 'Пікова година';

  @override
  String get detailPeakTime => 'Вартість вища за середню вартість.';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => 'Збір і використання даних';

  @override
  String get accept => 'Прийняти';

  @override
  String get decline => 'Відхилити';

  @override
  String get update => 'Оновити';

  @override
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H a', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Прогноз споживання енергії';

  @override
  String get chronologicalPrice => 'Хронологічна ціна';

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
  String get light => 'Світла';

  @override
  String get dark => 'Темна';

  @override
  String get system => 'Системна';
}
