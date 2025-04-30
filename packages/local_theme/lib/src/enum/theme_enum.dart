enum ThemeEnum {
  light('light'),
  dark('dark'),
  system('system');

  const ThemeEnum(this.theme);

  factory ThemeEnum.fromId(String id) => ThemeEnum.values.firstWhere(
    (element) => element.theme == id,
    orElse: () => ThemeEnum.system,
  );

  final String theme;

  static List<String> get themes => [
    ThemeEnum.light.theme,
    ThemeEnum.dark.theme,
    ThemeEnum.system.theme,
  ];
}
