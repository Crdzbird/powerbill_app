import 'package:powerbill_ui/src/layout/powerbill_breakpoint.dart';

/// Spacing that changes with the width class.
///
/// Resolve once per layout pass and read the fields — the point is that no
/// widget hardcodes a device width to decide its own padding.
final class PowerbillLayout {
  const PowerbillLayout._({
    required this.margin,
    required this.gutter,
    required this.sectionGap,
    required this.cardPadding,
    required this.rowMinHeight,
    this.contentMaxWidth,
  });

  /// Tokens for [breakpoint].
  factory PowerbillLayout.of(PowerbillBreakpoint breakpoint) =>
      switch (breakpoint) {
        PowerbillBreakpoint.phoneCompact => const PowerbillLayout._(
          margin: 16,
          gutter: 12,
          sectionGap: 24,
          cardPadding: 16,
          rowMinHeight: 64,
        ),
        PowerbillBreakpoint.phoneMedium => const PowerbillLayout._(
          margin: 20,
          gutter: 16,
          sectionGap: 24,
          cardPadding: 16,
          rowMinHeight: 64,
        ),
        PowerbillBreakpoint.phoneLarge => const PowerbillLayout._(
          margin: 24,
          gutter: 16,
          sectionGap: 32,
          cardPadding: 20,
          rowMinHeight: 64,
        ),
        PowerbillBreakpoint.tablet => const PowerbillLayout._(
          margin: 24,
          gutter: 16,
          sectionGap: 32,
          cardPadding: 20,
          rowMinHeight: 64,
          contentMaxWidth: readableWidth,
        ),
        PowerbillBreakpoint.desktop => const PowerbillLayout._(
          margin: 32,
          gutter: 24,
          sectionGap: 40,
          cardPadding: 24,
          rowMinHeight: 56,
          contentMaxWidth: readableWidth,
        ),
      };

  /// Roughly the point past which a line of body text stops being comfortable
  /// to read. Wide enough for the history month grid's seven columns to stay
  /// square.
  static const double readableWidth = 720;

  /// Screen edge margin.
  final double margin;

  /// Gap between columns or cards sitting in a row.
  final double gutter;

  /// Vertical gap between sections.
  final double sectionGap;

  /// Inner padding of a card.
  final double cardPadding;

  /// Minimum height of a tappable list row. Never below 48 — that is the
  /// platform minimum touch target on both iOS and Android.
  final double rowMinHeight;

  /// Width past which content stops growing, or null to fill.
  final double? contentMaxWidth;
}
