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
  String get dynamicNotification => 'Динамические уведомления';

  @override
  String get descriptionDynamicNotification =>
      'Включите динамические уведомления, чтобы получать обновления в реальном времени о том, когда стоимость выше/ниже. Будьте в курсе и принимайте более разумные решения относительно использования энергии.';

  @override
  String get lowestFareNotification => 'Самый дешёвый час';

  @override
  String get descriptionLowestFareNotification =>
      'Когда начинается самый дешёвый час дня.';

  @override
  String get aboveAvgNotification => 'Цена выше средней';

  @override
  String get descriptionAboveAvgNotification =>
      'Когда цена поднимается выше средней за день.';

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
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Прогноз потребления энергии';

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
    return 'Около $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Оценка при мощности около $watts Вт';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Экономит около $amount EUR по сравнению с самым дорогим интервалом';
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
      'Регулируемый тариф (PVPC) — это то, что платит большинство домохозяйств. Оптовый рынок — это то, что получают генерирующие компании: он колеблется сильнее и может опускаться ниже нуля при высокой выработке солнечной энергии.';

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

  @override
  String get liquidGlass => 'Жидкое стекло';

  @override
  String get descriptionLiquidGlass =>
      'Матирует панели и листы, чтобы сквозь них просвечивал фон. Возвращается к сплошному при «Уменьшении прозрачности» или «Увеличении контраста».';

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
  String get windowNotification => 'Самое дешёвое окно';

  @override
  String get descriptionWindowNotification =>
      'Когда приближается самый дешёвый трёхчасовой интервал.';

  @override
  String get freeNotification => 'Почти бесплатно';

  @override
  String get descriptionFreeNotification =>
      'Когда цена падает до цента за кВт·ч или ниже.';

  @override
  String get unusualNotification => 'Необычный день';

  @override
  String get descriptionUnusualNotification =>
      'Когда день сильно отличается от последних тридцати.';

  @override
  String get spikeNotification => 'Цена вот-вот вырастет';

  @override
  String get descriptionSpikeNotification =>
      'Когда следующий час стоит вдвое дороже текущего.';

  @override
  String get sectionAppearance => 'Оформление';

  @override
  String get sectionNotifications => 'Уведомления';

  @override
  String get sectionPrivacy => 'Конфиденциальность';

  @override
  String get sectionAbout => 'О приложении';

  @override
  String get materialStandard => 'Обычный';

  @override
  String get sectionMaterial => 'Материал';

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
      'Если вы разрешите, мы считаем, какие экраны открываются и как часто, — привязано к случайному идентификатору этой установки, а не к вам.';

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
  String get dynamicNotification => 'Динамические уведомления';

  @override
  String get descriptionDynamicNotification =>
      'Включите динамические уведомления, чтобы получать обновления в реальном времени о том, когда стоимость выше/ниже. Будьте в курсе и принимайте более разумные решения относительно использования энергии.';

  @override
  String get lowestFareNotification => 'Самый дешёвый час';

  @override
  String get descriptionLowestFareNotification =>
      'Когда начинается самый дешёвый час дня.';

  @override
  String get aboveAvgNotification => 'Цена выше средней';

  @override
  String get descriptionAboveAvgNotification =>
      'Когда цена поднимается выше средней за день.';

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
  String chartTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat('H:mm', localeName);
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get energyConsumptionForecast => 'Прогноз потребления энергии';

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
    return 'Около $cost EUR';
  }

  @override
  String assumesPower(String watts) {
    return 'Оценка при мощности около $watts Вт';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'Экономит около $amount EUR по сравнению с самым дорогим интервалом';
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
      'Регулируемый тариф (PVPC) — это то, что платит большинство домохозяйств. Оптовый рынок — это то, что получают генерирующие компании: он колеблется сильнее и может опускаться ниже нуля при высокой выработке солнечной энергии.';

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

  @override
  String get liquidGlass => 'Жидкое стекло';

  @override
  String get descriptionLiquidGlass =>
      'Матирует панели и листы, чтобы сквозь них просвечивал фон. Возвращается к сплошному при «Уменьшении прозрачности» или «Увеличении контраста».';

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
  String get windowNotification => 'Самое дешёвое окно';

  @override
  String get descriptionWindowNotification =>
      'Когда приближается самый дешёвый трёхчасовой интервал.';

  @override
  String get freeNotification => 'Почти бесплатно';

  @override
  String get descriptionFreeNotification =>
      'Когда цена падает до цента за кВт·ч или ниже.';

  @override
  String get unusualNotification => 'Необычный день';

  @override
  String get descriptionUnusualNotification =>
      'Когда день сильно отличается от последних тридцати.';

  @override
  String get spikeNotification => 'Цена вот-вот вырастет';

  @override
  String get descriptionSpikeNotification =>
      'Когда следующий час стоит вдвое дороже текущего.';

  @override
  String get sectionAppearance => 'Оформление';

  @override
  String get sectionNotifications => 'Уведомления';

  @override
  String get sectionPrivacy => 'Конфиденциальность';

  @override
  String get sectionAbout => 'О приложении';

  @override
  String get materialStandard => 'Обычный';

  @override
  String get sectionMaterial => 'Материал';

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
      'Если вы разрешите, мы считаем, какие экраны открываются и как часто, — привязано к случайному идентификатору этой установки, а не к вам.';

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
}
