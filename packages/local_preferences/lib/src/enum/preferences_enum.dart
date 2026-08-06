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
  analyticsAllowed('analyticsAllowed');

  const PreferencesEnum(this.cachedName);

  final String cachedName;
}
