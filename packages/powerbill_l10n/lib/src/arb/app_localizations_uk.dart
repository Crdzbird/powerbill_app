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
  String get colorBlindness => 'Кольоровий зір';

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
  String get lowestFareNotification => 'Найдешевша година';

  @override
  String get descriptionLowestFareNotification =>
      'Коли починається найдешевша година дня.';

  @override
  String get aboveAvgNotification => 'Ціна вище середньої';

  @override
  String get descriptionAboveAvgNotification =>
      'Коли ціна піднімається вище середньої за день.';

  @override
  String get notificationsUnavailable =>
      'Не вдалося отримати налаштування сповіщень. Спробу буде повторено під час наступного відкриття цього екрана.';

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
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Прогноз споживання енергії';

  @override
  String get chronologicalPrice => 'Хронологічна ціна';

  @override
  String get history => 'Історія';

  @override
  String get historySubtitle =>
      'Перегляд минулих днів. Торкніться дня, щоб побачити повний розподіл.';

  @override
  String get monthAverage => 'Середнє за місяць';

  @override
  String get cheapestDay => 'Найдешевший день';

  @override
  String get dearestDay => 'Найдорожчий день';

  @override
  String get noHistoryForMonth => 'За цей місяць ціни не опубліковано.';

  @override
  String get previousMonth => 'Попередній місяць';

  @override
  String get nextMonth => 'Наступний місяць';

  @override
  String get todayBadge => 'Сьогодні';

  @override
  String get cheaperLegend => 'Дешевше';

  @override
  String get dearerLegend => 'Дорожче';

  @override
  String get bestHours => 'Найкращі години';

  @override
  String get bestHoursSubtitle => 'Найдешевший час для запуску';

  @override
  String get compareSources => 'Порівняти';

  @override
  String get compareSourcesSubtitle =>
      'Регульований тариф проти оптового ринку';

  @override
  String get washingMachine => 'Пральна машина';

  @override
  String get dishwasher => 'Посудомийна машина';

  @override
  String get tumbleDryer => 'Сушильна машина';

  @override
  String get waterHeater => 'Водонагрівач';

  @override
  String get electricCar => 'Електромобіль';

  @override
  String recommendedSlot(String start) {
    return 'Почати о $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'з $start до $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours год';
  }

  @override
  String estimatedCost(String cost) {
    return 'Близько $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Оцінка за потужності близько $watts Вт';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Заощаджує близько $amount EUR порівняно з найдорожчим інтервалом';
  }

  @override
  String get otherGoodSlots => 'Інші вдалі години';

  @override
  String get tomorrowBadge => 'Завтра';

  @override
  String get paidToUse => 'У цьому інтервалі ціна опускається нижче нуля';

  @override
  String get noWindowAvailable =>
      'На сьогодні опубліковано недостатньо годин для цього. Спробуйте коротшу програму або поверніться, коли з’являться завтрашні ціни.';

  @override
  String get noPricesYet => 'Ціни ще не збережено. Підключіться та оновіть.';

  @override
  String get averagePriceLabel => 'Середнє';

  @override
  String get cheapestLabel => 'Мінімум';

  @override
  String get dearestLabel => 'Максимум';

  @override
  String intervalsPublished(int count) {
    return 'Інтервали: $count';
  }

  @override
  String get regulatedTariff => 'Регульований';

  @override
  String get wholesaleMarket => 'Оптовий';

  @override
  String get defaultSourceBadge => 'За умовчанням';

  @override
  String get noDataPublished => 'За цей день нічого не опубліковано';

  @override
  String get compareExplainer =>
      'Регульований тариф (PVPC) — це те, що сплачує більшість домогосподарств. Оптовий ринок — це те, що отримують виробники: він коливається сильніше і може опускатися нижче нуля за високої сонячної генерації.';

  @override
  String get retry => 'Повторити';

  @override
  String get badRequest => 'Запит був некоректним.';

  @override
  String get somethingWentWrong => 'Не вдалося зв’язатися зі службою цін.';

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

  @override
  String get liquidGlass => 'Рідке скло';

  @override
  String get descriptionLiquidGlass =>
      'Матує панелі й аркуші, щоб крізь них просвічувало тло. Повертається до суцільного за «Зменшення прозорості» або «Збільшення контрасту».';

  @override
  String get bandCheap => 'Дешево';

  @override
  String get bandAverage => 'Середньо';

  @override
  String get bandAbove => 'Дорого';

  @override
  String get bandTop => 'Пік';

  @override
  String get widgetNoData => 'Цін поки немає';

  @override
  String get windowNotification => 'Найдешевше вікно';

  @override
  String get descriptionWindowNotification =>
      'Коли наближається найдешевший тригодинний інтервал.';

  @override
  String get freeNotification => 'Майже безкоштовно';

  @override
  String get descriptionFreeNotification =>
      'Коли ціна падає до цента за кВт·год або нижче.';

  @override
  String get unusualNotification => 'Незвичайний день';

  @override
  String get descriptionUnusualNotification =>
      'Коли день суттєво відрізняється від останніх тридцяти.';

  @override
  String get spikeNotification => 'Ціна ось-ось зросте';

  @override
  String get descriptionSpikeNotification =>
      'Коли наступна година коштує вдвічі дорожче.';

  @override
  String get sectionAppearance => 'Оформлення';

  @override
  String get sectionNotifications => 'Сповіщення';

  @override
  String get sectionPrivacy => 'Конфіденційність';

  @override
  String get sectionAbout => 'Про застосунок';

  @override
  String get materialStandard => 'Звичайний';

  @override
  String get sectionMaterial => 'Матеріал';

  @override
  String get nowLabel => 'Зараз';

  @override
  String get privacyPolicy => 'Політика конфіденційності';

  @override
  String get privacyPolicyUnavailable =>
      'Не вдалося завантажити політику конфіденційності. Перевірте зʼєднання та спробуйте ще раз.';

  @override
  String get analyticsTitle => 'Допоможете покращити PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'У PowerBill немає облікових записів. Ми ніколи не збираємо ваше імʼя, електронну адресу чи місцеперебування.';

  @override
  String get analyticsWhat =>
      'Якщо ви дозволите, ми рахуємо, які екрани відкриваються та як часто, — повʼязано з випадковим ідентифікатором цієї інсталяції, а не з вами.';

  @override
  String get analyticsWhy =>
      'Це показує, які частини застосунку варто покращувати. Нічого з цього не передається й не продається, і ви можете передумати в налаштуваннях.';

  @override
  String get analyticsAllow => 'Дозволити';

  @override
  String get analyticsDecline => 'Ні, дякую';

  @override
  String get termsOfService => 'Умови користування';

  @override
  String get addWidget => 'Віджет на екрані «Домівка»';

  @override
  String get addWidgetAction => 'Додати';

  @override
  String get addWidgetIosSteps =>
      'iOS не дозволяє застосунку додати власний віджет. Натисніть і утримуйте екран «Домівка», торкніться «Змінити», потім «Додати віджет» і виберіть PowerBill.';

  @override
  String get gotIt => 'Зрозуміло';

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
  String get romania => 'Румунія';

  @override
  String get saudiArabia => 'Саудівська Аравія';

  @override
  String costRenderedWithTax(String price) {
    return '$price (з ПДВ)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (без ПДВ)';
  }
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
  String get colorBlindness => 'Кольоровий зір';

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
  String get lowestFareNotification => 'Найдешевша година';

  @override
  String get descriptionLowestFareNotification =>
      'Коли починається найдешевша година дня.';

  @override
  String get aboveAvgNotification => 'Ціна вище середньої';

  @override
  String get descriptionAboveAvgNotification =>
      'Коли ціна піднімається вище середньої за день.';

  @override
  String get notificationsUnavailable =>
      'Не вдалося отримати налаштування сповіщень. Спробу буде повторено під час наступного відкриття цього екрана.';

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
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Прогноз споживання енергії';

  @override
  String get chronologicalPrice => 'Хронологічна ціна';

  @override
  String get history => 'Історія';

  @override
  String get historySubtitle =>
      'Перегляд минулих днів. Торкніться дня, щоб побачити повний розподіл.';

  @override
  String get monthAverage => 'Середнє за місяць';

  @override
  String get cheapestDay => 'Найдешевший день';

  @override
  String get dearestDay => 'Найдорожчий день';

  @override
  String get noHistoryForMonth => 'За цей місяць ціни не опубліковано.';

  @override
  String get previousMonth => 'Попередній місяць';

  @override
  String get nextMonth => 'Наступний місяць';

  @override
  String get todayBadge => 'Сьогодні';

  @override
  String get cheaperLegend => 'Дешевше';

  @override
  String get dearerLegend => 'Дорожче';

  @override
  String get bestHours => 'Найкращі години';

  @override
  String get bestHoursSubtitle => 'Найдешевший час для запуску';

  @override
  String get compareSources => 'Порівняти';

  @override
  String get compareSourcesSubtitle =>
      'Регульований тариф проти оптового ринку';

  @override
  String get washingMachine => 'Пральна машина';

  @override
  String get dishwasher => 'Посудомийна машина';

  @override
  String get tumbleDryer => 'Сушильна машина';

  @override
  String get waterHeater => 'Водонагрівач';

  @override
  String get electricCar => 'Електромобіль';

  @override
  String recommendedSlot(String start) {
    return 'Почати о $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'з $start до $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours год';
  }

  @override
  String estimatedCost(String cost) {
    return 'Близько $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Оцінка за потужності близько $watts Вт';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Заощаджує близько $amount EUR порівняно з найдорожчим інтервалом';
  }

  @override
  String get otherGoodSlots => 'Інші вдалі години';

  @override
  String get tomorrowBadge => 'Завтра';

  @override
  String get paidToUse => 'У цьому інтервалі ціна опускається нижче нуля';

  @override
  String get noWindowAvailable =>
      'На сьогодні опубліковано недостатньо годин для цього. Спробуйте коротшу програму або поверніться, коли з’являться завтрашні ціни.';

  @override
  String get noPricesYet => 'Ціни ще не збережено. Підключіться та оновіть.';

  @override
  String get averagePriceLabel => 'Середнє';

  @override
  String get cheapestLabel => 'Мінімум';

  @override
  String get dearestLabel => 'Максимум';

  @override
  String intervalsPublished(int count) {
    return 'Інтервали: $count';
  }

  @override
  String get regulatedTariff => 'Регульований';

  @override
  String get wholesaleMarket => 'Оптовий';

  @override
  String get defaultSourceBadge => 'За умовчанням';

  @override
  String get noDataPublished => 'За цей день нічого не опубліковано';

  @override
  String get compareExplainer =>
      'Регульований тариф (PVPC) — це те, що сплачує більшість домогосподарств. Оптовий ринок — це те, що отримують виробники: він коливається сильніше і може опускатися нижче нуля за високої сонячної генерації.';

  @override
  String get retry => 'Повторити';

  @override
  String get badRequest => 'Запит був некоректним.';

  @override
  String get somethingWentWrong => 'Не вдалося зв’язатися зі службою цін.';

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

  @override
  String get liquidGlass => 'Рідке скло';

  @override
  String get descriptionLiquidGlass =>
      'Матує панелі й аркуші, щоб крізь них просвічувало тло. Повертається до суцільного за «Зменшення прозорості» або «Збільшення контрасту».';

  @override
  String get bandCheap => 'Дешево';

  @override
  String get bandAverage => 'Середньо';

  @override
  String get bandAbove => 'Дорого';

  @override
  String get bandTop => 'Пік';

  @override
  String get widgetNoData => 'Цін поки немає';

  @override
  String get windowNotification => 'Найдешевше вікно';

  @override
  String get descriptionWindowNotification =>
      'Коли наближається найдешевший тригодинний інтервал.';

  @override
  String get freeNotification => 'Майже безкоштовно';

  @override
  String get descriptionFreeNotification =>
      'Коли ціна падає до цента за кВт·год або нижче.';

  @override
  String get unusualNotification => 'Незвичайний день';

  @override
  String get descriptionUnusualNotification =>
      'Коли день суттєво відрізняється від останніх тридцяти.';

  @override
  String get spikeNotification => 'Ціна ось-ось зросте';

  @override
  String get descriptionSpikeNotification =>
      'Коли наступна година коштує вдвічі дорожче.';

  @override
  String get sectionAppearance => 'Оформлення';

  @override
  String get sectionNotifications => 'Сповіщення';

  @override
  String get sectionPrivacy => 'Конфіденційність';

  @override
  String get sectionAbout => 'Про застосунок';

  @override
  String get materialStandard => 'Звичайний';

  @override
  String get sectionMaterial => 'Матеріал';

  @override
  String get nowLabel => 'Зараз';

  @override
  String get privacyPolicy => 'Політика конфіденційності';

  @override
  String get privacyPolicyUnavailable =>
      'Не вдалося завантажити політику конфіденційності. Перевірте зʼєднання та спробуйте ще раз.';

  @override
  String get analyticsTitle => 'Допоможете покращити PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'У PowerBill немає облікових записів. Ми ніколи не збираємо ваше імʼя, електронну адресу чи місцеперебування.';

  @override
  String get analyticsWhat =>
      'Якщо ви дозволите, ми рахуємо, які екрани відкриваються та як часто, — повʼязано з випадковим ідентифікатором цієї інсталяції, а не з вами.';

  @override
  String get analyticsWhy =>
      'Це показує, які частини застосунку варто покращувати. Нічого з цього не передається й не продається, і ви можете передумати в налаштуваннях.';

  @override
  String get analyticsAllow => 'Дозволити';

  @override
  String get analyticsDecline => 'Ні, дякую';

  @override
  String get termsOfService => 'Умови користування';

  @override
  String get addWidget => 'Віджет на екрані «Домівка»';

  @override
  String get addWidgetAction => 'Додати';

  @override
  String get addWidgetIosSteps =>
      'iOS не дозволяє застосунку додати власний віджет. Натисніть і утримуйте екран «Домівка», торкніться «Змінити», потім «Додати віджет» і виберіть PowerBill.';

  @override
  String get gotIt => 'Зрозуміло';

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
  String get romania => 'Румунія';

  @override
  String get saudiArabia => 'Саудівська Аравія';

  @override
  String costRenderedWithTax(String price) {
    return '$price (з ПДВ)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (без ПДВ)';
  }
}
