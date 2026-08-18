enum PreferencesEnum {
  language('language'),
  theme('theme'),
  font('font'),
  color('color'),
  dynamicNotification('dynamicNotification'),
  colorBlindness('colorBlindness'),
  liquidGlass('liquidGlass'),

  /// Whether the analytics question has been put to this install yet.
  /// Distinct from the answer: 'not asked' and 'said no' are different.
  analyticsAsked('analyticsAsked'),

  /// Whether the price band is also tapped out on the motor.
  hapticCues('hapticCues'),

  /// Whether the haptics question has been put yet — same split as
  /// [analyticsAsked], and for the same reason.
  hapticCuesAsked('hapticCuesAsked'),

  /// The answer to the analytics question, and the only record of it.
  ///
  /// Distinct from [analyticsAsked]: that says the question was put, this says
  /// what came back. Absent means no — an install that was never asked, or was
  /// asked before this was recorded, has given no agreement, and no agreement
  /// is not agreement.
  ///
  /// Firebase is written from this on every launch and never read back into
  /// it. Its own flags default to enabled, so reading them once reported
  /// consent from someone who had never been asked.
  analyticsAllowed('analyticsAllowed'),

  /// Whether to be told the cheapest hour of the day has started.
  ///
  /// These three replace the server's notification topics. Two of those never
  /// fired, and all three are computable from the day already in the cache, so
  /// they are scheduled on the device instead. Off unless asked for: an app
  /// that starts notifying on install is an app that gets muted.
  alertCheapestHour('alertCheapestHour'),

  /// Whether to be told the cheapest multi-hour block has started.
  alertCheapestWindow('alertCheapestWindow'),

  /// Whether to be warned that the price is about to climb sharply.
  alertPriceSpike('alertPriceSpike'),

  /// Whether to be told the price has reached a figure this person chose.
  /// The only one of the four no server could send.
  alertBelowThreshold('alertBelowThreshold'),

  /// That figure, as an exact decimal string including tax.
  ///
  /// A string rather than a double, like every price here: they run to several
  /// decimals and a binary float does not hold them. Taxed because that is the
  /// number shown largest on the dashboard.
  alertThresholdPrice('alertThresholdPrice'),

  /// The appliances somebody added, one JSON object each.
  ///
  /// Here rather than in the drift database, which is a cache the next fetch
  /// refills and which is dropped when the schema moves. These are the only
  /// thing in the app somebody typed.
  customAppliances('customAppliances'),

  /// The times somebody ran something when the app said to, newest first.
  ///
  /// Beside the appliances and for the same reason: a record of a decision
  /// rather than of a price, and a cache is the wrong place for one.
  applianceRuns('applianceRuns'),

  /// What somebody's own contract charges per kWh, as one JSON object.
  ///
  /// Absent for everybody who has not entered one, which is the state the
  /// comparison treats as "no answer to give" rather than as a free tariff.
  energyContract('energyContract'),

  /// Which PVPC series this install reads, by `PriceSeries` name.
  ///
  /// Absent means the peninsular one, which is what the server calls default
  /// and what all but two Spanish cities are on.
  priceSeries('priceSeries'),

  /// Whether to be told tomorrow's cheapest hour the evening it is published.
  ///
  /// Separate from the four day-of alerts, and booked under an id outside
  /// theirs, because it is about a day the scheduler is not planning.
  alertTomorrow('alertTomorrow'),

  /// Whether to get a Sunday evening summary of the week's runs.
  alertWeekly('alertWeekly'),

  /// The day the last summary went out, so a Sunday spent opening the app
  /// does not produce one notification per visit.
  weeklyDigestSent('weeklyDigestSent');

  const PreferencesEnum(this.cachedName);

  final String cachedName;
}
