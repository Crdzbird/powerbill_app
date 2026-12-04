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
    return '$cost $currency (з ПДВ)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (без ПДВ)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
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
  String get dayPrices => 'Ціни за день';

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
    return 'Близько $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Оцінка за потужності близько $watts Вт';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Заощаджує близько $amount € порівняно з найдорожчим інтервалом';
  }

  @override
  String get otherGoodSlots => 'Інші вдалі години';

  @override
  String get tomorrowBadge => 'Завтра';

  @override
  String get paidToUse => 'У цьому інтервалі ціна опускається нижче нуля';

  @override
  String get noWindowAvailable =>
      'На сьогодні опубліковано недостатньо годин для цього. Спробуйте коротшу програму або поверніться, коли з\'являться завтрашні ціни.';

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
      'Регульований тариф (PVPC). Це те, що сплачує більшість домогосподарств. Оптовий ринок. Це те, що отримують виробники: він коливається сильніше і може опускатися нижче нуля за високої сонячної генерації.';

  @override
  String get retry => 'Повторити';

  @override
  String get badRequest => 'Запит був некоректним.';

  @override
  String get somethingWentWrong => 'Не вдалося зв\'язатися зі службою цін.';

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
  String get light => 'Світла';

  @override
  String get dark => 'Темна';

  @override
  String get system => 'Система';

  @override
  String get liquidGlass => 'Рідке скло';

  @override
  String get descriptionLiquidGlass =>
      'Матує панелі, щоб крізь них просвічувало тло. Повертається до суцільного за «Зменшення прозорості» або «Збільшення контрасту».';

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
  String get sectionAppearance => 'Оформлення';

  @override
  String get sectionNotifications => 'Сповіщення';

  @override
  String get sectionPrivacy => 'Конфіденційність';

  @override
  String get sectionAbout => 'Про застосунок';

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
      'Якщо ви дозволите, ми рахуємо, які екрани відкриваються та як часто, повʼязано з випадковим ідентифікатором цієї інсталяції, а не з вами.';

  @override
  String get analyticsCrashes =>
      'Якщо ви дозволите, у разі збою застосунок також надішле звіт із версією застосунку, мовою та серією цін, щоб ми могли його виправити.';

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
  String get sectionSupport => 'Підтримка';

  @override
  String get rateApp => 'Оцінити PowerBill';

  @override
  String get reportProblem => 'Повідомити про проблему';

  @override
  String get reportEmailSubject => 'PowerBill: повідомлення про проблему';

  @override
  String get reportEmailBody =>
      'Опишіть, що сталося і чого ви очікували натомість.\n\n---\nРядки нижче допомагають визначити збірку. Будь ласка, не видаляйте їх.\n';

  @override
  String get reportEmailUnavailable =>
      'На цьому пристрої не налаштовано жодного поштового застосунку.';

  @override
  String get discoverTitle => 'Що вміє PowerBill';

  @override
  String get discoverSubtitle => 'Усе, що вміє застосунок, в одному місці.';

  @override
  String get discoverEntry => 'Можливості';

  @override
  String get discoverNowDetail =>
      'Ціна просто зараз і те, низька вона, середня чи висока як на сьогодні.';

  @override
  String get discoverForecastDetail =>
      'Кожна година доби на графіку, а під ним, повний список.';

  @override
  String get discoverBestHoursDetail =>
      'Найдешевше вікно для пральної чи посудомийної машини або сушарки, і скільки це заощаджує.';

  @override
  String get discoverCompareDetail =>
      'Регульований тариф поряд з оптовим ринком.';

  @override
  String get discoverHistoryDetail =>
      'Минулі дні та місяці, щоб побачити, яким виходить сьогоднішній.';

  @override
  String get discoverNotificationsDetail =>
      'Сповіщення, коли починається найдешевша година, коли починається найкращий проміжок для тривалого прання або перед різким зростанням ціни.';

  @override
  String get discoverWidgetDetail =>
      'Сьогоднішня ціна на головному екрані, без відкривання застосунку.';

  @override
  String get discoverColorVisionDetail =>
      'Перефарбовує цінові рівні під вісім видів кольорового зору й ніколи не лишає зміст самому лише кольору.';

  @override
  String get discoverGlassDetail =>
      'Матові панелі, крізь які видно ціни, на iOS.';

  @override
  String get discoverHapticsDetail =>
      'Утримуйте ціну, щоб відчути сьогоднішній рівень, відстуканий азбукою Морзе.';

  @override
  String get bandHapticHint => 'Утримуйте, щоб відчути рівень';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band, це $morse за Морзе';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Поточна ціна $price, $band як на сьогодні';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'на рівні середньої';

  @override
  String get a11yBandAbove => 'вище середньої';

  @override
  String get a11yChart =>
      'Графік сьогоднішніх цін по годинах. Прогорніть список нижче для кожної години.';

  @override
  String get a11yRefresh => 'Оновити сьогоднішні ціни';

  @override
  String get bandHapticTitle => 'Відчути ціну';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'найдорожча за день';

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

  @override
  String unitWithTax(String unit) {
    return '$unit (з ПДВ)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (без ПДВ)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Сьогодні від $low до $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Зараз, $period';
  }

  @override
  String get pricesExcludeTax => 'Наведені ціни без податку.';

  @override
  String get hapticTitle => 'Відчувати ціну?';

  @override
  String get hapticWhat =>
      'Утримуйте ціну на головному екрані, і PowerBill відстукає сьогоднішній рівень азбукою Морзе, одна літера, менше секунди.';

  @override
  String get hapticWhy =>
      'Інакше рівень несуть колір, слово і смуга, усе це потребує очей. Це те саме на дотик, можна перевірити вже у дверях.';

  @override
  String get hapticEnable => 'Увімкнути';

  @override
  String get hapticSkip => 'Не зараз';

  @override
  String get hapticSetting => 'Тактильний сигнал ціни';

  @override
  String get alertCheapestHourTitle => 'Найдешевша година';

  @override
  String get alertCheapestHourBody => 'Починається найдешевша година дня.';

  @override
  String get alertCheapestWindowTitle => 'Найкращий проміжок';

  @override
  String get alertCheapestWindowBody =>
      'Починається найкращий час для прання чи сушіння.';

  @override
  String get alertPriceSpikeTitle => 'Ціна скоро зросте';

  @override
  String get alertPriceSpikeBody => 'Наступної години ціна різко зросте.';

  @override
  String get alertBelowThresholdTitle => 'Нижче вашої ціни';

  @override
  String get alertBelowThresholdBody =>
      'Ціна впала до встановленого вами значення.';

  @override
  String get alertThresholdDecrease => 'Зменшити ціну';

  @override
  String get alertThresholdIncrease => 'Збільшити ціну';

  @override
  String get applianceAdd => 'Додати';

  @override
  String get applianceNewTitle => 'Додати прилад';

  @override
  String get applianceNameLabel => 'Назва';

  @override
  String get applianceWattsLabel => 'Ватти';

  @override
  String applianceWattsRange(String min, String max) {
    return 'Від $min до $max Вт';
  }

  @override
  String get applianceRunLabel => 'Скільки працює';

  @override
  String get applianceSave => 'Зберегти';

  @override
  String get widgetCheapestToday => 'Найдешевше сьогодні';

  @override
  String get countdownStart => 'Стежити на екрані блокування';

  @override
  String get countdownStop => 'Не стежити';

  @override
  String get countdownWaiting => 'Скоро дешеві години';

  @override
  String get countdownRunning => 'Дешеві години зараз';

  @override
  String get ranIt => 'Я увімкнув';

  @override
  String get ranItDone => 'Записано';

  @override
  String get thisMonthTitle => 'Цього місяця';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запуску',
      many: '$count запусків',
      few: '$count запуски',
      one: '$count запуск',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Вони обійшлися в $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return 'На $saved € менше, ніж у найгірші години';
  }

  @override
  String get thisMonthBasis =>
      'Порівняно з найдорожчим вікном тієї ж тривалості, щодня';

  @override
  String get yourTariffTitle => 'Ваш тариф';

  @override
  String get yourTariffInvite =>
      'Скажіть, скільки ви платите, і ми порівняємо з PVPC.';

  @override
  String get yourTariffNotEnough => 'Поки недостатньо днів для порівняння.';

  @override
  String get yourTariffAdd => 'Додати мій тариф';

  @override
  String get yourTariffEdit => 'Змінити';

  @override
  String yourTariffDearer(String gap) {
    return 'Ваш дорожчий на $gap €/кВт-год';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Ваш дешевший на $gap €/кВт-год';
  }

  @override
  String get yourTariffLevel => 'Обидва нарівні';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Ваш $mine, PVPC $market, за кВт-год без податків';
  }

  @override
  String yourTariffBasis(String days) {
    return 'За $days днів, за однакового споживання щогодини';
  }

  @override
  String get yourTariffSheetTitle => 'Скільки ви платите';

  @override
  String get yourTariffBanded => 'Три ціни за періодами';

  @override
  String get yourTariffBandedHint => 'Для договору 2.0TD';

  @override
  String get yourTariffFlat => 'Ціна за кВт-год';

  @override
  String get yourTariffPunta => 'Пік (punta)';

  @override
  String get yourTariffLlano => 'Середній (llano)';

  @override
  String get yourTariffValle => 'Нічний (valle)';

  @override
  String get yourTariffBeforeTax => 'Без податків';

  @override
  String get yourTariffForget => 'Забути мій тариф';

  @override
  String get chargeTitle => 'Зарядити авто';

  @override
  String get chargeOpen => 'Спланувати зарядку';

  @override
  String get chargeSubtitle =>
      'Найдешевші години до вашого терміну, навіть якщо вони не поспіль.';

  @override
  String get chargeTarget => 'Потрібно енергії (кВт-год)';

  @override
  String get chargePower => 'Потужність зарядки (кВт)';

  @override
  String get chargeReadyBy => 'Готово до';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes хв';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Дає $energy кВт-год';
  }

  @override
  String chargeAverage(String price, String unit) {
    return 'У середньому $price $unit';
  }

  @override
  String chargeShort(String energy) {
    return 'Бракує $energy кВт-год до того часу';
  }

  @override
  String get sectionPrices => 'Ціни';

  @override
  String get seriesLabel => 'Серія PVPC';

  @override
  String get seriesMainland => 'Півострів, Канари та Балеари';

  @override
  String get seriesMainlandHint => 'Одна опублікована ціна на всі три';

  @override
  String get seriesCeutaHint => 'Має власну опубліковану ціну';

  @override
  String get generationTitle => 'Мережа сьогодні';

  @override
  String generationRenewable(String share) {
    return '$share відновлюваних';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams на кВт-год';
  }

  @override
  String get generationDaily => 'За весь день. Погодинні дані не публікуються.';

  @override
  String get sharePlan => 'Поділитися планом';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: з $from до $to, близько $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Найдешевша година завтра';

  @override
  String get alertTomorrowHint => 'Увечері в день публікації';

  @override
  String get digestTitle => 'Ваш тиждень';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запуску, $cost €.',
      many: '$count запусків, $cost €.',
      few: '$count запуски, $cost €.',
      one: '$count запуск, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days днів поспіль.';
  }

  @override
  String get digestSwitch => 'Підсумки тижня';

  @override
  String get digestHint => 'У неділю ввечері, що ви вмикали';

  @override
  String get updateTitle => 'Доступна нова версія';

  @override
  String get updateBody =>
      'Ця версія вже не найновіша. Оновлення принесе останні виправлення та покращення.';

  @override
  String updateVersion(String version) {
    return 'Версія $version';
  }

  @override
  String get updateNow => 'Оновити';

  @override
  String get updateLater => 'Пізніше';

  @override
  String get tomorrowAverageLabel => 'Завтра в середньому';

  @override
  String tomorrowPendingValue(String time) {
    return 'Після $time';
  }

  @override
  String get tomorrowPendingDetail => 'Коли опублікують ціни на завтра';

  @override
  String tomorrowBelow(String percent) {
    return 'На $percent% дешевше, ніж сьогодні';
  }

  @override
  String tomorrowAbove(String percent) {
    return 'На $percent% дорожче, ніж сьогодні';
  }

  @override
  String get tomorrowLevel => 'Приблизно як сьогодні';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Найдешевше: $period';
  }

  @override
  String get windowCostLabel => 'Коштуватиме приблизно';

  @override
  String get windowSavingLabel => 'Заощадите приблизно';

  @override
  String get windowSavingDetail => 'порівняно з найдорожчим часом';

  @override
  String get quietHoursTitle => 'Тихі години';

  @override
  String get quietHoursHint => 'Сповіщення надходять без звуку й вібрації';

  @override
  String get quietHoursFrom => 'З';

  @override
  String get quietHoursUntil => 'До';

  @override
  String get notificationShow => 'Показати';

  @override
  String startNowUntil(String end) {
    return 'Почніть зараз, дешево до $end';
  }

  @override
  String get cheapestStillToCome => 'Мінімум попереду';

  @override
  String get pricesIncludeTax => 'Наведені ціни з податком.';

  @override
  String get compareTaxNote =>
      'Ціни тарифів з податком. Оптовий ринок показано без податку.';

  @override
  String sameAsSourceToday(String source) {
    return 'Сьогодні ціни як у $source';
  }
}

/// The translations for Ukrainian, as used in Ukraine (`uk_UA`).
class AppLocalizationsUkUa extends AppLocalizationsUk {
  AppLocalizationsUkUa() : super('uk_UA');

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
    return '$cost $currency (з ПДВ)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (без ПДВ)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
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
  String get dayPrices => 'Ціни за день';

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
    return 'Близько $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Оцінка за потужності близько $watts Вт';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Заощаджує близько $amount € порівняно з найдорожчим інтервалом';
  }

  @override
  String get otherGoodSlots => 'Інші вдалі години';

  @override
  String get tomorrowBadge => 'Завтра';

  @override
  String get paidToUse => 'У цьому інтервалі ціна опускається нижче нуля';

  @override
  String get noWindowAvailable =>
      'На сьогодні опубліковано недостатньо годин для цього. Спробуйте коротшу програму або поверніться, коли з\'являться завтрашні ціни.';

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
      'Регульований тариф (PVPC). Це те, що сплачує більшість домогосподарств. Оптовий ринок. Це те, що отримують виробники: він коливається сильніше і може опускатися нижче нуля за високої сонячної генерації.';

  @override
  String get retry => 'Повторити';

  @override
  String get badRequest => 'Запит був некоректним.';

  @override
  String get somethingWentWrong => 'Не вдалося зв\'язатися зі службою цін.';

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
  String get light => 'Світла';

  @override
  String get dark => 'Темна';

  @override
  String get system => 'Системна';

  @override
  String get liquidGlass => 'Рідке скло';

  @override
  String get descriptionLiquidGlass =>
      'Матує панелі, щоб крізь них просвічувало тло. Повертається до суцільного за «Зменшення прозорості» або «Збільшення контрасту».';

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
  String get sectionAppearance => 'Оформлення';

  @override
  String get sectionNotifications => 'Сповіщення';

  @override
  String get sectionPrivacy => 'Конфіденційність';

  @override
  String get sectionAbout => 'Про застосунок';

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
      'Якщо ви дозволите, ми рахуємо, які екрани відкриваються та як часто, повʼязано з випадковим ідентифікатором цієї інсталяції, а не з вами.';

  @override
  String get analyticsCrashes =>
      'Якщо ви дозволите, у разі збою застосунок також надішле звіт із версією застосунку, мовою та серією цін, щоб ми могли його виправити.';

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
  String get sectionSupport => 'Підтримка';

  @override
  String get rateApp => 'Оцінити PowerBill';

  @override
  String get reportProblem => 'Повідомити про проблему';

  @override
  String get reportEmailSubject => 'PowerBill: повідомлення про проблему';

  @override
  String get reportEmailBody =>
      'Опишіть, що сталося і чого ви очікували натомість.\n\n---\nРядки нижче допомагають визначити збірку. Будь ласка, не видаляйте їх.\n';

  @override
  String get reportEmailUnavailable =>
      'На цьому пристрої не налаштовано жодного поштового застосунку.';

  @override
  String get discoverTitle => 'Що вміє PowerBill';

  @override
  String get discoverSubtitle => 'Усе, що вміє застосунок, в одному місці.';

  @override
  String get discoverEntry => 'Можливості';

  @override
  String get discoverNowDetail =>
      'Ціна просто зараз і те, низька вона, середня чи висока як на сьогодні.';

  @override
  String get discoverForecastDetail =>
      'Кожна година доби на графіку, а під ним, повний список.';

  @override
  String get discoverBestHoursDetail =>
      'Найдешевше вікно для пральної чи посудомийної машини або сушарки, і скільки це заощаджує.';

  @override
  String get discoverCompareDetail =>
      'Регульований тариф поряд з оптовим ринком.';

  @override
  String get discoverHistoryDetail =>
      'Минулі дні та місяці, щоб побачити, яким виходить сьогоднішній.';

  @override
  String get discoverNotificationsDetail =>
      'Сповіщення, коли починається найдешевша година, коли починається найкращий проміжок для тривалого прання або перед різким зростанням ціни.';

  @override
  String get discoverWidgetDetail =>
      'Сьогоднішня ціна на головному екрані, без відкривання застосунку.';

  @override
  String get discoverColorVisionDetail =>
      'Перефарбовує цінові рівні під вісім видів кольорового зору й ніколи не лишає зміст самому лише кольору.';

  @override
  String get discoverGlassDetail =>
      'Матові панелі, крізь які видно ціни, на iOS.';

  @override
  String get discoverHapticsDetail =>
      'Утримуйте ціну, щоб відчути сьогоднішній рівень, відстуканий азбукою Морзе.';

  @override
  String get bandHapticHint => 'Утримуйте, щоб відчути рівень';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band, це $morse за Морзе';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Поточна ціна $price, $band як на сьогодні';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'на рівні середньої';

  @override
  String get a11yBandAbove => 'вище середньої';

  @override
  String get a11yChart =>
      'Графік сьогоднішніх цін по годинах. Прогорніть список нижче для кожної години.';

  @override
  String get a11yRefresh => 'Оновити сьогоднішні ціни';

  @override
  String get bandHapticTitle => 'Відчути ціну';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'найдорожча за день';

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

  @override
  String unitWithTax(String unit) {
    return '$unit (з ПДВ)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (без ПДВ)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Сьогодні від $low до $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Зараз, $period';
  }

  @override
  String get pricesExcludeTax => 'Наведені ціни без податку.';

  @override
  String get hapticTitle => 'Відчувати ціну?';

  @override
  String get hapticWhat =>
      'Утримуйте ціну на головному екрані, і PowerBill відстукає сьогоднішній рівень азбукою Морзе, одна літера, менше секунди.';

  @override
  String get hapticWhy =>
      'Інакше рівень несуть колір, слово і смуга, усе це потребує очей. Це те саме на дотик, можна перевірити вже у дверях.';

  @override
  String get hapticEnable => 'Увімкнути';

  @override
  String get hapticSkip => 'Не зараз';

  @override
  String get hapticSetting => 'Тактильний сигнал ціни';

  @override
  String get alertCheapestHourTitle => 'Найдешевша година';

  @override
  String get alertCheapestHourBody => 'Починається найдешевша година дня.';

  @override
  String get alertCheapestWindowTitle => 'Найкращий проміжок';

  @override
  String get alertCheapestWindowBody =>
      'Починається найкращий час для прання чи сушіння.';

  @override
  String get alertPriceSpikeTitle => 'Ціна скоро зросте';

  @override
  String get alertPriceSpikeBody => 'Наступної години ціна різко зросте.';

  @override
  String get alertBelowThresholdTitle => 'Нижче вашої ціни';

  @override
  String get alertBelowThresholdBody =>
      'Ціна впала до встановленого вами значення.';

  @override
  String get alertThresholdDecrease => 'Зменшити ціну';

  @override
  String get alertThresholdIncrease => 'Збільшити ціну';

  @override
  String get applianceAdd => 'Додати';

  @override
  String get applianceNewTitle => 'Додати прилад';

  @override
  String get applianceNameLabel => 'Назва';

  @override
  String get applianceWattsLabel => 'Ватти';

  @override
  String applianceWattsRange(String min, String max) {
    return 'Від $min до $max Вт';
  }

  @override
  String get applianceRunLabel => 'Скільки працює';

  @override
  String get applianceSave => 'Зберегти';

  @override
  String get widgetCheapestToday => 'Найдешевше сьогодні';

  @override
  String get countdownStart => 'Стежити на екрані блокування';

  @override
  String get countdownStop => 'Не стежити';

  @override
  String get countdownWaiting => 'Скоро дешеві години';

  @override
  String get countdownRunning => 'Дешеві години зараз';

  @override
  String get ranIt => 'Я увімкнув';

  @override
  String get ranItDone => 'Записано';

  @override
  String get thisMonthTitle => 'Цього місяця';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запуску',
      many: '$count запусків',
      few: '$count запуски',
      one: '$count запуск',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Вони обійшлися в $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return 'На $saved € менше, ніж у найгірші години';
  }

  @override
  String get thisMonthBasis =>
      'Порівняно з найдорожчим вікном тієї ж тривалості, щодня';

  @override
  String get yourTariffTitle => 'Ваш тариф';

  @override
  String get yourTariffInvite =>
      'Скажіть, скільки ви платите, і ми порівняємо з PVPC.';

  @override
  String get yourTariffNotEnough => 'Поки недостатньо днів для порівняння.';

  @override
  String get yourTariffAdd => 'Додати мій тариф';

  @override
  String get yourTariffEdit => 'Змінити';

  @override
  String yourTariffDearer(String gap) {
    return 'Ваш дорожчий на $gap €/кВт-год';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Ваш дешевший на $gap €/кВт-год';
  }

  @override
  String get yourTariffLevel => 'Обидва нарівні';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Ваш $mine, PVPC $market, за кВт-год без податків';
  }

  @override
  String yourTariffBasis(String days) {
    return 'За $days днів, за однакового споживання щогодини';
  }

  @override
  String get yourTariffSheetTitle => 'Скільки ви платите';

  @override
  String get yourTariffBanded => 'Три ціни за періодами';

  @override
  String get yourTariffBandedHint => 'Для договору 2.0TD';

  @override
  String get yourTariffFlat => 'Ціна за кВт-год';

  @override
  String get yourTariffPunta => 'Пік (punta)';

  @override
  String get yourTariffLlano => 'Середній (llano)';

  @override
  String get yourTariffValle => 'Нічний (valle)';

  @override
  String get yourTariffBeforeTax => 'Без податків';

  @override
  String get yourTariffForget => 'Забути мій тариф';

  @override
  String get chargeTitle => 'Зарядити авто';

  @override
  String get chargeOpen => 'Спланувати зарядку';

  @override
  String get chargeSubtitle =>
      'Найдешевші години до вашого терміну, навіть якщо вони не поспіль.';

  @override
  String get chargeTarget => 'Потрібно енергії (кВт-год)';

  @override
  String get chargePower => 'Потужність зарядки (кВт)';

  @override
  String get chargeReadyBy => 'Готово до';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes хв';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Дає $energy кВт-год';
  }

  @override
  String chargeAverage(String price, String unit) {
    return 'У середньому $price $unit';
  }

  @override
  String chargeShort(String energy) {
    return 'Бракує $energy кВт-год до того часу';
  }

  @override
  String get sectionPrices => 'Ціни';

  @override
  String get seriesLabel => 'Серія PVPC';

  @override
  String get seriesMainland => 'Півострів, Канари та Балеари';

  @override
  String get seriesMainlandHint => 'Одна опублікована ціна на всі три';

  @override
  String get seriesCeutaHint => 'Має власну опубліковану ціну';

  @override
  String get generationTitle => 'Мережа сьогодні';

  @override
  String generationRenewable(String share) {
    return '$share відновлюваних';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams на кВт-год';
  }

  @override
  String get generationDaily => 'За весь день. Погодинні дані не публікуються.';

  @override
  String get sharePlan => 'Поділитися планом';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: з $from до $to, близько $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Найдешевша година завтра';

  @override
  String get alertTomorrowHint => 'Увечері в день публікації';

  @override
  String get digestTitle => 'Ваш тиждень';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запуску, $cost €.',
      many: '$count запусків, $cost €.',
      few: '$count запуски, $cost €.',
      one: '$count запуск, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days днів поспіль.';
  }

  @override
  String get digestSwitch => 'Підсумки тижня';

  @override
  String get digestHint => 'У неділю ввечері, що ви вмикали';

  @override
  String get updateTitle => 'Доступна нова версія';

  @override
  String get updateBody =>
      'Ця версія вже не найновіша. Оновлення принесе останні виправлення та покращення.';

  @override
  String updateVersion(String version) {
    return 'Версія $version';
  }

  @override
  String get updateNow => 'Оновити';

  @override
  String get updateLater => 'Пізніше';

  @override
  String get tomorrowAverageLabel => 'Завтра в середньому';

  @override
  String tomorrowPendingValue(String time) {
    return 'Після $time';
  }

  @override
  String get tomorrowPendingDetail => 'Коли опублікують ціни на завтра';

  @override
  String tomorrowBelow(String percent) {
    return 'На $percent% дешевше, ніж сьогодні';
  }

  @override
  String tomorrowAbove(String percent) {
    return 'На $percent% дорожче, ніж сьогодні';
  }

  @override
  String get tomorrowLevel => 'Приблизно як сьогодні';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Найдешевше: $period';
  }

  @override
  String get windowCostLabel => 'Коштуватиме приблизно';

  @override
  String get windowSavingLabel => 'Заощадите приблизно';

  @override
  String get windowSavingDetail => 'порівняно з найдорожчим часом';

  @override
  String get quietHoursTitle => 'Тихі години';

  @override
  String get quietHoursHint => 'Сповіщення надходять без звуку й вібрації';

  @override
  String get quietHoursFrom => 'З';

  @override
  String get quietHoursUntil => 'До';

  @override
  String get notificationShow => 'Показати';

  @override
  String startNowUntil(String end) {
    return 'Почніть зараз, дешево до $end';
  }

  @override
  String get cheapestStillToCome => 'Мінімум попереду';

  @override
  String get pricesIncludeTax => 'Наведені ціни з податком.';

  @override
  String get compareTaxNote =>
      'Ціни тарифів з податком. Оптовий ринок показано без податку.';

  @override
  String sameAsSourceToday(String source) {
    return 'Сьогодні ціни як у $source';
  }
}
