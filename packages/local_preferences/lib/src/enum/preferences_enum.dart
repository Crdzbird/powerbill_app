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
  analyticsAsked('analyticsAsked');

  const PreferencesEnum(this.cachedName);

  final String cachedName;
}
