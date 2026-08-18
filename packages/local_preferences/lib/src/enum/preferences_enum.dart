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
  ///
  /// The only alert of the four that no server could send, because the number
  /// it watches for belongs to one install.
  alertBelowThreshold('alertBelowThreshold'),

  /// That figure, as an exact decimal string including tax.
  ///
  /// A string rather than a double, for the same reason prices are stored as
  /// strings: they run to several decimals and a binary float does not hold
  /// them exactly. Including tax because that is the number shown largest on
  /// the dashboard, so it is the one somebody has in mind when they choose a
  /// price to wait for.
  alertThresholdPrice('alertThresholdPrice'),

  /// The appliances somebody added, one JSON object each.
  ///
  /// Here rather than in the drift database, which is documented as a cache
  /// the next fetch refills and is dropped without ceremony when the schema
  /// moves. These are not prices; they are the only thing in the app somebody
  /// typed, and losing them to a cache eviction would be losing their work.
  customAppliances('customAppliances'),

  /// The times somebody ran something when the app said to, one JSON object
  /// each, newest first.
  ///
  /// Beside the appliances rather than in the drift database, and for the same
  /// reason: this is the only record in the app of a decision rather than of a
  /// price, and a cache that gets dropped when a schema moves is the wrong
  /// place to keep one.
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
  alertTomorrow('alertTomorrow');

  const PreferencesEnum(this.cachedName);

  final String cachedName;
}
