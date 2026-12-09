enum FontEnum {
  kansas('Kansas'),
  polar('Polar'),
  selawik('Selawik'),
  roboto('Roboto');

  const FontEnum(this.font);

  /// The font stored as [id], or Kansas when there is none.
  ///
  /// `SegoeUI` is what the Selawik choice was stored as when it was Segoe UI,
  /// so a reader who picked it keeps the same look.
  factory FontEnum.fromId(String id) => FontEnum.values.firstWhere(
    (element) => element.font == (id == 'SegoeUI' ? selawik.font : id),
    orElse: () => FontEnum.kansas,
  );

  final String font;

  static List<String> get fonts => <String>[
    kansas.font,
    polar.font,
    selawik.font,
    roboto.font,
  ];
}
