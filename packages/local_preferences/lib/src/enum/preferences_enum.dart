enum PreferencesEnum {
  language('language'),
  theme('theme'),
  font('font'),
  color('color'),
  dynamicNotification('dynamicNotification'),
  colorBlindness('colorBlindness');

  const PreferencesEnum(this.cachedName);

  final String cachedName;
}
