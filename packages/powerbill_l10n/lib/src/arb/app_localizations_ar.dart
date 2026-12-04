// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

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
    return '$cost $currency (شامل الضريبة)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (بدون ضريبة)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'من $fromString إلى $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'الإعدادات';

  @override
  String get openSourceLicenses => 'تراخيص المصادر المفتوحة';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill الإصدار $version';
  }

  @override
  String get authors => '© 2025 PowerBill. جميع الحقوق محفوظة.';

  @override
  String get detailBrief =>
      '‏PowerBill أداة قوية لمتابعة استهلاكك للكهرباء وتحليله. يعرض أنماط استهلاكك بالتفصيل ويساعدك على اتخاذ قرارات مدروسة.';

  @override
  String get language => 'اللغة';

  @override
  String get ukrainian => 'أوكرانيا';

  @override
  String get polish => 'بولندا';

  @override
  String get unitedKingdom => 'المملكة المتحدة';

  @override
  String get valencian => 'البلنسية';

  @override
  String get catalan => 'الكتالونية';

  @override
  String get asturian => 'الأسترية';

  @override
  String get basque => 'الباسكية';

  @override
  String get galician => 'الغاليسية';

  @override
  String get usa => 'الولايات المتحدة';

  @override
  String get italy => 'إيطاليا';

  @override
  String get spain => 'إسبانيا';

  @override
  String get germany => 'ألمانيا';

  @override
  String get france => 'فرنسا';

  @override
  String get portugal => 'البرتغال';

  @override
  String get russia => 'روسيا';

  @override
  String get japan => 'اليابان';

  @override
  String get china => 'الصين';

  @override
  String get korea => 'كوريا';

  @override
  String get india => 'الهند';

  @override
  String get brazil => 'البرازيل';

  @override
  String get mexico => 'المكسيك';

  @override
  String get argentina => 'الأرجنتين';

  @override
  String get chile => 'تشيلي';

  @override
  String get colombia => 'كولومبيا';

  @override
  String get peru => 'بيرو';

  @override
  String get venezuela => 'فنزويلا';

  @override
  String get ecuador => 'الإكوادور';

  @override
  String get bolivia => 'بوليفيا';

  @override
  String get paraguay => 'باراغواي';

  @override
  String get uruguay => 'أوروغواي';

  @override
  String get costaRica => 'كوستاريكا';

  @override
  String get panama => 'بنما';

  @override
  String get nicaragua => 'نيكاراغوا';

  @override
  String get honduras => 'هندوراس';

  @override
  String get elSalvador => 'السلفادور';

  @override
  String get guatemala => 'غواتيمالا';

  @override
  String get belize => 'بليز';

  @override
  String get cuba => 'كوبا';

  @override
  String get dominicanRepublic => 'الدومينيكان';

  @override
  String get puertoRico => 'بورتوريكو';

  @override
  String get haiti => 'هايتي';

  @override
  String get jamaica => 'جامايكا';

  @override
  String get bahamas => 'الباهاما';

  @override
  String get barbados => 'بربادوس';

  @override
  String get trinidadAndTobago => 'ترينيداد وتوباغو';

  @override
  String get guyana => 'غيانا';

  @override
  String get suriname => 'سورينام';

  @override
  String get sweden => 'السويد';

  @override
  String get norway => 'النرويج';

  @override
  String get denmark => 'الدنمارك';

  @override
  String get finland => 'فنلندا';

  @override
  String get iceland => 'آيسلندا';

  @override
  String get turkey => 'تركيا';

  @override
  String get belgium => 'بلجيكا';

  @override
  String get switzerland => 'سويسرا';

  @override
  String get poland => 'بولندا';

  @override
  String get canada => 'كندا';

  @override
  String get thailand => 'تايلاند';

  @override
  String get vietnam => 'فيتنام';

  @override
  String get southKorea => 'كوريا الجنوبية';

  @override
  String get taiwan => 'تايوان';

  @override
  String get indonesia => 'إندونيسيا';

  @override
  String get netherlands => 'هولندا';

  @override
  String get changeLanguage => 'تغيير اللغة';

  @override
  String get selectLanguage => 'اختر اللغة';

  @override
  String get theme => 'المظهر';

  @override
  String get changeTheme => 'تغيير المظهر';

  @override
  String get selectTheme => 'اختر المظهر';

  @override
  String get font => 'الخط';

  @override
  String get changeFont => 'تغيير الخط';

  @override
  String get selectFont => 'اختر الخط';

  @override
  String get colorBlindness => 'رؤية الألوان';

  @override
  String get selectColorBlindness => 'اختر وضع عمى الألوان';

  @override
  String get changeColorBlindness => 'تغيير وضع عمى الألوان';

  @override
  String get color => 'اللون';

  @override
  String get changeColor => 'تغيير اللون';

  @override
  String get selectColor => 'اختر اللون';

  @override
  String get none => 'بدون';

  @override
  String get protanopia => 'عمى الأحمر';

  @override
  String get deuteranopia => 'عمى الأخضر';

  @override
  String get tritanopia => 'عمى الأزرق';

  @override
  String get achromatopsia => 'انعدام رؤية الألوان';

  @override
  String get achromatomaly => 'ضعف رؤية الألوان';

  @override
  String get tritanomaly => 'ضعف الأزرق';

  @override
  String get deuteranomaly => 'ضعف الأخضر';

  @override
  String get protanomaly => 'ضعف الأحمر';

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
      'تعذّر الوصول إلى إعدادات الإشعارات. سنحاول مجددًا في المرة القادمة التي تفتح فيها هذه الشاشة.';

  @override
  String get peakTime => 'ساعة الذروة';

  @override
  String get detailPeakTime => 'السعر أعلى من المتوسط.';

  @override
  String get gdpr => 'اللائحة العامة لحماية البيانات';

  @override
  String get dataCollection => 'جمع البيانات واستخدامها';

  @override
  String get accept => 'موافق';

  @override
  String get decline => 'رفض';

  @override
  String get update => 'تحديث';

  @override
  String get dayPrices => 'أسعار اليوم';

  @override
  String get chronologicalPrice => 'السعر بحسب الساعة';

  @override
  String get history => 'السجل';

  @override
  String get historySubtitle =>
      'تصفّح الأيام السابقة. اضغط على يوم لعرض التفاصيل كاملة.';

  @override
  String get monthAverage => 'متوسط الشهر';

  @override
  String get cheapestDay => 'أرخص يوم';

  @override
  String get dearestDay => 'أغلى يوم';

  @override
  String get noHistoryForMonth => 'لا توجد أسعار منشورة لهذا الشهر.';

  @override
  String get previousMonth => 'الشهر السابق';

  @override
  String get nextMonth => 'الشهر التالي';

  @override
  String get todayBadge => 'اليوم';

  @override
  String get cheaperLegend => 'أرخص';

  @override
  String get dearerLegend => 'أغلى';

  @override
  String get bestHours => 'أفضل الساعات';

  @override
  String get bestHoursSubtitle => 'أرخص وقت لتشغيله';

  @override
  String get compareSources => 'مقارنة';

  @override
  String get compareSourcesSubtitle => 'التعرفة المنظّمة مقابل سوق الجملة';

  @override
  String get washingMachine => 'غسالة الملابس';

  @override
  String get dishwasher => 'غسالة الصحون';

  @override
  String get tumbleDryer => 'مجفف الملابس';

  @override
  String get waterHeater => 'سخان المياه';

  @override
  String get electricCar => 'سيارة كهربائية';

  @override
  String recommendedSlot(String start) {
    return 'ابدأ في $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'من $start إلى $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours ساعة';
  }

  @override
  String estimatedCost(String cost) {
    return 'نحو $cost يورو';
  }

  @override
  String assumesPower(String watts) {
    return 'تقدير، بافتراض نحو $watts واط';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'يوفّر نحو $amount يورو مقارنة بأغلى فترة';
  }

  @override
  String get otherGoodSlots => 'فترات جيدة أخرى';

  @override
  String get tomorrowBadge => 'غدًا';

  @override
  String get paidToUse => 'ينزل السعر تحت الصفر في هذه الفترة';

  @override
  String get noWindowAvailable =>
      'لم تعد هناك ساعات منشورة كافية اليوم لهذا البرنامج. جرّب دورة أقصر، أو عُد عند صدور أسعار الغد.';

  @override
  String get noPricesYet => 'لا توجد أسعار محفوظة بعد. أعد الاتصال ثم حدّث.';

  @override
  String get averagePriceLabel => 'المتوسط';

  @override
  String get cheapestLabel => 'الأرخص';

  @override
  String get dearestLabel => 'الأغلى';

  @override
  String intervalsPublished(int count) {
    return '$count فترة';
  }

  @override
  String get regulatedTariff => 'منظّمة';

  @override
  String get wholesaleMarket => 'الجملة';

  @override
  String get defaultSourceBadge => 'الافتراضي';

  @override
  String get noDataPublished => 'لا يوجد شيء منشور لهذا اليوم';

  @override
  String get compareExplainer =>
      'التعرفة المنظّمة (PVPC) هي ما تدفعه معظم المنازل. أما سوق الجملة فهو ما يتقاضاه المنتجون: يتحرك أكثر وقد ينزل تحت الصفر عندما يرتفع إنتاج الطاقة الشمسية.';

  @override
  String get retry => 'حاول مجددًا';

  @override
  String get badRequest => 'الطلب غير صالح.';

  @override
  String get somethingWentWrong => 'تعذّر الوصول إلى خدمة الأسعار.';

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
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get system => 'النظام';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'يجعل الأشرطة ضبابية بحيث يظهر ما خلفها. يعود صلبًا مع تقليل الشفافية أو زيادة التباين.';

  @override
  String get bandCheap => 'منخفض';

  @override
  String get bandAverage => 'متوسط';

  @override
  String get bandAbove => 'مرتفع';

  @override
  String get bandTop => 'ذروة';

  @override
  String get widgetNoData => 'لا أسعار بعد';

  @override
  String get sectionAppearance => 'المظهر';

  @override
  String get sectionNotifications => 'الإشعارات';

  @override
  String get sectionPrivacy => 'الخصوصية';

  @override
  String get sectionAbout => 'حول';

  @override
  String get nowLabel => 'الآن';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get privacyPolicyUnavailable =>
      'تعذّر تحميل سياسة الخصوصية. تحقّق من الاتصال ثم حاول مجددًا.';

  @override
  String get analyticsTitle => 'هل تساعدنا في تحسين PowerBill؟';

  @override
  String get analyticsNoAccounts =>
      '‏PowerBill بلا حسابات. لا نجمع أبدًا اسمك أو بريدك الإلكتروني أو موقعك.';

  @override
  String get analyticsWhat =>
      'إذا سمحت بذلك، فإننا نحصي الشاشات التي تُفتح وعدد مرات فتحها، مرتبطة بمعرّف عشوائي لهذا التثبيت، ولا ترتبط بك أبدًا.';

  @override
  String get analyticsCrashes =>
      'إذا سمحت بذلك، يرسل التطبيق عند تعطله تقريرًا يتضمن إصدار التطبيق واللغة وسلسلة الأسعار حتى نتمكن من إصلاحه.';

  @override
  String get analyticsWhy =>
      'هذا يوضح لنا أي أجزاء التطبيق تستحق التحسين. لا شيء مما تفعله هنا يُشارك أو يُباع، ويمكنك تغيير رأيك في الإعدادات في أي وقت.';

  @override
  String get analyticsAllow => 'أسمح';

  @override
  String get analyticsDecline => 'لا، شكرًا';

  @override
  String get termsOfService => 'شروط الخدمة';

  @override
  String get addWidget => 'أداة الشاشة الرئيسية';

  @override
  String get addWidgetAction => 'إضافة';

  @override
  String get addWidgetIosSteps =>
      'لا يسمح iOS للتطبيق بإضافة أداته بنفسه. اضغط مطولًا على الشاشة الرئيسية، ثم اضغط تحرير، ثم إضافة أداة، واختر PowerBill.';

  @override
  String get gotIt => 'فهمت';

  @override
  String get sectionSupport => 'الدعم';

  @override
  String get rateApp => 'قيّم PowerBill';

  @override
  String get reportProblem => 'الإبلاغ عن مشكلة';

  @override
  String get reportEmailSubject => 'PowerBill: بلاغ عن مشكلة';

  @override
  String get reportEmailBody =>
      'صف ما حدث، وما الذي كنت تتوقعه بدلًا منه.\n\n---\nالأسطر أدناه تساعد على تحديد الإصدار. من فضلك أبقِها كما هي.\n';

  @override
  String get reportEmailUnavailable =>
      'لا يوجد تطبيق بريد مُعد على هذا الجهاز.';

  @override
  String get discoverTitle => 'ماذا يفعل PowerBill';

  @override
  String get discoverSubtitle => 'كل ما يستطيع التطبيق فعله، في مكان واحد.';

  @override
  String get discoverEntry => 'الميزات';

  @override
  String get discoverNowDetail =>
      'السعر في هذه اللحظة، وهل هو منخفض أم متوسط أم مرتفع بالنسبة لليوم.';

  @override
  String get discoverForecastDetail =>
      'كل ساعة من اليوم في رسم بياني، مع القائمة الكاملة أسفله.';

  @override
  String get discoverBestHoursDetail =>
      'أرخص فترة لتشغيل الغسالة أو غسالة الصحون أو المجفف، وكم توفّر.';

  @override
  String get discoverCompareDetail =>
      'التعرفة المنظّمة مقابل سوق الجملة، جنبًا إلى جنب.';

  @override
  String get discoverHistoryDetail =>
      'الأيام والأشهر السابقة، لترى موقع اليوم منها.';

  @override
  String get discoverNotificationsDetail =>
      'تنبيهات عند بدء أرخص ساعة، وعند بدء أفضل فترة لدورة طويلة، وقبل ارتفاع السعر بشدة.';

  @override
  String get discoverWidgetDetail =>
      'سعر اليوم على شاشتك الرئيسية، دون فتح التطبيق.';

  @override
  String get discoverColorVisionDetail =>
      'يعيد تلوين مستويات السعر لثمانية أنواع من رؤية الألوان، ولا يترك اللون وحده يحمل المعنى أبدًا.';

  @override
  String get discoverGlassDetail =>
      'أشرطة ضبابية تُظهر الأسعار من خلفها، على iOS.';

  @override
  String get discoverHapticsDetail =>
      'اضغط مطولًا على السعر لتشعر بمستوى اليوم مطروقًا بشيفرة مورس.';

  @override
  String get bandHapticHint => 'اضغط مطولًا لتشعر بالمستوى';

  @override
  String bandHapticMorse(String band, String morse) {
    return '‏$band هو $morse بشيفرة مورس';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'السعر الحالي $price، $band لليوم';
  }

  @override
  String get a11yBandCheap => 'منخفض';

  @override
  String get a11yBandAverage => 'متوسط';

  @override
  String get a11yBandAbove => 'أعلى من المتوسط';

  @override
  String get a11yChart =>
      'رسم بياني لأسعار اليوم ساعة بساعة. مرّر في القائمة أدناه لكل ساعة.';

  @override
  String get a11yRefresh => 'إعادة تحميل أسعار اليوم';

  @override
  String get bandHapticTitle => 'اشعر بالسعر';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'الأغلى في اليوم';

  @override
  String get romania => 'رومانيا';

  @override
  String get saudiArabia => 'السعودية';

  @override
  String costRenderedWithTax(String price) {
    return '$price (شامل الضريبة)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (بدون ضريبة)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (شامل الضريبة)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (بدون ضريبة)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'اليوم من $low إلى $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'الآن، $period';
  }

  @override
  String get pricesExcludeTax => 'الأسعار المعروضة بدون ضريبة.';

  @override
  String get hapticTitle => 'هل تريد الشعور بالسعر؟';

  @override
  String get hapticWhat =>
      'اضغط مطولًا على السعر في الشاشة الرئيسية وسيطرق PowerBill مستوى اليوم بشيفرة مورس: حرف واحد، في أقل من ثانية.';

  @override
  String get hapticWhy =>
      'المستوى تحمله عادةً ألوان وكلمة وشريط، وكلها تحتاج النظر. هذه المعلومة نفسها عبر اللمس، يمكنك التحقق منها وأنت خارج من الباب.';

  @override
  String get hapticEnable => 'تفعيل';

  @override
  String get hapticSkip => 'ليس الآن';

  @override
  String get hapticSetting => 'تنبيه لمسي للسعر';

  @override
  String get alertCheapestHourTitle => 'أرخص ساعة';

  @override
  String get alertCheapestHourBody => 'تبدأ الآن أرخص ساعة في اليوم.';

  @override
  String get alertCheapestWindowTitle => 'أفضل فترة';

  @override
  String get alertCheapestWindowBody =>
      'تبدأ الآن أفضل فترة لتشغيل الغسالة أو المجفف.';

  @override
  String get alertPriceSpikeTitle => 'السعر سيرتفع';

  @override
  String get alertPriceSpikeBody => 'يرتفع السعر بشدة في الساعة القادمة.';

  @override
  String get alertBelowThresholdTitle => 'أقل من السعر الذي حددته';

  @override
  String get alertBelowThresholdBody => 'انخفض السعر إلى المبلغ الذي حددته.';

  @override
  String get alertThresholdDecrease => 'خفض السعر';

  @override
  String get alertThresholdIncrease => 'رفع السعر';

  @override
  String get applianceAdd => 'إضافة';

  @override
  String get applianceNewTitle => 'إضافة جهاز';

  @override
  String get applianceNameLabel => 'الاسم';

  @override
  String get applianceWattsLabel => 'واط';

  @override
  String applianceWattsRange(String min, String max) {
    return 'من $min إلى $max واط';
  }

  @override
  String get applianceRunLabel => 'مدة التشغيل';

  @override
  String get applianceSave => 'حفظ';

  @override
  String get widgetCheapestToday => 'الأرخص اليوم';

  @override
  String get countdownStart => 'تتبع على شاشة القفل';

  @override
  String get countdownStop => 'إيقاف التتبع';

  @override
  String get countdownWaiting => 'ساعات رخيصة قادمة';

  @override
  String get countdownRunning => 'ساعات رخيصة الآن';

  @override
  String get ranIt => 'شغّلته';

  @override
  String get ranItDone => 'تم التسجيل';

  @override
  String get thisMonthTitle => 'هذا الشهر';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تشغيل',
      many: '$count تشغيلاً',
      few: '$count تشغيلات',
      two: 'تشغيلان',
      one: 'تشغيل واحد',
      zero: 'لا تشغيلات',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'كلفت $cost يورو';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved يورو أقل من أغلى الساعات';
  }

  @override
  String get thisMonthBasis => 'مقارنة بأغلى فترة بالمدة نفسها، كل يوم';

  @override
  String get yourTariffTitle => 'تعرفتك';

  @override
  String get yourTariffInvite => 'أخبرنا بما تدفعه وسنقارنه بسعر PVPC.';

  @override
  String get yourTariffNotEnough => 'لا توجد أيام كافية للمقارنة بعد.';

  @override
  String get yourTariffAdd => 'إضافة تعرفتي';

  @override
  String get yourTariffEdit => 'تعديل';

  @override
  String yourTariffDearer(String gap) {
    return 'تعرفتك أغلى بـ $gap يورو/كيلوواط ساعة';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'تعرفتك أرخص بـ $gap يورو/كيلوواط ساعة';
  }

  @override
  String get yourTariffLevel => 'الاثنتان متعادلتان';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'تعرفتك $mine، PVPC $market، لكل كيلوواط ساعة قبل الضريبة';
  }

  @override
  String yourTariffBasis(String days) {
    return 'على مدى $days يومًا، بافتراض الاستهلاك نفسه كل ساعة';
  }

  @override
  String get yourTariffSheetTitle => 'ما تدفعه';

  @override
  String get yourTariffBanded => 'ثلاثة أسعار حسب الفترة';

  @override
  String get yourTariffBandedHint => 'لعقد 2.0TD';

  @override
  String get yourTariffFlat => 'السعر لكل كيلوواط ساعة';

  @override
  String get yourTariffPunta => 'الذروة (punta)';

  @override
  String get yourTariffLlano => 'المتوسطة (llano)';

  @override
  String get yourTariffValle => 'المنخفضة (valle)';

  @override
  String get yourTariffBeforeTax => 'قبل الضريبة';

  @override
  String get yourTariffForget => 'نسيان تعرفتي';

  @override
  String get chargeTitle => 'شحن السيارة';

  @override
  String get chargeOpen => 'خطط لعملية شحن';

  @override
  String get chargeSubtitle =>
      'أرخص الساعات قبل الموعد الذي حددته، حتى لو لم تكن متتالية.';

  @override
  String get chargeTarget => 'الطاقة المطلوبة (كيلوواط ساعة)';

  @override
  String get chargePower => 'قدرة الشاحن (كيلوواط)';

  @override
  String get chargeReadyBy => 'جاهز عند';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes دقيقة';
  }

  @override
  String chargeDelivers(String energy) {
    return 'يوفر $energy كيلوواط ساعة';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit في المتوسط';
  }

  @override
  String chargeShort(String energy) {
    return 'ينقص $energy كيلوواط ساعة حتى ذلك الحين';
  }

  @override
  String get sectionPrices => 'الأسعار';

  @override
  String get seriesLabel => 'سلسلة PVPC';

  @override
  String get seriesMainland => 'شبه الجزيرة وجزر الكناري والبليار';

  @override
  String get seriesMainlandHint => 'سعر منشور واحد للثلاثة';

  @override
  String get seriesCeutaHint => 'له سعره المنشور الخاص';

  @override
  String get generationTitle => 'الشبكة اليوم';

  @override
  String generationRenewable(String share) {
    return '$share متجددة';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams لكل كيلوواط ساعة';
  }

  @override
  String get generationDaily => 'لليوم كله. لا تُنشر بيانات بالساعة.';

  @override
  String get sharePlan => 'مشاركة الخطة';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: من $from إلى $to، حوالي $cost يورو';
  }

  @override
  String get alertTomorrowSwitch => 'أرخص ساعة غدًا';

  @override
  String get alertTomorrowHint => 'مساء يوم نشر الأسعار';

  @override
  String get digestTitle => 'أسبوعك';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تشغيل، $cost يورو.',
      many: '$count تشغيلاً، $cost يورو.',
      few: '$count تشغيلات، $cost يورو.',
      two: 'تشغيلان، $cost يورو.',
      one: 'تشغيل واحد، $cost يورو.',
      zero: 'لا تشغيلات، $cost يورو.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days أيام متتالية.';
  }

  @override
  String get digestSwitch => 'الملخص الأسبوعي';

  @override
  String get digestHint => 'مساء الأحد، ما الذي شغّلته';

  @override
  String get updateTitle => 'تتوفر نسخة جديدة';

  @override
  String get updateBody =>
      'هذه النسخة لم تعد الأحدث. التحديث يجلب أحدث الإصلاحات والتحسينات.';

  @override
  String updateVersion(String version) {
    return 'النسخة $version';
  }

  @override
  String get updateNow => 'تحديث';

  @override
  String get updateLater => 'لاحقًا';

  @override
  String get tomorrowAverageLabel => 'غدًا، في المتوسط';

  @override
  String tomorrowPendingValue(String time) {
    return 'بعد $time';
  }

  @override
  String get tomorrowPendingDetail => 'عند نشر أسعار اليوم التالي';

  @override
  String tomorrowBelow(String percent) {
    return 'أرخص من اليوم بنسبة $percent٪';
  }

  @override
  String tomorrowAbove(String percent) {
    return 'أغلى من اليوم بنسبة $percent٪';
  }

  @override
  String get tomorrowLevel => 'مثل اليوم تقريبًا';

  @override
  String tomorrowCheapestAt(String period) {
    return 'الأرخص: $period';
  }

  @override
  String get windowCostLabel => 'التكلفة تقريبًا';

  @override
  String get windowSavingLabel => 'توفير تقريبًا';

  @override
  String get windowSavingDetail => 'مقارنة بأغلى فترة';

  @override
  String get quietHoursTitle => 'ساعات الهدوء';

  @override
  String get quietHoursHint => 'تصل التنبيهات دون صوت أو اهتزاز';

  @override
  String get quietHoursFrom => 'من';

  @override
  String get quietHoursUntil => 'حتى';

  @override
  String get notificationShow => 'عرض';

  @override
  String startNowUntil(String end) {
    return 'ابدأ الآن، رخيص حتى $end';
  }

  @override
  String get cheapestStillToCome => 'الأرخص فيما تبقى';

  @override
  String get pricesIncludeTax => 'الأسعار المعروضة تشمل الضريبة.';

  @override
  String get compareTaxNote =>
      'أسعار التعرفة تشمل الضريبة، وسعر سوق الجملة بدون ضريبة.';

  @override
  String sameAsSourceToday(String source) {
    return 'نفس أسعار $source اليوم';
  }
}

/// The translations for Arabic, as used in Saudi Arabia (`ar_SA`).
class AppLocalizationsArSa extends AppLocalizationsAr {
  AppLocalizationsArSa() : super('ar_SA');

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
    return '$cost $currency (شامل الضريبة)';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency (بدون ضريبة)';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return 'من $fromString إلى $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => 'الإعدادات';

  @override
  String get openSourceLicenses => 'تراخيص المصادر المفتوحة';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill الإصدار $version';
  }

  @override
  String get authors => '© 2025 PowerBill. جميع الحقوق محفوظة.';

  @override
  String get detailBrief =>
      '‏PowerBill أداة قوية لمتابعة استهلاكك للكهرباء وتحليله. يعرض أنماط استهلاكك بالتفصيل ويساعدك على اتخاذ قرارات مدروسة.';

  @override
  String get language => 'اللغة';

  @override
  String get ukrainian => 'أوكرانيا';

  @override
  String get polish => 'بولندا';

  @override
  String get unitedKingdom => 'المملكة المتحدة';

  @override
  String get valencian => 'البلنسية';

  @override
  String get catalan => 'الكتالونية';

  @override
  String get asturian => 'الأسترية';

  @override
  String get basque => 'الباسكية';

  @override
  String get galician => 'الغاليسية';

  @override
  String get usa => 'الولايات المتحدة';

  @override
  String get italy => 'إيطاليا';

  @override
  String get spain => 'إسبانيا';

  @override
  String get germany => 'ألمانيا';

  @override
  String get france => 'فرنسا';

  @override
  String get portugal => 'البرتغال';

  @override
  String get russia => 'روسيا';

  @override
  String get japan => 'اليابان';

  @override
  String get china => 'الصين';

  @override
  String get korea => 'كوريا';

  @override
  String get india => 'الهند';

  @override
  String get brazil => 'البرازيل';

  @override
  String get mexico => 'المكسيك';

  @override
  String get argentina => 'الأرجنتين';

  @override
  String get chile => 'تشيلي';

  @override
  String get colombia => 'كولومبيا';

  @override
  String get peru => 'بيرو';

  @override
  String get venezuela => 'فنزويلا';

  @override
  String get ecuador => 'الإكوادور';

  @override
  String get bolivia => 'بوليفيا';

  @override
  String get paraguay => 'باراغواي';

  @override
  String get uruguay => 'أوروغواي';

  @override
  String get costaRica => 'كوستاريكا';

  @override
  String get panama => 'بنما';

  @override
  String get nicaragua => 'نيكاراغوا';

  @override
  String get honduras => 'هندوراس';

  @override
  String get elSalvador => 'السلفادور';

  @override
  String get guatemala => 'غواتيمالا';

  @override
  String get belize => 'بليز';

  @override
  String get cuba => 'كوبا';

  @override
  String get dominicanRepublic => 'الدومينيكان';

  @override
  String get puertoRico => 'بورتوريكو';

  @override
  String get haiti => 'هايتي';

  @override
  String get jamaica => 'جامايكا';

  @override
  String get bahamas => 'الباهاما';

  @override
  String get barbados => 'بربادوس';

  @override
  String get trinidadAndTobago => 'ترينيداد وتوباغو';

  @override
  String get guyana => 'غيانا';

  @override
  String get suriname => 'سورينام';

  @override
  String get sweden => 'السويد';

  @override
  String get norway => 'النرويج';

  @override
  String get denmark => 'الدنمارك';

  @override
  String get finland => 'فنلندا';

  @override
  String get iceland => 'آيسلندا';

  @override
  String get turkey => 'تركيا';

  @override
  String get belgium => 'بلجيكا';

  @override
  String get switzerland => 'سويسرا';

  @override
  String get poland => 'بولندا';

  @override
  String get canada => 'كندا';

  @override
  String get thailand => 'تايلاند';

  @override
  String get vietnam => 'فيتنام';

  @override
  String get southKorea => 'كوريا الجنوبية';

  @override
  String get taiwan => 'تايوان';

  @override
  String get indonesia => 'إندونيسيا';

  @override
  String get netherlands => 'هولندا';

  @override
  String get changeLanguage => 'تغيير اللغة';

  @override
  String get selectLanguage => 'اختر اللغة';

  @override
  String get theme => 'المظهر';

  @override
  String get changeTheme => 'تغيير المظهر';

  @override
  String get selectTheme => 'اختر المظهر';

  @override
  String get font => 'الخط';

  @override
  String get changeFont => 'تغيير الخط';

  @override
  String get selectFont => 'اختر الخط';

  @override
  String get colorBlindness => 'رؤية الألوان';

  @override
  String get selectColorBlindness => 'اختر وضع عمى الألوان';

  @override
  String get changeColorBlindness => 'تغيير وضع عمى الألوان';

  @override
  String get color => 'اللون';

  @override
  String get changeColor => 'تغيير اللون';

  @override
  String get selectColor => 'اختر اللون';

  @override
  String get none => 'بدون';

  @override
  String get protanopia => 'عمى الأحمر';

  @override
  String get deuteranopia => 'عمى الأخضر';

  @override
  String get tritanopia => 'عمى الأزرق';

  @override
  String get achromatopsia => 'انعدام رؤية الألوان';

  @override
  String get achromatomaly => 'ضعف رؤية الألوان';

  @override
  String get tritanomaly => 'ضعف الأزرق';

  @override
  String get deuteranomaly => 'ضعف الأخضر';

  @override
  String get protanomaly => 'ضعف الأحمر';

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
      'تعذّر الوصول إلى إعدادات الإشعارات. سنحاول مجددًا في المرة القادمة التي تفتح فيها هذه الشاشة.';

  @override
  String get peakTime => 'ساعة الذروة';

  @override
  String get detailPeakTime => 'السعر أعلى من المتوسط.';

  @override
  String get gdpr => 'اللائحة العامة لحماية البيانات';

  @override
  String get dataCollection => 'جمع البيانات واستخدامها';

  @override
  String get accept => 'موافق';

  @override
  String get decline => 'رفض';

  @override
  String get update => 'تحديث';

  @override
  String get dayPrices => 'أسعار اليوم';

  @override
  String get chronologicalPrice => 'السعر بحسب الساعة';

  @override
  String get history => 'السجل';

  @override
  String get historySubtitle =>
      'تصفّح الأيام السابقة. اضغط على يوم لعرض التفاصيل كاملة.';

  @override
  String get monthAverage => 'متوسط الشهر';

  @override
  String get cheapestDay => 'أرخص يوم';

  @override
  String get dearestDay => 'أغلى يوم';

  @override
  String get noHistoryForMonth => 'لا توجد أسعار منشورة لهذا الشهر.';

  @override
  String get previousMonth => 'الشهر السابق';

  @override
  String get nextMonth => 'الشهر التالي';

  @override
  String get todayBadge => 'اليوم';

  @override
  String get cheaperLegend => 'أرخص';

  @override
  String get dearerLegend => 'أغلى';

  @override
  String get bestHours => 'أفضل الساعات';

  @override
  String get bestHoursSubtitle => 'أرخص وقت لتشغيله';

  @override
  String get compareSources => 'مقارنة';

  @override
  String get compareSourcesSubtitle => 'التعرفة المنظّمة مقابل سوق الجملة';

  @override
  String get washingMachine => 'غسالة الملابس';

  @override
  String get dishwasher => 'غسالة الصحون';

  @override
  String get tumbleDryer => 'مجفف الملابس';

  @override
  String get waterHeater => 'سخان المياه';

  @override
  String get electricCar => 'سيارة كهربائية';

  @override
  String recommendedSlot(String start) {
    return 'ابدأ في $start';
  }

  @override
  String slotRange(String start, String end) {
    return 'من $start إلى $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours ساعة';
  }

  @override
  String estimatedCost(String cost) {
    return 'نحو $cost يورو';
  }

  @override
  String assumesPower(String watts) {
    return 'تقدير، بافتراض نحو $watts واط';
  }

  @override
  String savingVersusWorst(String amount) {
    return 'يوفّر نحو $amount يورو مقارنة بأغلى فترة';
  }

  @override
  String get otherGoodSlots => 'فترات جيدة أخرى';

  @override
  String get tomorrowBadge => 'غدًا';

  @override
  String get paidToUse => 'ينزل السعر تحت الصفر في هذه الفترة';

  @override
  String get noWindowAvailable =>
      'لم تعد هناك ساعات منشورة كافية اليوم لهذا البرنامج. جرّب دورة أقصر، أو عُد عند صدور أسعار الغد.';

  @override
  String get noPricesYet => 'لا توجد أسعار محفوظة بعد. أعد الاتصال ثم حدّث.';

  @override
  String get averagePriceLabel => 'المتوسط';

  @override
  String get cheapestLabel => 'الأرخص';

  @override
  String get dearestLabel => 'الأغلى';

  @override
  String intervalsPublished(int count) {
    return '$count فترة';
  }

  @override
  String get regulatedTariff => 'منظّمة';

  @override
  String get wholesaleMarket => 'الجملة';

  @override
  String get defaultSourceBadge => 'الافتراضي';

  @override
  String get noDataPublished => 'لا يوجد شيء منشور لهذا اليوم';

  @override
  String get compareExplainer =>
      'التعرفة المنظّمة (PVPC) هي ما تدفعه معظم المنازل. أما سوق الجملة فهو ما يتقاضاه المنتجون: يتحرك أكثر وقد ينزل تحت الصفر عندما يرتفع إنتاج الطاقة الشمسية.';

  @override
  String get retry => 'حاول مجددًا';

  @override
  String get badRequest => 'الطلب غير صالح.';

  @override
  String get somethingWentWrong => 'تعذّر الوصول إلى خدمة الأسعار.';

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
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get system => 'النظام';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      'يجعل الأشرطة ضبابية بحيث يظهر ما خلفها. يعود صلبًا مع تقليل الشفافية أو زيادة التباين.';

  @override
  String get bandCheap => 'منخفض';

  @override
  String get bandAverage => 'متوسط';

  @override
  String get bandAbove => 'مرتفع';

  @override
  String get bandTop => 'ذروة';

  @override
  String get widgetNoData => 'لا أسعار بعد';

  @override
  String get sectionAppearance => 'المظهر';

  @override
  String get sectionNotifications => 'الإشعارات';

  @override
  String get sectionPrivacy => 'الخصوصية';

  @override
  String get sectionAbout => 'حول';

  @override
  String get nowLabel => 'الآن';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get privacyPolicyUnavailable =>
      'تعذّر تحميل سياسة الخصوصية. تحقّق من الاتصال ثم حاول مجددًا.';

  @override
  String get analyticsTitle => 'هل تساعدنا في تحسين PowerBill؟';

  @override
  String get analyticsNoAccounts =>
      '‏PowerBill بلا حسابات. لا نجمع أبدًا اسمك أو بريدك الإلكتروني أو موقعك.';

  @override
  String get analyticsWhat =>
      'إذا سمحت بذلك، فإننا نحصي الشاشات التي تُفتح وعدد مرات فتحها، مرتبطة بمعرّف عشوائي لهذا التثبيت، ولا ترتبط بك أبدًا.';

  @override
  String get analyticsCrashes =>
      'إذا سمحت بذلك، يرسل التطبيق عند تعطله تقريرًا يتضمن إصدار التطبيق واللغة وسلسلة الأسعار حتى نتمكن من إصلاحه.';

  @override
  String get analyticsWhy =>
      'هذا يوضح لنا أي أجزاء التطبيق تستحق التحسين. لا شيء مما تفعله هنا يُشارك أو يُباع، ويمكنك تغيير رأيك في الإعدادات في أي وقت.';

  @override
  String get analyticsAllow => 'أسمح';

  @override
  String get analyticsDecline => 'لا، شكرًا';

  @override
  String get termsOfService => 'شروط الخدمة';

  @override
  String get addWidget => 'أداة الشاشة الرئيسية';

  @override
  String get addWidgetAction => 'إضافة';

  @override
  String get addWidgetIosSteps =>
      'لا يسمح iOS للتطبيق بإضافة أداته بنفسه. اضغط مطولًا على الشاشة الرئيسية، ثم اضغط تحرير، ثم إضافة أداة، واختر PowerBill.';

  @override
  String get gotIt => 'فهمت';

  @override
  String get sectionSupport => 'الدعم';

  @override
  String get rateApp => 'قيّم PowerBill';

  @override
  String get reportProblem => 'الإبلاغ عن مشكلة';

  @override
  String get reportEmailSubject => 'PowerBill: بلاغ عن مشكلة';

  @override
  String get reportEmailBody =>
      'صف ما حدث، وما الذي كنت تتوقعه بدلًا منه.\n\n---\nالأسطر أدناه تساعد على تحديد الإصدار. من فضلك أبقِها كما هي.\n';

  @override
  String get reportEmailUnavailable =>
      'لا يوجد تطبيق بريد مُعد على هذا الجهاز.';

  @override
  String get discoverTitle => 'ماذا يفعل PowerBill';

  @override
  String get discoverSubtitle => 'كل ما يستطيع التطبيق فعله، في مكان واحد.';

  @override
  String get discoverEntry => 'الميزات';

  @override
  String get discoverNowDetail =>
      'السعر في هذه اللحظة، وهل هو منخفض أم متوسط أم مرتفع بالنسبة لليوم.';

  @override
  String get discoverForecastDetail =>
      'كل ساعة من اليوم في رسم بياني، مع القائمة الكاملة أسفله.';

  @override
  String get discoverBestHoursDetail =>
      'أرخص فترة لتشغيل الغسالة أو غسالة الصحون أو المجفف، وكم توفّر.';

  @override
  String get discoverCompareDetail =>
      'التعرفة المنظّمة مقابل سوق الجملة، جنبًا إلى جنب.';

  @override
  String get discoverHistoryDetail =>
      'الأيام والأشهر السابقة، لترى موقع اليوم منها.';

  @override
  String get discoverNotificationsDetail =>
      'تنبيهات عند بدء أرخص ساعة، وعند بدء أفضل فترة لدورة طويلة، وقبل ارتفاع السعر بشدة.';

  @override
  String get discoverWidgetDetail =>
      'سعر اليوم على شاشتك الرئيسية، دون فتح التطبيق.';

  @override
  String get discoverColorVisionDetail =>
      'يعيد تلوين مستويات السعر لثمانية أنواع من رؤية الألوان، ولا يترك اللون وحده يحمل المعنى أبدًا.';

  @override
  String get discoverGlassDetail =>
      'أشرطة ضبابية تُظهر الأسعار من خلفها، على iOS.';

  @override
  String get discoverHapticsDetail =>
      'اضغط مطولًا على السعر لتشعر بمستوى اليوم مطروقًا بشيفرة مورس.';

  @override
  String get bandHapticHint => 'اضغط مطولًا لتشعر بالمستوى';

  @override
  String bandHapticMorse(String band, String morse) {
    return '‏$band هو $morse بشيفرة مورس';
  }

  @override
  String get bandCheapLetter => 'C';

  @override
  String get bandAverageLetter => 'A';

  @override
  String get bandAboveLetter => 'H';

  @override
  String a11yPriceNow(String price, String band) {
    return 'السعر الحالي $price، $band لليوم';
  }

  @override
  String get a11yBandCheap => 'منخفض';

  @override
  String get a11yBandAverage => 'متوسط';

  @override
  String get a11yBandAbove => 'أعلى من المتوسط';

  @override
  String get a11yChart =>
      'رسم بياني لأسعار اليوم ساعة بساعة. مرّر في القائمة أدناه لكل ساعة.';

  @override
  String get a11yRefresh => 'إعادة تحميل أسعار اليوم';

  @override
  String get bandHapticTitle => 'اشعر بالسعر';

  @override
  String get bandTopLetter => 'T';

  @override
  String get a11yBandTop => 'الأغلى في اليوم';

  @override
  String get romania => 'رومانيا';

  @override
  String get saudiArabia => 'السعودية';

  @override
  String costRenderedWithTax(String price) {
    return '$price (شامل الضريبة)';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price (بدون ضريبة)';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit (شامل الضريبة)';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit (بدون ضريبة)';
  }

  @override
  String a11yDayRange(String low, String high) {
    return 'اليوم من $low إلى $high';
  }

  @override
  String nowWithPeriod(String period) {
    return 'الآن، $period';
  }

  @override
  String get pricesExcludeTax => 'الأسعار المعروضة بدون ضريبة.';

  @override
  String get hapticTitle => 'هل تريد الشعور بالسعر؟';

  @override
  String get hapticWhat =>
      'اضغط مطولًا على السعر في الشاشة الرئيسية وسيطرق PowerBill مستوى اليوم بشيفرة مورس: حرف واحد، في أقل من ثانية.';

  @override
  String get hapticWhy =>
      'المستوى تحمله عادةً ألوان وكلمة وشريط، وكلها تحتاج النظر. هذه المعلومة نفسها عبر اللمس، يمكنك التحقق منها وأنت خارج من الباب.';

  @override
  String get hapticEnable => 'تفعيل';

  @override
  String get hapticSkip => 'ليس الآن';

  @override
  String get hapticSetting => 'تنبيه لمسي للسعر';

  @override
  String get alertCheapestHourTitle => 'أرخص ساعة';

  @override
  String get alertCheapestHourBody => 'تبدأ الآن أرخص ساعة في اليوم.';

  @override
  String get alertCheapestWindowTitle => 'أفضل فترة';

  @override
  String get alertCheapestWindowBody =>
      'تبدأ الآن أفضل فترة لتشغيل الغسالة أو المجفف.';

  @override
  String get alertPriceSpikeTitle => 'السعر سيرتفع';

  @override
  String get alertPriceSpikeBody => 'يرتفع السعر بشدة في الساعة القادمة.';

  @override
  String get alertBelowThresholdTitle => 'أقل من السعر الذي حددته';

  @override
  String get alertBelowThresholdBody => 'انخفض السعر إلى المبلغ الذي حددته.';

  @override
  String get alertThresholdDecrease => 'خفض السعر';

  @override
  String get alertThresholdIncrease => 'رفع السعر';

  @override
  String get applianceAdd => 'إضافة';

  @override
  String get applianceNewTitle => 'إضافة جهاز';

  @override
  String get applianceNameLabel => 'الاسم';

  @override
  String get applianceWattsLabel => 'واط';

  @override
  String applianceWattsRange(String min, String max) {
    return 'من $min إلى $max واط';
  }

  @override
  String get applianceRunLabel => 'مدة التشغيل';

  @override
  String get applianceSave => 'حفظ';

  @override
  String get widgetCheapestToday => 'الأرخص اليوم';

  @override
  String get countdownStart => 'تتبع على شاشة القفل';

  @override
  String get countdownStop => 'إيقاف التتبع';

  @override
  String get countdownWaiting => 'ساعات رخيصة قادمة';

  @override
  String get countdownRunning => 'ساعات رخيصة الآن';

  @override
  String get ranIt => 'شغّلته';

  @override
  String get ranItDone => 'تم التسجيل';

  @override
  String get thisMonthTitle => 'هذا الشهر';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تشغيل',
      many: '$count تشغيلاً',
      few: '$count تشغيلات',
      two: 'تشغيلان',
      one: 'تشغيل واحد',
      zero: 'لا تشغيلات',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return 'كلفت $cost يورو';
  }

  @override
  String thisMonthSaved(String saved) {
    return '$saved يورو أقل من أغلى الساعات';
  }

  @override
  String get thisMonthBasis => 'مقارنة بأغلى فترة بالمدة نفسها، كل يوم';

  @override
  String get yourTariffTitle => 'تعرفتك';

  @override
  String get yourTariffInvite => 'أخبرنا بما تدفعه وسنقارنه بسعر PVPC.';

  @override
  String get yourTariffNotEnough => 'لا توجد أيام كافية للمقارنة بعد.';

  @override
  String get yourTariffAdd => 'إضافة تعرفتي';

  @override
  String get yourTariffEdit => 'تعديل';

  @override
  String yourTariffDearer(String gap) {
    return 'تعرفتك أغلى بـ $gap يورو/كيلوواط ساعة';
  }

  @override
  String yourTariffCheaper(String gap) {
    return 'تعرفتك أرخص بـ $gap يورو/كيلوواط ساعة';
  }

  @override
  String get yourTariffLevel => 'الاثنتان متعادلتان';

  @override
  String yourTariffAverages(String mine, String market) {
    return 'تعرفتك $mine، PVPC $market، لكل كيلوواط ساعة قبل الضريبة';
  }

  @override
  String yourTariffBasis(String days) {
    return 'على مدى $days يومًا، بافتراض الاستهلاك نفسه كل ساعة';
  }

  @override
  String get yourTariffSheetTitle => 'ما تدفعه';

  @override
  String get yourTariffBanded => 'ثلاثة أسعار حسب الفترة';

  @override
  String get yourTariffBandedHint => 'لعقد 2.0TD';

  @override
  String get yourTariffFlat => 'السعر لكل كيلوواط ساعة';

  @override
  String get yourTariffPunta => 'الذروة (punta)';

  @override
  String get yourTariffLlano => 'المتوسطة (llano)';

  @override
  String get yourTariffValle => 'المنخفضة (valle)';

  @override
  String get yourTariffBeforeTax => 'قبل الضريبة';

  @override
  String get yourTariffForget => 'نسيان تعرفتي';

  @override
  String get chargeTitle => 'شحن السيارة';

  @override
  String get chargeOpen => 'خطط لعملية شحن';

  @override
  String get chargeSubtitle =>
      'أرخص الساعات قبل الموعد الذي حددته، حتى لو لم تكن متتالية.';

  @override
  String get chargeTarget => 'الطاقة المطلوبة (كيلوواط ساعة)';

  @override
  String get chargePower => 'قدرة الشاحن (كيلوواط)';

  @override
  String get chargeReadyBy => 'جاهز عند';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes دقيقة';
  }

  @override
  String chargeDelivers(String energy) {
    return 'يوفر $energy كيلوواط ساعة';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '$price $unit في المتوسط';
  }

  @override
  String chargeShort(String energy) {
    return 'ينقص $energy كيلوواط ساعة حتى ذلك الحين';
  }

  @override
  String get sectionPrices => 'الأسعار';

  @override
  String get seriesLabel => 'سلسلة PVPC';

  @override
  String get seriesMainland => 'شبه الجزيرة وجزر الكناري والبليار';

  @override
  String get seriesMainlandHint => 'سعر منشور واحد للثلاثة';

  @override
  String get seriesCeutaHint => 'له سعره المنشور الخاص';

  @override
  String get generationTitle => 'الشبكة اليوم';

  @override
  String generationRenewable(String share) {
    return '$share متجددة';
  }

  @override
  String generationCarbon(String grams) {
    return '$grams لكل كيلوواط ساعة';
  }

  @override
  String get generationDaily => 'لليوم كله. لا تُنشر بيانات بالساعة.';

  @override
  String get sharePlan => 'مشاركة الخطة';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance: من $from إلى $to، حوالي $cost يورو';
  }

  @override
  String get alertTomorrowSwitch => 'أرخص ساعة غدًا';

  @override
  String get alertTomorrowHint => 'مساء يوم نشر الأسعار';

  @override
  String get digestTitle => 'أسبوعك';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تشغيل، $cost يورو.',
      many: '$count تشغيلاً، $cost يورو.',
      few: '$count تشغيلات، $cost يورو.',
      two: 'تشغيلان، $cost يورو.',
      one: 'تشغيل واحد، $cost يورو.',
      zero: 'لا تشغيلات، $cost يورو.',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '$days أيام متتالية.';
  }

  @override
  String get digestSwitch => 'الملخص الأسبوعي';

  @override
  String get digestHint => 'مساء الأحد، ما الذي شغّلته';

  @override
  String get updateTitle => 'تتوفر نسخة جديدة';

  @override
  String get updateBody =>
      'هذه النسخة لم تعد الأحدث. التحديث يجلب أحدث الإصلاحات والتحسينات.';

  @override
  String updateVersion(String version) {
    return 'النسخة $version';
  }

  @override
  String get updateNow => 'تحديث';

  @override
  String get updateLater => 'لاحقًا';

  @override
  String get tomorrowAverageLabel => 'غدًا، في المتوسط';

  @override
  String tomorrowPendingValue(String time) {
    return 'بعد $time';
  }

  @override
  String get tomorrowPendingDetail => 'عند نشر أسعار اليوم التالي';

  @override
  String tomorrowBelow(String percent) {
    return 'أرخص من اليوم بنسبة $percent٪';
  }

  @override
  String tomorrowAbove(String percent) {
    return 'أغلى من اليوم بنسبة $percent٪';
  }

  @override
  String get tomorrowLevel => 'مثل اليوم تقريبًا';

  @override
  String tomorrowCheapestAt(String period) {
    return 'الأرخص: $period';
  }

  @override
  String get windowCostLabel => 'التكلفة تقريبًا';

  @override
  String get windowSavingLabel => 'توفير تقريبًا';

  @override
  String get windowSavingDetail => 'مقارنة بأغلى فترة';

  @override
  String get quietHoursTitle => 'ساعات الهدوء';

  @override
  String get quietHoursHint => 'تصل التنبيهات دون صوت أو اهتزاز';

  @override
  String get quietHoursFrom => 'من';

  @override
  String get quietHoursUntil => 'حتى';

  @override
  String get notificationShow => 'عرض';

  @override
  String startNowUntil(String end) {
    return 'ابدأ الآن، رخيص حتى $end';
  }

  @override
  String get cheapestStillToCome => 'الأرخص فيما تبقى';

  @override
  String get pricesIncludeTax => 'الأسعار المعروضة تشمل الضريبة.';

  @override
  String get compareTaxNote =>
      'أسعار التعرفة تشمل الضريبة، وسعر سوق الجملة بدون ضريبة.';

  @override
  String sameAsSourceToday(String source) {
    return 'نفس أسعار $source اليوم';
  }
}
