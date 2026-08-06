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
  hapticCuesAsked('hapticCuesAsked');

  const PreferencesEnum(this.cachedName);

  final String cachedName;
}
