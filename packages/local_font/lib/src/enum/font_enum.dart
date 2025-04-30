enum FontEnum {
  kansas('Kansas'),
  polar('Polar'),
  segoeUI('SegoeUI'),
  roboto('Roboto');

  const FontEnum(this.font);

  factory FontEnum.fromId(String id) => FontEnum.values.firstWhere(
    (element) => element.font == id,
    orElse: () => FontEnum.kansas,
  );

  final String font;

  static List<String> get fonts => <String>[
    kansas.font,
    polar.font,
    segoeUI.font,
    roboto.font,
  ];
}
