// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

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
    return '$cost $currency（含税）';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency（不含税）';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return '$fromString 至 $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => '设置';

  @override
  String get openSourceLicenses => '开源许可';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill。保留所有权利。';

  @override
  String get detailBrief =>
      'PowerBill 是一款管理和分析用电情况的强大工具。它详细呈现你的用电规律，帮助你做出明智的用电决定。';

  @override
  String get language => '语言';

  @override
  String get ukrainian => '乌克兰';

  @override
  String get polish => '波兰';

  @override
  String get unitedKingdom => '英国';

  @override
  String get valencian => '瓦伦西亚语';

  @override
  String get catalan => '加泰罗尼亚语';

  @override
  String get asturian => '阿斯图里亚斯语';

  @override
  String get basque => '巴斯克语';

  @override
  String get galician => '加利西亚语';

  @override
  String get usa => '美国';

  @override
  String get italy => '意大利';

  @override
  String get spain => '西班牙';

  @override
  String get germany => '德国';

  @override
  String get france => '法国';

  @override
  String get portugal => '葡萄牙';

  @override
  String get russia => '俄罗斯';

  @override
  String get japan => '日本';

  @override
  String get china => '中国';

  @override
  String get korea => '韩国';

  @override
  String get india => '印度';

  @override
  String get brazil => '巴西';

  @override
  String get mexico => '墨西哥';

  @override
  String get argentina => '阿根廷';

  @override
  String get chile => '智利';

  @override
  String get colombia => '哥伦比亚';

  @override
  String get peru => '秘鲁';

  @override
  String get venezuela => '委内瑞拉';

  @override
  String get ecuador => '厄瓜多尔';

  @override
  String get bolivia => '玻利维亚';

  @override
  String get paraguay => '巴拉圭';

  @override
  String get uruguay => '乌拉圭';

  @override
  String get costaRica => '哥斯达黎加';

  @override
  String get panama => '巴拿马';

  @override
  String get nicaragua => '尼加拉瓜';

  @override
  String get honduras => '洪都拉斯';

  @override
  String get elSalvador => '萨尔瓦多';

  @override
  String get guatemala => '危地马拉';

  @override
  String get belize => '伯利兹';

  @override
  String get cuba => '古巴';

  @override
  String get dominicanRepublic => '多米尼加';

  @override
  String get puertoRico => '波多黎各';

  @override
  String get haiti => '海地';

  @override
  String get jamaica => '牙买加';

  @override
  String get bahamas => '巴哈马';

  @override
  String get barbados => '巴巴多斯';

  @override
  String get trinidadAndTobago => '特立尼达和多巴哥';

  @override
  String get guyana => '圭亚那';

  @override
  String get suriname => '苏里南';

  @override
  String get sweden => '瑞典';

  @override
  String get norway => '挪威';

  @override
  String get denmark => '丹麦';

  @override
  String get finland => '芬兰';

  @override
  String get iceland => '冰岛';

  @override
  String get turkey => '土耳其';

  @override
  String get belgium => '比利时';

  @override
  String get switzerland => '瑞士';

  @override
  String get poland => '波兰';

  @override
  String get canada => '加拿大';

  @override
  String get thailand => '泰国';

  @override
  String get vietnam => '越南';

  @override
  String get southKorea => '韩国';

  @override
  String get taiwan => '中国台湾';

  @override
  String get indonesia => '印度尼西亚';

  @override
  String get netherlands => '荷兰';

  @override
  String get changeLanguage => '更改语言';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get theme => '主题';

  @override
  String get changeTheme => '更改主题';

  @override
  String get selectTheme => '选择主题';

  @override
  String get font => '字体';

  @override
  String get changeFont => '更改字体';

  @override
  String get selectFont => '选择字体';

  @override
  String get colorBlindness => '色觉';

  @override
  String get selectColorBlindness => '选择色盲模式';

  @override
  String get changeColorBlindness => '更改色盲模式';

  @override
  String get color => '颜色';

  @override
  String get changeColor => '更改颜色';

  @override
  String get selectColor => '选择颜色';

  @override
  String get none => '无';

  @override
  String get protanopia => '红色盲';

  @override
  String get deuteranopia => '绿色盲';

  @override
  String get tritanopia => '蓝色盲';

  @override
  String get achromatopsia => '全色盲';

  @override
  String get achromatomaly => '全色弱';

  @override
  String get tritanomaly => '蓝色弱';

  @override
  String get deuteranomaly => '绿色弱';

  @override
  String get protanomaly => '红色弱';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get notificationsUnavailable => '无法访问通知设置。下次打开此页面时会再次尝试。';

  @override
  String get peakTime => '高峰时段';

  @override
  String get detailPeakTime => '费用高于平均水平。';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => '数据收集与使用';

  @override
  String get accept => '接受';

  @override
  String get decline => '拒绝';

  @override
  String get update => '更新';

  @override
  String get dayPrices => '当天电价';

  @override
  String get chronologicalPrice => '按时间排列的电价';

  @override
  String get history => '历史';

  @override
  String get historySubtitle => '浏览过去的日子。轻点某天查看完整明细。';

  @override
  String get monthAverage => '月平均';

  @override
  String get cheapestDay => '最便宜的一天';

  @override
  String get dearestDay => '最贵的一天';

  @override
  String get noHistoryForMonth => '本月没有已发布的电价。';

  @override
  String get previousMonth => '上个月';

  @override
  String get nextMonth => '下个月';

  @override
  String get todayBadge => '今天';

  @override
  String get cheaperLegend => '较便宜';

  @override
  String get dearerLegend => '较贵';

  @override
  String get bestHours => '最佳时段';

  @override
  String get bestHoursSubtitle => '运行它最便宜的时间';

  @override
  String get compareSources => '比较';

  @override
  String get compareSourcesSubtitle => '管制电价与批发市场';

  @override
  String get washingMachine => '洗衣机';

  @override
  String get dishwasher => '洗碗机';

  @override
  String get tumbleDryer => '干衣机';

  @override
  String get waterHeater => '热水器';

  @override
  String get electricCar => '电动汽车';

  @override
  String recommendedSlot(String start) {
    return '$start 开始';
  }

  @override
  String slotRange(String start, String end) {
    return '$start 至 $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours 小时';
  }

  @override
  String estimatedCost(String cost) {
    return '约 €$cost';
  }

  @override
  String assumesPower(String watts) {
    return '估算值，按约 $watts W 计算';
  }

  @override
  String savingVersusWorst(String amount) {
    return '比最贵的时段约省 €$amount';
  }

  @override
  String get otherGoodSlots => '其他合适的时间';

  @override
  String get tomorrowBadge => '明天';

  @override
  String get paidToUse => '此时段电价为负';

  @override
  String get noWindowAvailable => '今天剩余的已发布时段不够运行这项负载。可以试试更短的负载，或等明天的电价发布后再来看。';

  @override
  String get noPricesYet => '尚无缓存的电价。请重新联网并刷新。';

  @override
  String get averagePriceLabel => '平均';

  @override
  String get cheapestLabel => '最便宜';

  @override
  String get dearestLabel => '最贵';

  @override
  String intervalsPublished(int count) {
    return '$count 个时段';
  }

  @override
  String get regulatedTariff => '管制电价';

  @override
  String get wholesaleMarket => '批发市场';

  @override
  String get defaultSourceBadge => '默认';

  @override
  String get noDataPublished => '这一天没有发布数据';

  @override
  String get compareExplainer =>
      '管制电价（PVPC）是大多数家庭支付的价格。批发市场是发电方获得的价格。它波动更大，在太阳能发电充足时可能跌到零以下。';

  @override
  String get retry => '重试';

  @override
  String get badRequest => '该请求无效。';

  @override
  String get somethingWentWrong => '无法连接电价服务。';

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
  String get light => '浅色';

  @override
  String get dark => '深色';

  @override
  String get system => '跟随系统';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      '让栏呈磨砂效果，透出后面的内容。开启“降低透明度”或“增强对比度”时会改回不透明。';

  @override
  String get bandCheap => '低';

  @override
  String get bandAverage => '中';

  @override
  String get bandAbove => '高';

  @override
  String get bandTop => '峰值';

  @override
  String get widgetNoData => '暂无电价';

  @override
  String get sectionAppearance => '外观';

  @override
  String get sectionNotifications => '通知';

  @override
  String get sectionPrivacy => '隐私';

  @override
  String get sectionAbout => '关于';

  @override
  String get nowLabel => '现在';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get privacyPolicyUnavailable => '无法加载隐私政策。请检查网络连接后重试。';

  @override
  String get analyticsTitle => '帮助改进 PowerBill？';

  @override
  String get analyticsNoAccounts => 'PowerBill 没有账户。我们从不收集你的姓名、电子邮件地址或位置。';

  @override
  String get analyticsWhat =>
      '如果你允许，我们会统计打开了哪些页面以及打开的频率，只关联到本次安装的随机标识，绝不关联到你本人。';

  @override
  String get analyticsCrashes => '如果你允许，应用崩溃时还会发送一份报告，包含应用版本、语言和电价序列，以便我们修复。';

  @override
  String get analyticsWhy =>
      '这能告诉我们应用的哪些部分值得改进。你在这里的任何操作都不会被分享或出售，你也可以随时在设置中改变主意。';

  @override
  String get analyticsAllow => '允许';

  @override
  String get analyticsDecline => '不用了';

  @override
  String get termsOfService => '服务条款';

  @override
  String get addWidget => '主屏幕小组件';

  @override
  String get addWidgetAction => '添加';

  @override
  String get addWidgetIosSteps =>
      'iOS 不允许应用自行添加小组件。请长按主屏幕，轻点“编辑”，再轻点“添加小组件”，然后选择 PowerBill。';

  @override
  String get gotIt => '知道了';

  @override
  String get sectionSupport => '支持';

  @override
  String get rateApp => '给 PowerBill 评分';

  @override
  String get reportProblem => '报告问题';

  @override
  String get reportEmailSubject => 'PowerBill：问题报告';

  @override
  String get reportEmailBody =>
      '请描述发生了什么，以及你原本期望的结果。\n\n---\n以下几行有助于识别版本，请保留。\n';

  @override
  String get reportEmailUnavailable => '此设备上没有设置电子邮件应用。';

  @override
  String get discoverTitle => 'PowerBill 能做什么';

  @override
  String get discoverSubtitle => '应用的全部功能，集中在一处。';

  @override
  String get discoverEntry => '功能';

  @override
  String get discoverNowDetail => '此刻的电价，以及它在今天算便宜、一般还是偏贵。';

  @override
  String get discoverForecastDetail => '用图表显示一天中的每个小时，下面附有完整列表。';

  @override
  String get discoverBestHoursDetail => '运行洗衣机、洗碗机或干衣机最便宜的时段，以及能省多少。';

  @override
  String get discoverCompareDetail => '管制电价与批发市场并排对比。';

  @override
  String get discoverHistoryDetail => '过去的日子和月份，让你看到今天处于什么水平。';

  @override
  String get discoverNotificationsDetail =>
      '在最便宜的小时开始时、长时间负载的最佳时段开始时，或电价大幅上涨之前收到提醒。';

  @override
  String get discoverWidgetDetail => '无需打开应用，在主屏幕上查看今天的电价。';

  @override
  String get discoverColorVisionDetail => '为八种色觉类型重新配置电价档位的颜色，且从不只靠颜色传达含义。';

  @override
  String get discoverGlassDetail => '在 iOS 上，磨砂栏让电价透出来。';

  @override
  String get discoverHapticsDetail => '按住电价，用摩尔斯电码感受今天的档位。';

  @override
  String get bandHapticHint => '按住感受档位';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band 的摩尔斯电码是 $morse';
  }

  @override
  String get bandCheapLetter => 'D';

  @override
  String get bandAverageLetter => 'Z';

  @override
  String get bandAboveLetter => 'G';

  @override
  String a11yPriceNow(String price, String band) {
    return '当前电价 $price，在今天属于$band';
  }

  @override
  String get a11yBandCheap => '便宜';

  @override
  String get a11yBandAverage => '一般';

  @override
  String get a11yBandAbove => '高于平均';

  @override
  String get a11yChart => '今天按小时的电价图表。滑动下方列表查看每个小时。';

  @override
  String get a11yRefresh => '重新加载今天的电价';

  @override
  String get bandHapticTitle => '感受电价';

  @override
  String get bandTopLetter => 'F';

  @override
  String get a11yBandTop => '全天最贵';

  @override
  String get romania => '罗马尼亚';

  @override
  String get saudiArabia => '沙特阿拉伯';

  @override
  String costRenderedWithTax(String price) {
    return '$price（含税）';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price（不含税）';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit（含税）';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit（不含税）';
  }

  @override
  String a11yDayRange(String low, String high) {
    return '今天的电价在 $low 到 $high 之间';
  }

  @override
  String nowWithPeriod(String period) {
    return '现在，$period';
  }

  @override
  String get pricesExcludeTax => '显示的电价不含税。';

  @override
  String get hapticTitle => '感受电价？';

  @override
  String get hapticWhat => '在主页按住电价，PowerBill 会用摩尔斯电码敲出今天的水平：只有一个短字母，不到一秒。';

  @override
  String get hapticWhy => '平时这个水平靠颜色、文字和进度条来表达，都需要用眼睛看。这是通过触觉传达的同一信息，出门时就能确认。';

  @override
  String get hapticEnable => '开启';

  @override
  String get hapticSkip => '以后再说';

  @override
  String get hapticSetting => '电价触感提示';

  @override
  String get alertCheapestHourTitle => '最便宜的小时';

  @override
  String get alertCheapestHourBody => '今天最便宜的小时现在开始。';

  @override
  String get alertCheapestWindowTitle => '最便宜的时段';

  @override
  String get alertCheapestWindowBody => '洗衣机或干衣机的最佳时段现在开始。';

  @override
  String get alertPriceSpikeTitle => '电价即将上涨';

  @override
  String get alertPriceSpikeBody => '电价将在下一小时大幅上涨。';

  @override
  String get alertBelowThresholdTitle => '低于你的价格';

  @override
  String get alertBelowThresholdBody => '电价已降到你设定的数值。';

  @override
  String get alertThresholdDecrease => '降低价格';

  @override
  String get alertThresholdIncrease => '提高价格';

  @override
  String get applianceAdd => '添加';

  @override
  String get applianceNewTitle => '添加电器';

  @override
  String get applianceNameLabel => '名称';

  @override
  String get applianceWattsLabel => '瓦数';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min 至 $max W';
  }

  @override
  String get applianceRunLabel => '运行时长';

  @override
  String get applianceSave => '保存';

  @override
  String get widgetCheapestToday => '今天最便宜';

  @override
  String get countdownStart => '在锁定屏幕上跟踪';

  @override
  String get countdownStop => '停止跟踪';

  @override
  String get countdownWaiting => '便宜时段即将到来';

  @override
  String get countdownRunning => '现在是便宜时段';

  @override
  String get ranIt => '已运行';

  @override
  String get ranItDone => '已记录';

  @override
  String get thisMonthTitle => '本月';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已记录 $count 次运行',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return '共计 €$cost';
  }

  @override
  String thisMonthSaved(String saved) {
    return '比最贵的时段少 €$saved';
  }

  @override
  String get thisMonthBasis => '与每天相同时长的最贵时段相比';

  @override
  String get yourTariffTitle => '你的电价';

  @override
  String get yourTariffInvite => '告诉应用你支付的电价，它会与 PVPC 进行比较。';

  @override
  String get yourTariffNotEnough => '缓存的天数还不够，无法比较。';

  @override
  String get yourTariffAdd => '添加我的电价';

  @override
  String get yourTariffEdit => '编辑';

  @override
  String yourTariffDearer(String gap) {
    return '你的电价每 kWh 贵 €$gap';
  }

  @override
  String yourTariffCheaper(String gap) {
    return '你的电价每 kWh 便宜 €$gap';
  }

  @override
  String get yourTariffLevel => '两者持平';

  @override
  String yourTariffAverages(String mine, String market) {
    return '你的 $mine，PVPC $market，每 kWh 税前';
  }

  @override
  String yourTariffBasis(String days) {
    return '基于 $days 天，假设每小时用电相同';
  }

  @override
  String get yourTariffSheetTitle => '你支付的电价';

  @override
  String get yourTariffBanded => '分时段三种价格';

  @override
  String get yourTariffBandedHint => '适用于 2.0TD 合同';

  @override
  String get yourTariffFlat => '每 kWh 价格';

  @override
  String get yourTariffPunta => '高峰（punta）';

  @override
  String get yourTariffLlano => '平段（llano）';

  @override
  String get yourTariffValle => '低谷（valle）';

  @override
  String get yourTariffBeforeTax => '税前';

  @override
  String get yourTariffForget => '删除我的电价';

  @override
  String get chargeTitle => '给汽车充电';

  @override
  String get chargeOpen => '规划充电';

  @override
  String get chargeSubtitle => '截止时间前最便宜的几个小时，即使它们不连续。';

  @override
  String get chargeTarget => '所需电量（kWh）';

  @override
  String get chargePower => '充电功率（kW）';

  @override
  String get chargeReadyBy => '完成时间';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes 分钟';
  }

  @override
  String chargeDelivers(String energy) {
    return '可充 $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '平均 $price $unit';
  }

  @override
  String chargeShort(String energy) {
    return '到时还差 $energy kWh';
  }

  @override
  String get sectionPrices => '电价';

  @override
  String get seriesLabel => 'PVPC 系列';

  @override
  String get seriesMainland => '半岛、加那利和巴利阿里';

  @override
  String get seriesMainlandHint => '三地共用一个发布价格';

  @override
  String get seriesCeutaHint => '有自己的发布价格';

  @override
  String get generationTitle => '今天的电网';

  @override
  String generationRenewable(String share) {
    return '可再生能源 $share';
  }

  @override
  String generationCarbon(String grams) {
    return '每 kWh $grams';
  }

  @override
  String get generationDaily => '全天数据。不发布逐小时数据。';

  @override
  String get sharePlan => '分享计划';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance：$from 至 $to，约 €$cost';
  }

  @override
  String get alertTomorrowSwitch => '明天最便宜的小时';

  @override
  String get alertTomorrowHint => '在次日电价发布的当晚提醒';

  @override
  String get digestTitle => '你的一周';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次运行，€$cost。',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '连续 $days 天。';
  }

  @override
  String get digestSwitch => '每周总结';

  @override
  String get digestHint => '周日晚上回顾你运行过的电器';

  @override
  String get updateTitle => '有新版本可用';

  @override
  String get updateBody => '当前版本已不是最新版。更新后可获得最新的修复和改进。';

  @override
  String updateVersion(String version) {
    return '版本 $version';
  }

  @override
  String get updateNow => '更新';

  @override
  String get updateLater => '以后';

  @override
  String get tomorrowAverageLabel => '明天平均';

  @override
  String tomorrowPendingValue(String time) {
    return '$time 之后';
  }

  @override
  String get tomorrowPendingDetail => '次日电价发布时';

  @override
  String tomorrowBelow(String percent) {
    return '比今天低 $percent%';
  }

  @override
  String tomorrowAbove(String percent) {
    return '比今天高 $percent%';
  }

  @override
  String get tomorrowLevel => '与今天差不多';

  @override
  String tomorrowCheapestAt(String period) {
    return '最便宜在 $period';
  }

  @override
  String get windowCostLabel => '费用约';

  @override
  String get windowSavingLabel => '约可节省';

  @override
  String get windowSavingDetail => '与最贵的时段相比';

  @override
  String get quietHoursTitle => '免打扰时段';

  @override
  String get quietHoursHint => '提醒照常送达，但不响铃也不振动';

  @override
  String get quietHoursFrom => '开始';

  @override
  String get quietHoursUntil => '结束';

  @override
  String get notificationShow => '查看';

  @override
  String startNowUntil(String end) {
    return '现在开始，$end 前都便宜';
  }

  @override
  String get cheapestStillToCome => '接下来最便宜';

  @override
  String get pricesIncludeTax => '显示的电价含税。';

  @override
  String get compareTaxNote => '管制电价含税，批发市场价格不含税。';

  @override
  String sameAsSourceToday(String source) {
    return '今天与 $source 价格相同';
  }
}

/// The translations for Chinese, as used in China (`zh_CN`).
class AppLocalizationsZhCn extends AppLocalizationsZh {
  AppLocalizationsZhCn() : super('zh_CN');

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
    return '$cost $currency（含税）';
  }

  @override
  String costWithTaxExempt(String cost, String currency) {
    return '$cost $currency（不含税）';
  }

  @override
  String from(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat.jm(localeName);
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat.jm(localeName);
    final String toString = toDateFormat.format(to);

    return '$fromString 至 $toString';
  }

  @override
  String zero(String currency) {
    return '0.0000 $currency';
  }

  @override
  String get settings => '设置';

  @override
  String get openSourceLicenses => '开源许可';

  @override
  String appNameAndVersion(String version) {
    return 'PowerBill v$version';
  }

  @override
  String get authors => '© 2025 PowerBill。保留所有权利。';

  @override
  String get detailBrief =>
      'PowerBill 是一款管理和分析用电情况的强大工具。它详细呈现你的用电规律，帮助你做出明智的用电决定。';

  @override
  String get language => '语言';

  @override
  String get ukrainian => '乌克兰';

  @override
  String get polish => '波兰';

  @override
  String get unitedKingdom => '英国';

  @override
  String get valencian => '瓦伦西亚语';

  @override
  String get catalan => '加泰罗尼亚语';

  @override
  String get asturian => '阿斯图里亚斯语';

  @override
  String get basque => '巴斯克语';

  @override
  String get galician => '加利西亚语';

  @override
  String get usa => '美国';

  @override
  String get italy => '意大利';

  @override
  String get spain => '西班牙';

  @override
  String get germany => '德国';

  @override
  String get france => '法国';

  @override
  String get portugal => '葡萄牙';

  @override
  String get russia => '俄罗斯';

  @override
  String get japan => '日本';

  @override
  String get china => '中国';

  @override
  String get korea => '韩国';

  @override
  String get india => '印度';

  @override
  String get brazil => '巴西';

  @override
  String get mexico => '墨西哥';

  @override
  String get argentina => '阿根廷';

  @override
  String get chile => '智利';

  @override
  String get colombia => '哥伦比亚';

  @override
  String get peru => '秘鲁';

  @override
  String get venezuela => '委内瑞拉';

  @override
  String get ecuador => '厄瓜多尔';

  @override
  String get bolivia => '玻利维亚';

  @override
  String get paraguay => '巴拉圭';

  @override
  String get uruguay => '乌拉圭';

  @override
  String get costaRica => '哥斯达黎加';

  @override
  String get panama => '巴拿马';

  @override
  String get nicaragua => '尼加拉瓜';

  @override
  String get honduras => '洪都拉斯';

  @override
  String get elSalvador => '萨尔瓦多';

  @override
  String get guatemala => '危地马拉';

  @override
  String get belize => '伯利兹';

  @override
  String get cuba => '古巴';

  @override
  String get dominicanRepublic => '多米尼加';

  @override
  String get puertoRico => '波多黎各';

  @override
  String get haiti => '海地';

  @override
  String get jamaica => '牙买加';

  @override
  String get bahamas => '巴哈马';

  @override
  String get barbados => '巴巴多斯';

  @override
  String get trinidadAndTobago => '特立尼达和多巴哥';

  @override
  String get guyana => '圭亚那';

  @override
  String get suriname => '苏里南';

  @override
  String get sweden => '瑞典';

  @override
  String get norway => '挪威';

  @override
  String get denmark => '丹麦';

  @override
  String get finland => '芬兰';

  @override
  String get iceland => '冰岛';

  @override
  String get turkey => '土耳其';

  @override
  String get belgium => '比利时';

  @override
  String get switzerland => '瑞士';

  @override
  String get poland => '波兰';

  @override
  String get canada => '加拿大';

  @override
  String get thailand => '泰国';

  @override
  String get vietnam => '越南';

  @override
  String get southKorea => '韩国';

  @override
  String get taiwan => '中国台湾';

  @override
  String get indonesia => '印度尼西亚';

  @override
  String get netherlands => '荷兰';

  @override
  String get changeLanguage => '更改语言';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get theme => '主题';

  @override
  String get changeTheme => '更改主题';

  @override
  String get selectTheme => '选择主题';

  @override
  String get font => '字体';

  @override
  String get changeFont => '更改字体';

  @override
  String get selectFont => '选择字体';

  @override
  String get colorBlindness => '色觉';

  @override
  String get selectColorBlindness => '选择色盲模式';

  @override
  String get changeColorBlindness => '更改色盲模式';

  @override
  String get color => '颜色';

  @override
  String get changeColor => '更改颜色';

  @override
  String get selectColor => '选择颜色';

  @override
  String get none => '无';

  @override
  String get protanopia => '红色盲';

  @override
  String get deuteranopia => '绿色盲';

  @override
  String get tritanopia => '蓝色盲';

  @override
  String get achromatopsia => '全色盲';

  @override
  String get achromatomaly => '全色弱';

  @override
  String get tritanomaly => '蓝色弱';

  @override
  String get deuteranomaly => '绿色弱';

  @override
  String get protanomaly => '红色弱';

  @override
  String get kansas => 'Kansas';

  @override
  String get polar => 'Polar';

  @override
  String get segoeUI => 'Segoe UI';

  @override
  String get roboto => 'Roboto';

  @override
  String get notificationsUnavailable => '无法访问通知设置。下次打开此页面时会再次尝试。';

  @override
  String get peakTime => '高峰时段';

  @override
  String get detailPeakTime => '费用高于平均水平。';

  @override
  String get gdpr => 'GDPR';

  @override
  String get dataCollection => '数据收集与使用';

  @override
  String get accept => '接受';

  @override
  String get decline => '拒绝';

  @override
  String get update => '更新';

  @override
  String get dayPrices => '当天电价';

  @override
  String get chronologicalPrice => '按时间排列的电价';

  @override
  String get history => '历史';

  @override
  String get historySubtitle => '浏览过去的日子。轻点某天查看完整明细。';

  @override
  String get monthAverage => '月平均';

  @override
  String get cheapestDay => '最便宜的一天';

  @override
  String get dearestDay => '最贵的一天';

  @override
  String get noHistoryForMonth => '本月没有已发布的电价。';

  @override
  String get previousMonth => '上个月';

  @override
  String get nextMonth => '下个月';

  @override
  String get todayBadge => '今天';

  @override
  String get cheaperLegend => '较便宜';

  @override
  String get dearerLegend => '较贵';

  @override
  String get bestHours => '最佳时段';

  @override
  String get bestHoursSubtitle => '运行它最便宜的时间';

  @override
  String get compareSources => '比较';

  @override
  String get compareSourcesSubtitle => '管制电价与批发市场';

  @override
  String get washingMachine => '洗衣机';

  @override
  String get dishwasher => '洗碗机';

  @override
  String get tumbleDryer => '干衣机';

  @override
  String get waterHeater => '热水器';

  @override
  String get electricCar => '电动汽车';

  @override
  String recommendedSlot(String start) {
    return '$start 开始';
  }

  @override
  String slotRange(String start, String end) {
    return '$start 至 $end';
  }

  @override
  String durationHours(String hours) {
    return '$hours 小时';
  }

  @override
  String estimatedCost(String cost) {
    return '约 €$cost';
  }

  @override
  String assumesPower(String watts) {
    return '估算值，按约 $watts W 计算';
  }

  @override
  String savingVersusWorst(String amount) {
    return '比最贵的时段约省 €$amount';
  }

  @override
  String get otherGoodSlots => '其他合适的时间';

  @override
  String get tomorrowBadge => '明天';

  @override
  String get paidToUse => '此时段电价为负';

  @override
  String get noWindowAvailable => '今天剩余的已发布时段不够运行这项负载。可以试试更短的负载，或等明天的电价发布后再来看。';

  @override
  String get noPricesYet => '尚无缓存的电价。请重新联网并刷新。';

  @override
  String get averagePriceLabel => '平均';

  @override
  String get cheapestLabel => '最便宜';

  @override
  String get dearestLabel => '最贵';

  @override
  String intervalsPublished(int count) {
    return '$count 个时段';
  }

  @override
  String get regulatedTariff => '管制电价';

  @override
  String get wholesaleMarket => '批发市场';

  @override
  String get defaultSourceBadge => '默认';

  @override
  String get noDataPublished => '这一天没有发布数据';

  @override
  String get compareExplainer =>
      '管制电价（PVPC）是大多数家庭支付的价格。批发市场是发电方获得的价格。它波动更大，在太阳能发电充足时可能跌到零以下。';

  @override
  String get retry => '重试';

  @override
  String get badRequest => '该请求无效。';

  @override
  String get somethingWentWrong => '无法连接电价服务。';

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
  String get light => '浅色';

  @override
  String get dark => '深色';

  @override
  String get system => '跟随系统';

  @override
  String get liquidGlass => 'Liquid Glass';

  @override
  String get descriptionLiquidGlass =>
      '让栏呈磨砂效果，透出后面的内容。开启“降低透明度”或“增强对比度”时会改回不透明。';

  @override
  String get bandCheap => '低';

  @override
  String get bandAverage => '中';

  @override
  String get bandAbove => '高';

  @override
  String get bandTop => '峰值';

  @override
  String get widgetNoData => '暂无电价';

  @override
  String get sectionAppearance => '外观';

  @override
  String get sectionNotifications => '通知';

  @override
  String get sectionPrivacy => '隐私';

  @override
  String get sectionAbout => '关于';

  @override
  String get nowLabel => '现在';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get privacyPolicyUnavailable => '无法加载隐私政策。请检查网络连接后重试。';

  @override
  String get analyticsTitle => '帮助改进 PowerBill？';

  @override
  String get analyticsNoAccounts => 'PowerBill 没有账户。我们从不收集你的姓名、电子邮件地址或位置。';

  @override
  String get analyticsWhat =>
      '如果你允许，我们会统计打开了哪些页面以及打开的频率，只关联到本次安装的随机标识，绝不关联到你本人。';

  @override
  String get analyticsCrashes => '如果你允许，应用崩溃时还会发送一份报告，包含应用版本、语言和电价序列，以便我们修复。';

  @override
  String get analyticsWhy =>
      '这能告诉我们应用的哪些部分值得改进。你在这里的任何操作都不会被分享或出售，你也可以随时在设置中改变主意。';

  @override
  String get analyticsAllow => '允许';

  @override
  String get analyticsDecline => '不用了';

  @override
  String get termsOfService => '服务条款';

  @override
  String get addWidget => '主屏幕小组件';

  @override
  String get addWidgetAction => '添加';

  @override
  String get addWidgetIosSteps =>
      'iOS 不允许应用自行添加小组件。请长按主屏幕，轻点“编辑”，再轻点“添加小组件”，然后选择 PowerBill。';

  @override
  String get gotIt => '知道了';

  @override
  String get sectionSupport => '支持';

  @override
  String get rateApp => '给 PowerBill 评分';

  @override
  String get reportProblem => '报告问题';

  @override
  String get reportEmailSubject => 'PowerBill：问题报告';

  @override
  String get reportEmailBody =>
      '请描述发生了什么，以及你原本期望的结果。\n\n---\n以下几行有助于识别版本，请保留。\n';

  @override
  String get reportEmailUnavailable => '此设备上没有设置电子邮件应用。';

  @override
  String get discoverTitle => 'PowerBill 能做什么';

  @override
  String get discoverSubtitle => '应用的全部功能，集中在一处。';

  @override
  String get discoverEntry => '功能';

  @override
  String get discoverNowDetail => '此刻的电价，以及它在今天算便宜、一般还是偏贵。';

  @override
  String get discoverForecastDetail => '用图表显示一天中的每个小时，下面附有完整列表。';

  @override
  String get discoverBestHoursDetail => '运行洗衣机、洗碗机或干衣机最便宜的时段，以及能省多少。';

  @override
  String get discoverCompareDetail => '管制电价与批发市场并排对比。';

  @override
  String get discoverHistoryDetail => '过去的日子和月份，让你看到今天处于什么水平。';

  @override
  String get discoverNotificationsDetail =>
      '在最便宜的小时开始时、长时间负载的最佳时段开始时，或电价大幅上涨之前收到提醒。';

  @override
  String get discoverWidgetDetail => '无需打开应用，在主屏幕上查看今天的电价。';

  @override
  String get discoverColorVisionDetail => '为八种色觉类型重新配置电价档位的颜色，且从不只靠颜色传达含义。';

  @override
  String get discoverGlassDetail => '在 iOS 上，磨砂栏让电价透出来。';

  @override
  String get discoverHapticsDetail => '按住电价，用摩尔斯电码感受今天的档位。';

  @override
  String get bandHapticHint => '按住感受档位';

  @override
  String bandHapticMorse(String band, String morse) {
    return '$band 的摩尔斯电码是 $morse';
  }

  @override
  String get bandCheapLetter => 'D';

  @override
  String get bandAverageLetter => 'Z';

  @override
  String get bandAboveLetter => 'G';

  @override
  String a11yPriceNow(String price, String band) {
    return '当前电价 $price，在今天属于$band';
  }

  @override
  String get a11yBandCheap => '便宜';

  @override
  String get a11yBandAverage => '一般';

  @override
  String get a11yBandAbove => '高于平均';

  @override
  String get a11yChart => '今天按小时的电价图表。滑动下方列表查看每个小时。';

  @override
  String get a11yRefresh => '重新加载今天的电价';

  @override
  String get bandHapticTitle => '感受电价';

  @override
  String get bandTopLetter => 'F';

  @override
  String get a11yBandTop => '全天最贵';

  @override
  String get romania => '罗马尼亚';

  @override
  String get saudiArabia => '沙特阿拉伯';

  @override
  String costRenderedWithTax(String price) {
    return '$price（含税）';
  }

  @override
  String costRenderedNoTax(String price) {
    return '$price（不含税）';
  }

  @override
  String unitWithTax(String unit) {
    return '$unit（含税）';
  }

  @override
  String unitNoTax(String unit) {
    return '$unit（不含税）';
  }

  @override
  String a11yDayRange(String low, String high) {
    return '今天的电价在 $low 到 $high 之间';
  }

  @override
  String nowWithPeriod(String period) {
    return '现在，$period';
  }

  @override
  String get pricesExcludeTax => '显示的电价不含税。';

  @override
  String get hapticTitle => '感受电价？';

  @override
  String get hapticWhat => '在主页按住电价，PowerBill 会用摩尔斯电码敲出今天的水平：只有一个短字母，不到一秒。';

  @override
  String get hapticWhy => '平时这个水平靠颜色、文字和进度条来表达，都需要用眼睛看。这是通过触觉传达的同一信息，出门时就能确认。';

  @override
  String get hapticEnable => '开启';

  @override
  String get hapticSkip => '以后再说';

  @override
  String get hapticSetting => '电价触感提示';

  @override
  String get alertCheapestHourTitle => '最便宜的小时';

  @override
  String get alertCheapestHourBody => '今天最便宜的小时现在开始。';

  @override
  String get alertCheapestWindowTitle => '最便宜的时段';

  @override
  String get alertCheapestWindowBody => '洗衣机或干衣机的最佳时段现在开始。';

  @override
  String get alertPriceSpikeTitle => '电价即将上涨';

  @override
  String get alertPriceSpikeBody => '电价将在下一小时大幅上涨。';

  @override
  String get alertBelowThresholdTitle => '低于你的价格';

  @override
  String get alertBelowThresholdBody => '电价已降到你设定的数值。';

  @override
  String get alertThresholdDecrease => '降低价格';

  @override
  String get alertThresholdIncrease => '提高价格';

  @override
  String get applianceAdd => '添加';

  @override
  String get applianceNewTitle => '添加电器';

  @override
  String get applianceNameLabel => '名称';

  @override
  String get applianceWattsLabel => '瓦数';

  @override
  String applianceWattsRange(String min, String max) {
    return '$min 至 $max W';
  }

  @override
  String get applianceRunLabel => '运行时长';

  @override
  String get applianceSave => '保存';

  @override
  String get widgetCheapestToday => '今天最便宜';

  @override
  String get countdownStart => '在锁定屏幕上跟踪';

  @override
  String get countdownStop => '停止跟踪';

  @override
  String get countdownWaiting => '便宜时段即将到来';

  @override
  String get countdownRunning => '现在是便宜时段';

  @override
  String get ranIt => '已运行';

  @override
  String get ranItDone => '已记录';

  @override
  String get thisMonthTitle => '本月';

  @override
  String thisMonthRuns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已记录 $count 次运行',
    );
    return '$_temp0';
  }

  @override
  String thisMonthCost(String cost) {
    return '共计 €$cost';
  }

  @override
  String thisMonthSaved(String saved) {
    return '比最贵的时段少 €$saved';
  }

  @override
  String get thisMonthBasis => '与每天相同时长的最贵时段相比';

  @override
  String get yourTariffTitle => '你的电价';

  @override
  String get yourTariffInvite => '告诉应用你支付的电价，它会与 PVPC 进行比较。';

  @override
  String get yourTariffNotEnough => '缓存的天数还不够，无法比较。';

  @override
  String get yourTariffAdd => '添加我的电价';

  @override
  String get yourTariffEdit => '编辑';

  @override
  String yourTariffDearer(String gap) {
    return '你的电价每 kWh 贵 €$gap';
  }

  @override
  String yourTariffCheaper(String gap) {
    return '你的电价每 kWh 便宜 €$gap';
  }

  @override
  String get yourTariffLevel => '两者持平';

  @override
  String yourTariffAverages(String mine, String market) {
    return '你的 $mine，PVPC $market，每 kWh 税前';
  }

  @override
  String yourTariffBasis(String days) {
    return '基于 $days 天，假设每小时用电相同';
  }

  @override
  String get yourTariffSheetTitle => '你支付的电价';

  @override
  String get yourTariffBanded => '分时段三种价格';

  @override
  String get yourTariffBandedHint => '适用于 2.0TD 合同';

  @override
  String get yourTariffFlat => '每 kWh 价格';

  @override
  String get yourTariffPunta => '高峰（punta）';

  @override
  String get yourTariffLlano => '平段（llano）';

  @override
  String get yourTariffValle => '低谷（valle）';

  @override
  String get yourTariffBeforeTax => '税前';

  @override
  String get yourTariffForget => '删除我的电价';

  @override
  String get chargeTitle => '给汽车充电';

  @override
  String get chargeOpen => '规划充电';

  @override
  String get chargeSubtitle => '截止时间前最便宜的几个小时，即使它们不连续。';

  @override
  String get chargeTarget => '所需电量（kWh）';

  @override
  String get chargePower => '充电功率（kW）';

  @override
  String get chargeReadyBy => '完成时间';

  @override
  String chargeMinutes(String minutes) {
    return '$minutes 分钟';
  }

  @override
  String chargeDelivers(String energy) {
    return '可充 $energy kWh';
  }

  @override
  String chargeAverage(String price, String unit) {
    return '平均 $price $unit';
  }

  @override
  String chargeShort(String energy) {
    return '到时还差 $energy kWh';
  }

  @override
  String get sectionPrices => '电价';

  @override
  String get seriesLabel => 'PVPC 系列';

  @override
  String get seriesMainland => '半岛、加那利和巴利阿里';

  @override
  String get seriesMainlandHint => '三地共用一个发布价格';

  @override
  String get seriesCeutaHint => '有自己的发布价格';

  @override
  String get generationTitle => '今天的电网';

  @override
  String generationRenewable(String share) {
    return '可再生能源 $share';
  }

  @override
  String generationCarbon(String grams) {
    return '每 kWh $grams';
  }

  @override
  String get generationDaily => '全天数据。不发布逐小时数据。';

  @override
  String get sharePlan => '分享计划';

  @override
  String sharePlanBody(String appliance, String from, String to, String cost) {
    return '$appliance：$from 至 $to，约 €$cost';
  }

  @override
  String get alertTomorrowSwitch => '明天最便宜的小时';

  @override
  String get alertTomorrowHint => '在次日电价发布的当晚提醒';

  @override
  String get digestTitle => '你的一周';

  @override
  String digestBody(int count, String cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次运行，€$cost。',
    );
    return '$_temp0';
  }

  @override
  String digestStreak(String days) {
    return '连续 $days 天。';
  }

  @override
  String get digestSwitch => '每周总结';

  @override
  String get digestHint => '周日晚上回顾你运行过的电器';

  @override
  String get updateTitle => '有新版本可用';

  @override
  String get updateBody => '当前版本已不是最新版。更新后可获得最新的修复和改进。';

  @override
  String updateVersion(String version) {
    return '版本 $version';
  }

  @override
  String get updateNow => '更新';

  @override
  String get updateLater => '以后';

  @override
  String get tomorrowAverageLabel => '明天平均';

  @override
  String tomorrowPendingValue(String time) {
    return '$time 之后';
  }

  @override
  String get tomorrowPendingDetail => '次日电价发布时';

  @override
  String tomorrowBelow(String percent) {
    return '比今天低 $percent%';
  }

  @override
  String tomorrowAbove(String percent) {
    return '比今天高 $percent%';
  }

  @override
  String get tomorrowLevel => '与今天差不多';

  @override
  String tomorrowCheapestAt(String period) {
    return '最便宜在 $period';
  }

  @override
  String get windowCostLabel => '费用约';

  @override
  String get windowSavingLabel => '约可节省';

  @override
  String get windowSavingDetail => '与最贵的时段相比';

  @override
  String get quietHoursTitle => '免打扰时段';

  @override
  String get quietHoursHint => '提醒照常送达，但不响铃也不振动';

  @override
  String get quietHoursFrom => '开始';

  @override
  String get quietHoursUntil => '结束';

  @override
  String get notificationShow => '查看';

  @override
  String startNowUntil(String end) {
    return '现在开始，$end 前都便宜';
  }

  @override
  String get cheapestStillToCome => '接下来最便宜';

  @override
  String get pricesIncludeTax => '显示的电价含税。';

  @override
  String get compareTaxNote => '管制电价含税，批发市场价格不含税。';

  @override
  String sameAsSourceToday(String source) {
    return '今天与 $source 价格相同';
  }
}
