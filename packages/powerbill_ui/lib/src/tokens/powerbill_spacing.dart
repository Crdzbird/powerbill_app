/// The spacing scale. Every gap in the app is one of these.
///
/// The name is the multiplier of the 4dp base unit, not the value, so
/// `space4` is 16dp. Reading a literal `16` at a call site tells you nothing
/// about whether it was chosen or typed; reading `space4` says it is on the
/// scale.
abstract final class PowerbillSpacing {
  /// 4dp — hairline gaps, icon-to-label.
  static const double space1 = 4;

  /// 8dp — inside a chip or a dense row.
  static const double space2 = 8;

  /// 12dp — between related lines of text.
  static const double space3 = 12;

  /// 16dp — the default gap, and the compact screen margin.
  static const double space4 = 16;

  /// 20dp — the baseline screen margin.
  static const double space5 = 20;

  /// 24dp — between cards.
  static const double space6 = 24;

  /// 32dp — between sections.
  static const double space8 = 32;

  /// 40dp.
  static const double space10 = 40;

  /// 48dp — the minimum touch target, and the gap above a screen's footer.
  static const double space12 = 48;

  /// 64dp — empty-state breathing room.
  static const double space16 = 64;
}
