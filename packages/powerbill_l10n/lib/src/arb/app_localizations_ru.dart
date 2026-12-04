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
    return '$cost $currency (с НДС)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (без НДС)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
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
      'PowerBill, это мощный инструмент для управления и анализа потребления энергии. Он предоставляет подробную информацию о ваших моделях потребления энергии, помогая принимать обоснованные решения о вашем энергопотреблении.';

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
  String get colorBlindness => 'Цветовое зрение';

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
  String get notificationsUnavailable =>
      'Не удалось получить настройки уведомлений. Попытка повторится при следующем открытии этого экрана.';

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
  String get dayPrices => 'Цены за день';

  @override
  String get chronologicalPrice => 'Хронологическая цена';

  @override
  String get history => 'История';

  @override
  String get historySubtitle =>
      'Просмотр прошедших дней. Нажмите на день, чтобы увидеть полную разбивку.';

  @override
  String get monthAverage => 'Среднее за месяц';

  @override
  String get cheapestDay => 'Самый дешёвый день';

  @override
  String get dearestDay => 'Самый дорогой день';

  @override
  String get noHistoryForMonth => 'За этот месяц цены не опубликованы.';

  @override
  String get previousMonth => 'Предыдущий месяц';

  @override
  String get nextMonth => 'Следующий месяц';

  @override
  String get todayBadge => 'Сегодня';

  @override
  String get cheaperLegend => 'Дешевле';

  @override
  String get dearerLegend => 'Дороже';

  @override
  String get bestHours => 'Лучшие часы';

  @override
  String get bestHoursSubtitle => 'Самое дешёвое время для запуска';

  @override
  String get compareSources => 'Сравнить';

  @override
  String get compareSourcesSubtitle =>
      'Регулируемый тариф против оптового рынка';

  @override
  String get washingMachine => 'Стиральная машина';

  @override
  String get dishwasher => 'Посудомоечная машина';

  @override
  String get tumbleDryer => 'Сушильная машина';

  @override
  String get waterHeater => 'Водонагреватель';

  @override
  String get electricCar => 'Электромобиль';

  @override
  String recommendedSlot(String start) {
    return 'Начать в $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'с $start до $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours ч';
  }

  @override
  String estimatedCost(String cost) {
    return 'Около $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Оценка при мощности около $watts Вт';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Экономит около $amount € по сравнению с самым дорогим интервалом';
  }

  @override
  String get otherGoodSlots => 'Другие удачные часы';

  @override
  String get tomorrowBadge => 'Завтра';

  @override
  String get paidToUse => 'В этом интервале цена опускается ниже нуля';

  @override
  String get noWindowAvailable =>
      'На сегодня опубликовано недостаточно часов для этого. Попробуйте более короткую программу или вернитесь, когда появятся завтрашние цены.';

  @override
  String get noPricesYet => 'Цены ещё не сохранены. Подключитесь и обновите.';

  @override
  String get averagePriceLabel => 'Среднее';

  @override
  String get cheapestLabel => 'Минимум';

  @override
  String get dearestLabel => 'Максимум';

  @override
  String intervalsPublished(int count) {
    return 'Интервалы: $count';
  }

  @override
  String get regulatedTariff => 'Регулируемый';

  @override
  String get wholesaleMarket => 'Оптовый';

  @override
  String get defaultSourceBadge => 'По умолчанию';

  @override
  String get noDataPublished => 'За этот день ничего не опубликовано';

  @override
  String get compareExplainer =>
      'Регулируемый тариф (PVPC). Это то, что платит большинство домохозяйств. Оптовый рынок. Это то, что получают генерирующие компании: он колеблется сильнее и может опускаться ниже нуля при высокой выработке солнечной энергии.';

  @override
  String get retry => 'Повторить';

  @override
  String get badRequest => 'Запрос был некорректным.';

  @override
  String get somethingWentWrong => 'Не удалось связаться со службой цен.';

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
  String get light => 'Светлая';

  @override
  String get dark => 'Темная';

  @override
  String get system => 'Системная';

  @override
  String get liquidGlass => 'Жидкое стекло';

  @override
  String get descriptionLiquidGlass =>
      'Матирует панели, чтобы сквозь них просвечивал фон. Возвращается к сплошному при «Уменьшении прозрачности» или «Увеличении контраста».';

  @override
  String get bandCheap => 'Дёшево';

  @override
  String get bandAverage => 'Средне';

  @override
  String get bandAbove => 'Дорого';

  @override
  String get bandTop => 'Пик';

  @override
  String get widgetNoData => 'Цен пока нет';

  @override
  String get sectionAppearance => 'Оформление';

  @override
  String get sectionNotifications => 'Уведомления';

  @override
  String get sectionPrivacy => 'Конфиденциальность';

  @override
  String get sectionAbout => 'О приложении';

  @override
  String get nowLabel => 'Сейчас';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get privacyPolicyUnavailable =>
      'Не удалось загрузить политику конфиденциальности. Проверьте соединение и попробуйте снова.';

  @override
  String get analyticsTitle => 'Помочь улучшить PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'В PowerBill нет учётных записей. Мы никогда не собираем ваше имя, адрес электронной почты или местоположение.';

  @override
  String get analyticsWhat =>
      'Если вы разрешите, мы считаем, какие экраны открываются и как часто, привязано к случайному идентификатору этой установки, а не к вам.';

  @override
  String get analyticsCrashes =>
      'Если вы разрешите, при сбое приложение также отправит отчёт с версией приложения, языком и серией цен, чтобы мы могли его исправить.';

  @override
  String get analyticsWhy =>
      'Это показывает, какие части приложения стоит улучшать. Ничего из этого не передаётся и не продаётся, и вы можете передумать в настройках.';

  @override
  String get analyticsAllow => 'Разрешить';

  @override
  String get analyticsDecline => 'Нет, спасибо';

  @override
  String get termsOfService => 'Условия использования';

  @override
  String get addWidget => 'Виджет на экране «Домой»';

  @override
  String get addWidgetAction => 'Добавить';

  @override
  String get addWidgetIosSteps =>
      'iOS не позволяет приложению добавить свой виджет. Нажмите и удерживайте экран «Домой», коснитесь «Править», затем «Добавить виджет» и выберите PowerBill.';

  @override
  String get gotIt => 'Понятно';

  @override
  String get sectionSupport => 'Поддержка';

  @override
  String get rateApp => 'Оценить PowerBill';

  @override
  String get reportProblem => 'Сообщить о проблеме';

  @override
  String get reportEmailSubject => 'PowerBill: сообщение о проблеме';

  @override
  String get reportEmailBody =>
      'Опишите, что произошло и чего вы ожидали вместо этого.\n\n---\nСтроки ниже помогают определить сборку. Пожалуйста, не удаляйте их.\n';

  @override
  String get reportEmailUnavailable =>
      'На этом устройстве не настроено ни одно почтовое приложение.';

  @override
  String get discoverTitle => 'Что умеет PowerBill';

  @override
  String get discoverSubtitle => 'Всё, что умеет приложение, в одном месте.';

  @override
  String get discoverEntry => 'Возможности';

  @override
  String get discoverNowDetail =>
      'Цена прямо сейчас и то, низкая она, средняя или высокая для сегодняшнего дня.';

  @override
  String get discoverForecastDetail =>
      'Каждый час суток на графике, а под ним, полный список.';

  @override
  String get discoverBestHoursDetail =>
      'Самое дешёвое окно для стиральной или посудомоечной машины либо сушилки, и сколько это экономит.';

  @override
  String get discoverCompareDetail =>
      'Регулируемый тариф рядом с оптовым рынком.';

  @override
  String get discoverHistoryDetail =>
      'Прошедшие дни и месяцы, чтобы увидеть, каким выходит сегодняшний.';

  @override
  String get discoverNotificationsDetail =>
      'Уведомления, когда начинается самый дешёвый час, когда начинается лучший интервал для долгой стирки или перед резким ростом цены.';

  @override
  String get discoverWidgetDetail =>
      'Сегодняшняя цена на главном экране, без открытия приложения.';

  @override
  String get discoverColorVisionDetail =>
      'Перекрашивает ценовые уровни под восемь видов цветового зрения и никогда не оставляет смысл одному лишь цвету.';

  @override
  String get discoverGlassDetail =>
      'Матовые панели, сквозь которые видны цены, на iOS.';

  @override
  String get discoverHapticsDetail =>
      'Удерживайте цену, чтобы почувствовать сегодняшний уровень, отстуканный азбукой Морзе.';

  @override
  String get bandHapticHint => 'Удерживайте, чтобы почувствовать уровень';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band, это $morse по Морзе';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Текущая цена $price, $band для сегодняшнего дня';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'на уровне средней';

  @override
  String get a11yBandAbove => 'выше средней';

  @override
  String get a11yChart =>
      'График сегодняшних цен по часам. Пролистайте список ниже для каждого часа.';

  @override
  String get a11yRefresh => 'Обновить сегодняшние цены';

  @override
  String get bandHapticTitle => 'Почувствовать цену';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'самая дорогая за день';

  @override
  String get romania => 'Румыния';

  @override
  String get saudiArabia => 'Саудовская Аравия';

  @override
  String costRenderedWithTax(String price) {
    return '$price (с НДС)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (без НДС)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (с НДС)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (без НДС)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Сегодня от $low до $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Сейчас, $period';
  }

  @override
  String get pricesExcludeTax => 'Указанные цены без налога.';

  @override
  String get hapticTitle => 'Чувствовать цену?';

  @override
  String get hapticWhat =>
      'Удерживайте цену на главном экране, и PowerBill отстучит сегодняшний уровень азбукой Морзе, одна буква, меньше секунды.';

  @override
  String get hapticWhy =>
      'Иначе уровень передают цвет, слово и полоса, всё это требует глаз. Здесь то же самое на ощупь, можно проверить уже в дверях.';

  @override
  String get hapticEnable => 'Включить';

  @override
  String get hapticSkip => 'Не сейчас';

  @override
  String get hapticSetting => 'Тактильный сигнал цены';

  @override
  String get alertCheapestHourTitle => 'Самый дешёвый час';

  @override
  String get alertCheapestHourBody => 'Начинается самый дешёвый час дня.';

  @override
  String get alertCheapestWindowTitle => 'Лучший интервал';

  @override
  String get alertCheapestWindowBody =>
      'Начинается лучшее время для стирки или сушки.';

  @override
  String get alertPriceSpikeTitle => 'Цена скоро вырастет';

  @override
  String get alertPriceSpikeBody => 'В следующий час цена резко вырастет.';

  @override
  String get alertBelowThresholdTitle => 'Ниже вашей цены';

  @override
  String get alertBelowThresholdBody =>
      'Цена опустилась до заданного вами значения.';

  @override
  String get alertThresholdDecrease => 'Уменьшить цену';

  @override
  String get alertThresholdIncrease => 'Увеличить цену';

  @override
  String get applianceAdd => 'Добавить';

  @override
  String get applianceNewTitle => 'Добавить прибор';

  @override
  String get applianceNameLabel => 'Название';

  @override
  String get applianceWattsLabel => 'Ватты';

  @override
  String applianceWattsRange(String min, String max) {
    return 'От $min до $max Вт';
  }

  @override
  String get applianceRunLabel => 'Сколько работает';

  @override
  String get applianceSave => 'Сохранить';

  @override
  String get widgetCheapestToday => 'Самое дешёвое сегодня';

  @override
  String get countdownStart => 'Следить на экране блокировки';

  @override
  String get countdownStop => 'Не следить';

  @override
  String get countdownWaiting => 'Скоро дешёвые часы';

  @override
  String get countdownRunning => 'Дешёвые часы сейчас';

  @override
  String get ranIt => 'Я включил';

  @override
  String get ranItDone => 'Записано';

  @override
  String get thisMonthTitle => 'В этом месяце';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запуска',
      many: '$count запусков',
      few: '$count запуска',
      one: '$count запуск',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Они обошлись в $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return 'На $saved € меньше, чем в худшие часы';
  }

  @override
  String get thisMonthBasis =>
      'По сравнению с самым дорогим окном той же длины, каждый день';

  @override
  String get yourTariffTitle => 'Ваш тариф';

  @override
  String get yourTariffInvite =>
      'Скажите, сколько вы платите, и мы сравним с PVPC.';

  @override
  String get yourTariffNotEnough => 'Пока недостаточно дней для сравнения.';

  @override
  String get yourTariffAdd => 'Добавить мой тариф';

  @override
  String get yourTariffEdit => 'Изменить';

  @override
  String yourTariffDearer(String gap) {
    return 'Ваш дороже на $gap €/кВтч';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Ваш дешевле на $gap €/кВтч';
  }

  @override
  String get yourTariffLevel => 'Оба вровень';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Ваш $mine, PVPC $market, за кВтч без налогов';
  }

  @override
  String yourTariffBasis(String days) {
    return 'За $days дней, при одинаковом потреблении каждый час';
  }

  @override
  String get yourTariffSheetTitle => 'Сколько вы платите';

  @override
  String get yourTariffBanded => 'Три цены по периодам';

  @override
  String get yourTariffBandedHint => 'Для договора 2.0TD';

  @override
  String get yourTariffFlat => 'Цена за кВтч';

  @override
  String get yourTariffPunta => 'Пик (punta)';

  @override
  String get yourTariffLlano => 'Средний (llano)';

  @override
  String get yourTariffValle => 'Ночной (valle)';

  @override
  String get yourTariffBeforeTax => 'Без налогов';

  @override
  String get yourTariffForget => 'Забыть мой тариф';

  @override
  String get chargeTitle => 'Зарядить машину';

  @override
  String get chargeOpen => 'Спланировать зарядку';

  @override
  String get chargeSubtitle =>
      'Самые дешёвые часы до вашего срока, даже если они не подряд.';

  @override
  String get chargeTarget => 'Нужно энергии (кВтч)';

  @override
  String get chargePower => 'Мощность зарядки (кВт)';

  @override
  String get chargeReadyBy => 'Готово к';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes мин';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Даёт $energy кВтч';
  }

  @override
  String chargeAverage(String price, String unit) {
    return 'В среднем $price $unit';
  }

  @override
  String chargeShort(String energy) {
    return 'Не хватает $energy кВтч к этому времени';
  }

  @override
  String get sectionPrices => 'Цены';

  @override
  String get seriesLabel => 'Серия PVPC';

  @override
  String get seriesMainland => 'Полуостров, Канары и Балеары';

  @override
  String get seriesMainlandHint => 'Одна публикуемая цена на все три';

  @override
  String get seriesCeutaHint => 'Своя публикуемая цена';

  @override
  String get generationTitle => 'Сеть сегодня';

  @override
  String generationRenewable(String share) {
    return '$share возобновляемых';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams на кВтч';
  }

  @override
  String get generationDaily =>
      'За весь день. Почасовые данные не публикуются.';

  @override
  String get sharePlan => 'Поделиться планом';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: с $from до $to, около $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Самый дешёвый час завтра';

  @override
  String get alertTomorrowHint => 'Вечером в день публикации';

  @override
  String get digestTitle => 'Ваша неделя';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запуска, $cost €.',
      many: '$count запусков, $cost €.',
      few: '$count запуска, $cost €.',
      one: '$count запуск, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days дней подряд.';
  }

  @override
  String get digestSwitch => 'Итоги недели';

  @override
  String get digestHint => 'В воскресенье вечером, что вы включали';

  @override
  String get updateTitle => 'Доступна новая версия';

  @override
  String get updateBody =>
      'Эта сборка больше не самая новая. Обновление принесёт последние исправления и улучшения.';

  @override
  String updateVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get updateNow => 'Обновить';

  @override
  String get updateLater => 'Позже';

  @override
  String get tomorrowAverageLabel => 'Завтра в среднем';

  @override
  String tomorrowPendingValue(String time) {
    return 'После $time';
  }

  @override
  String get tomorrowPendingDetail => 'Когда опубликуют цены на завтра';

  @override
  String tomorrowBelow(String percent) {
    return 'На $percent% дешевле, чем сегодня';
  }

  @override
  String tomorrowAbove(String percent) {
    return 'На $percent% дороже, чем сегодня';
  }

  @override
  String get tomorrowLevel => 'Примерно как сегодня';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Дешевле всего: $period';
  }

  @override
  String get windowCostLabel => 'Обойдётся примерно в';

  @override
  String get windowSavingLabel => 'Экономия примерно';

  @override
  String get windowSavingDetail => 'по сравнению с самым дорогим временем';

  @override
  String get quietHoursTitle => 'Тихие часы';

  @override
  String get quietHoursHint => 'Уведомления приходят без звука и вибрации';

  @override
  String get quietHoursFrom => 'С';

  @override
  String get quietHoursUntil => 'До';

  @override
  String get notificationShow => 'Показать';

  @override
  String startNowUntil(String end) {
    return 'Начните сейчас, дёшево до $end';
  }

  @override
  String get cheapestStillToCome => 'Минимум впереди';

  @override
  String get pricesIncludeTax => 'Указанные цены с налогом.';

  @override
  String get compareTaxNote =>
      'Цены тарифов с налогом. Оптовый рынок показан без налога.';

  @override
  String sameAsSourceToday(String source) {
    return 'Сегодня цены как у $source';
  }
}

/// The translations for Russian, as used in Russian Federation (`ru_RU`).
class AppLocalizationsRuRu extends AppLocalizationsRu {
  AppLocalizationsRuRu() : super('ru_RU');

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
    return '$cost $currency (с НДС)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (без НДС)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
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
      'PowerBill, это мощный инструмент для управления и анализа потребления энергии. Он предоставляет подробную информацию о ваших моделях потребления энергии, помогая принимать обоснованные решения о вашем энергопотреблении.';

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
  String get colorBlindness => 'Цветовое зрение';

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
  String get notificationsUnavailable =>
      'Не удалось получить настройки уведомлений. Попытка повторится при следующем открытии этого экрана.';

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
  String get dayPrices => 'Цены за день';

  @override
  String get chronologicalPrice => 'Хронологическая цена';

  @override
  String get history => 'История';

  @override
  String get historySubtitle =>
      'Просмотр прошедших дней. Нажмите на день, чтобы увидеть полную разбивку.';

  @override
  String get monthAverage => 'Среднее за месяц';

  @override
  String get cheapestDay => 'Самый дешёвый день';

  @override
  String get dearestDay => 'Самый дорогой день';

  @override
  String get noHistoryForMonth => 'За этот месяц цены не опубликованы.';

  @override
  String get previousMonth => 'Предыдущий месяц';

  @override
  String get nextMonth => 'Следующий месяц';

  @override
  String get todayBadge => 'Сегодня';

  @override
  String get cheaperLegend => 'Дешевле';

  @override
  String get dearerLegend => 'Дороже';

  @override
  String get bestHours => 'Лучшие часы';

  @override
  String get bestHoursSubtitle => 'Самое дешёвое время для запуска';

  @override
  String get compareSources => 'Сравнить';

  @override
  String get compareSourcesSubtitle =>
      'Регулируемый тариф против оптового рынка';

  @override
  String get washingMachine => 'Стиральная машина';

  @override
  String get dishwasher => 'Посудомоечная машина';

  @override
  String get tumbleDryer => 'Сушильная машина';

  @override
  String get waterHeater => 'Водонагреватель';

  @override
  String get electricCar => 'Электромобиль';

  @override
  String recommendedSlot(String start) {
    return 'Начать в $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'с $start до $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours ч';
  }

  @override
  String estimatedCost(String cost) {
    return 'Около $cost €';
  }

  @override
  String assumesPower(String watts) {
    return 'Оценка при мощности около $watts Вт';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Экономит около $amount € по сравнению с самым дорогим интервалом';
  }

  @override
  String get otherGoodSlots => 'Другие удачные часы';

  @override
  String get tomorrowBadge => 'Завтра';

  @override
  String get paidToUse => 'В этом интервале цена опускается ниже нуля';

  @override
  String get noWindowAvailable =>
      'На сегодня опубликовано недостаточно часов для этого. Попробуйте более короткую программу или вернитесь, когда появятся завтрашние цены.';

  @override
  String get noPricesYet => 'Цены ещё не сохранены. Подключитесь и обновите.';

  @override
  String get averagePriceLabel => 'Среднее';

  @override
  String get cheapestLabel => 'Минимум';

  @override
  String get dearestLabel => 'Максимум';

  @override
  String intervalsPublished(int count) {
    return 'Интервалы: $count';
  }

  @override
  String get regulatedTariff => 'Регулируемый';

  @override
  String get wholesaleMarket => 'Оптовый';

  @override
  String get defaultSourceBadge => 'По умолчанию';

  @override
  String get noDataPublished => 'За этот день ничего не опубликовано';

  @override
  String get compareExplainer =>
      'Регулируемый тариф (PVPC). Это то, что платит большинство домохозяйств. Оптовый рынок. Это то, что получают генерирующие компании: он колеблется сильнее и может опускаться ниже нуля при высокой выработке солнечной энергии.';

  @override
  String get retry => 'Повторить';

  @override
  String get badRequest => 'Запрос был некорректным.';

  @override
  String get somethingWentWrong => 'Не удалось связаться со службой цен.';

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
  String get light => 'Светлая';

  @override
  String get dark => 'Темная';

  @override
  String get system => 'Системная';

  @override
  String get liquidGlass => 'Жидкое стекло';

  @override
  String get descriptionLiquidGlass =>
      'Матирует панели, чтобы сквозь них просвечивал фон. Возвращается к сплошному при «Уменьшении прозрачности» или «Увеличении контраста».';

  @override
  String get bandCheap => 'Дёшево';

  @override
  String get bandAverage => 'Средне';

  @override
  String get bandAbove => 'Дорого';

  @override
  String get bandTop => 'Пик';

  @override
  String get widgetNoData => 'Цен пока нет';

  @override
  String get sectionAppearance => 'Оформление';

  @override
  String get sectionNotifications => 'Уведомления';

  @override
  String get sectionPrivacy => 'Конфиденциальность';

  @override
  String get sectionAbout => 'О приложении';

  @override
  String get nowLabel => 'Сейчас';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get privacyPolicyUnavailable =>
      'Не удалось загрузить политику конфиденциальности. Проверьте соединение и попробуйте снова.';

  @override
  String get analyticsTitle => 'Помочь улучшить PowerBill?';

  @override
  String get analyticsNoAccounts =>
      'В PowerBill нет учётных записей. Мы никогда не собираем ваше имя, адрес электронной почты или местоположение.';

  @override
  String get analyticsWhat =>
      'Если вы разрешите, мы считаем, какие экраны открываются и как часто, привязано к случайному идентификатору этой установки, а не к вам.';

  @override
  String get analyticsCrashes =>
      'Если вы разрешите, при сбое приложение также отправит отчёт с версией приложения, языком и серией цен, чтобы мы могли его исправить.';

  @override
  String get analyticsWhy =>
      'Это показывает, какие части приложения стоит улучшать. Ничего из этого не передаётся и не продаётся, и вы можете передумать в настройках.';

  @override
  String get analyticsAllow => 'Разрешить';

  @override
  String get analyticsDecline => 'Нет, спасибо';

  @override
  String get termsOfService => 'Условия использования';

  @override
  String get addWidget => 'Виджет на экране «Домой»';

  @override
  String get addWidgetAction => 'Добавить';

  @override
  String get addWidgetIosSteps =>
      'iOS не позволяет приложению добавить свой виджет. Нажмите и удерживайте экран «Домой», коснитесь «Править», затем «Добавить виджет» и выберите PowerBill.';

  @override
  String get gotIt => 'Понятно';

  @override
  String get sectionSupport => 'Поддержка';

  @override
  String get rateApp => 'Оценить PowerBill';

  @override
  String get reportProblem => 'Сообщить о проблеме';

  @override
  String get reportEmailSubject => 'PowerBill: сообщение о проблеме';

  @override
  String get reportEmailBody =>
      'Опишите, что произошло и чего вы ожидали вместо этого.\n\n---\nСтроки ниже помогают определить сборку. Пожалуйста, не удаляйте их.\n';

  @override
  String get reportEmailUnavailable =>
      'На этом устройстве не настроено ни одно почтовое приложение.';

  @override
  String get discoverTitle => 'Что умеет PowerBill';

  @override
  String get discoverSubtitle => 'Всё, что умеет приложение, в одном месте.';

  @override
  String get discoverEntry => 'Возможности';

  @override
  String get discoverNowDetail =>
      'Цена прямо сейчас и то, низкая она, средняя или высокая для сегодняшнего дня.';

  @override
  String get discoverForecastDetail =>
      'Каждый час суток на графике, а под ним, полный список.';

  @override
  String get discoverBestHoursDetail =>
      'Самое дешёвое окно для стиральной или посудомоечной машины либо сушилки, и сколько это экономит.';

  @override
  String get discoverCompareDetail =>
      'Регулируемый тариф рядом с оптовым рынком.';

  @override
  String get discoverHistoryDetail =>
      'Прошедшие дни и месяцы, чтобы увидеть, каким выходит сегодняшний.';

  @override
  String get discoverNotificationsDetail =>
      'Уведомления, когда начинается самый дешёвый час, когда начинается лучший интервал для долгой стирки или перед резким ростом цены.';

  @override
  String get discoverWidgetDetail =>
      'Сегодняшняя цена на главном экране, без открытия приложения.';

  @override
  String get discoverColorVisionDetail =>
      'Перекрашивает ценовые уровни под восемь видов цветового зрения и никогда не оставляет смысл одному лишь цвету.';

  @override
  String get discoverGlassDetail =>
      'Матовые панели, сквозь которые видны цены, на iOS.';

  @override
  String get discoverHapticsDetail =>
      'Удерживайте цену, чтобы почувствовать сегодняшний уровень, отстуканный азбукой Морзе.';

  @override
  String get bandHapticHint => 'Удерживайте, чтобы почувствовать уровень';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band, это $morse по Морзе';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'Текущая цена $price, $band для сегодняшнего дня';
  }

  @override
  String get a11yBandCheap => 'cheap';

  @override
  String get a11yBandAverage => 'на уровне средней';

  @override
  String get a11yBandAbove => 'выше средней';

  @override
  String get a11yChart =>
      'График сегодняшних цен по часам. Пролистайте список ниже для каждого часа.';

  @override
  String get a11yRefresh => 'Обновить сегодняшние цены';

  @override
  String get bandHapticTitle => 'Почувствовать цену';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'самая дорогая за день';

  @override
  String get romania => 'Румыния';

  @override
  String get saudiArabia => 'Саудовская Аравия';

  @override
  String costRenderedWithTax(String price) {
    return '$price (с НДС)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (без НДС)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (с НДС)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (без НДС)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'Сегодня от $low до $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'Сейчас, $period';
  }

  @override
  String get pricesExcludeTax => 'Указанные цены без налога.';

  @override
  String get hapticTitle => 'Чувствовать цену?';

  @override
  String get hapticWhat =>
      'Удерживайте цену на главном экране, и PowerBill отстучит сегодняшний уровень азбукой Морзе, одна буква, меньше секунды.';

  @override
  String get hapticWhy =>
      'Иначе уровень передают цвет, слово и полоса, всё это требует глаз. Здесь то же самое на ощупь, можно проверить уже в дверях.';

  @override
  String get hapticEnable => 'Включить';

  @override
  String get hapticSkip => 'Не сейчас';

  @override
  String get hapticSetting => 'Тактильный сигнал цены';

  @override
  String get alertCheapestHourTitle => 'Самый дешёвый час';

  @override
  String get alertCheapestHourBody => 'Начинается самый дешёвый час дня.';

  @override
  String get alertCheapestWindowTitle => 'Лучший интервал';

  @override
  String get alertCheapestWindowBody =>
      'Начинается лучшее время для стирки или сушки.';

  @override
  String get alertPriceSpikeTitle => 'Цена скоро вырастет';

  @override
  String get alertPriceSpikeBody => 'В следующий час цена резко вырастет.';

  @override
  String get alertBelowThresholdTitle => 'Ниже вашей цены';

  @override
  String get alertBelowThresholdBody =>
      'Цена опустилась до заданного вами значения.';

  @override
  String get alertThresholdDecrease => 'Уменьшить цену';

  @override
  String get alertThresholdIncrease => 'Увеличить цену';

  @override
  String get applianceAdd => 'Добавить';

  @override
  String get applianceNewTitle => 'Добавить прибор';

  @override
  String get applianceNameLabel => 'Название';

  @override
  String get applianceWattsLabel => 'Ватты';

  @override
  String applianceWattsRange(String min, String max) {
    return 'От $min до $max Вт';
  }

  @override
  String get applianceRunLabel => 'Сколько работает';

  @override
  String get applianceSave => 'Сохранить';

  @override
  String get widgetCheapestToday => 'Самое дешёвое сегодня';

  @override
  String get countdownStart => 'Следить на экране блокировки';

  @override
  String get countdownStop => 'Не следить';

  @override
  String get countdownWaiting => 'Скоро дешёвые часы';

  @override
  String get countdownRunning => 'Дешёвые часы сейчас';

  @override
  String get ranIt => 'Я включил';

  @override
  String get ranItDone => 'Записано';

  @override
  String get thisMonthTitle => 'В этом месяце';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запуска',
      many: '$count запусков',
      few: '$count запуска',
      one: '$count запуск',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'Они обошлись в $cost €';
  }

  @override
  String thisMonthSaved(String saved) {
    return 'На $saved € меньше, чем в худшие часы';
  }

  @override
  String get thisMonthBasis =>
      'По сравнению с самым дорогим окном той же длины, каждый день';

  @override
  String get yourTariffTitle => 'Ваш тариф';

  @override
  String get yourTariffInvite =>
      'Скажите, сколько вы платите, и мы сравним с PVPC.';

  @override
  String get yourTariffNotEnough => 'Пока недостаточно дней для сравнения.';

  @override
  String get yourTariffAdd => 'Добавить мой тариф';

  @override
  String get yourTariffEdit => 'Изменить';

  @override
  String yourTariffDearer(String gap) {
    return 'Ваш дороже на $gap €/кВтч';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'Ваш дешевле на $gap €/кВтч';
  }

  @override
  String get yourTariffLevel => 'Оба вровень';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'Ваш $mine, PVPC $market, за кВтч без налогов';
  }

  @override
  String yourTariffBasis(String days) {
    return 'За $days дней, при одинаковом потреблении каждый час';
  }

  @override
  String get yourTariffSheetTitle => 'Сколько вы платите';

  @override
  String get yourTariffBanded => 'Три цены по периодам';

  @override
  String get yourTariffBandedHint => 'Для договора 2.0TD';

  @override
  String get yourTariffFlat => 'Цена за кВтч';

  @override
  String get yourTariffPunta => 'Пик (punta)';

  @override
  String get yourTariffLlano => 'Средний (llano)';

  @override
  String get yourTariffValle => 'Ночной (valle)';

  @override
  String get yourTariffBeforeTax => 'Без налогов';

  @override
  String get yourTariffForget => 'Забыть мой тариф';

  @override
  String get chargeTitle => 'Зарядить машину';

  @override
  String get chargeOpen => 'Спланировать зарядку';

  @override
  String get chargeSubtitle =>
      'Самые дешёвые часы до вашего срока, даже если они не подряд.';

  @override
  String get chargeTarget => 'Нужно энергии (кВтч)';

  @override
  String get chargePower => 'Мощность зарядки (кВт)';

  @override
  String get chargeReadyBy => 'Готово к';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes мин';
  }

  @override
  String chargeDelivers(String energy) {
    return 'Даёт $energy кВтч';
  }

  @override
  String chargeAverage(String price, String unit) {
    return 'В среднем $price $unit';
  }

  @override
  String chargeShort(String energy) {
    return 'Не хватает $energy кВтч к этому времени';
  }

  @override
  String get sectionPrices => 'Цены';

  @override
  String get seriesLabel => 'Серия PVPC';

  @override
  String get seriesMainland => 'Полуостров, Канары и Балеары';

  @override
  String get seriesMainlandHint => 'Одна публикуемая цена на все три';

  @override
  String get seriesCeutaHint => 'Своя публикуемая цена';

  @override
  String get generationTitle => 'Сеть сегодня';

  @override
  String generationRenewable(String share) {
    return '$share возобновляемых';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams на кВтч';
  }

  @override
  String get generationDaily =>
      'За весь день. Почасовые данные не публикуются.';

  @override
  String get sharePlan => 'Поделиться планом';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: с $from до $to, около $cost €';
  }

  @override
  String get alertTomorrowSwitch => 'Самый дешёвый час завтра';

  @override
  String get alertTomorrowHint => 'Вечером в день публикации';

  @override
  String get digestTitle => 'Ваша неделя';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запуска, $cost €.',
      many: '$count запусков, $cost €.',
      few: '$count запуска, $cost €.',
      one: '$count запуск, $cost €.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days дней подряд.';
  }

  @override
  String get digestSwitch => 'Итоги недели';

  @override
  String get digestHint => 'В воскресенье вечером, что вы включали';

  @override
  String get updateTitle => 'Доступна новая версия';

  @override
  String get updateBody =>
      'Эта сборка больше не самая новая. Обновление принесёт последние исправления и улучшения.';

  @override
  String updateVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get updateNow => 'Обновить';

  @override
  String get updateLater => 'Позже';

  @override
  String get tomorrowAverageLabel => 'Завтра в среднем';

  @override
  String tomorrowPendingValue(String time) {
    return 'После $time';
  }

  @override
  String get tomorrowPendingDetail => 'Когда опубликуют цены на завтра';

  @override
  String tomorrowBelow(String percent) {
    return 'На $percent% дешевле, чем сегодня';
  }

  @override
  String tomorrowAbove(String percent) {
    return 'На $percent% дороже, чем сегодня';
  }

  @override
  String get tomorrowLevel => 'Примерно как сегодня';

  @override
  String tomorrowCheapestAt(String period) {
    return 'Дешевле всего: $period';
  }

  @override
  String get windowCostLabel => 'Обойдётся примерно в';

  @override
  String get windowSavingLabel => 'Экономия примерно';

  @override
  String get windowSavingDetail => 'по сравнению с самым дорогим временем';

  @override
  String get quietHoursTitle => 'Тихие часы';

  @override
  String get quietHoursHint => 'Уведомления приходят без звука и вибрации';

  @override
  String get quietHoursFrom => 'С';

  @override
  String get quietHoursUntil => 'До';

  @override
  String get notificationShow => 'Показать';

  @override
  String startNowUntil(String end) {
    return 'Начните сейчас, дёшево до $end';
  }

  @override
  String get cheapestStillToCome => 'Минимум впереди';

  @override
  String get pricesIncludeTax => 'Указанные цены с налогом.';

  @override
  String get compareTaxNote =>
      'Цены тарифов с налогом. Оптовый рынок показан без налога.';

  @override
  String sameAsSourceToday(String source) {
    return 'Сегодня цены как у $source';
  }
}
