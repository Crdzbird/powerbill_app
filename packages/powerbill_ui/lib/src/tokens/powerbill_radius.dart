import 'package:flutter/widgets.dart';

/// The corner-radius scale.
///
/// Cards use [md] to [lg]; pills, chips and circular buttons use [full];
/// bottom sheets round their top corners only, via [sheetTop].
abstract final class PowerbillRadius {
  /// 8dp — inputs, small blocks.
  static const double sm = 8;

  /// 12dp — cards.
  static const double md = 12;

  /// 16dp — large cards, the month grid.
  static const double lg = 16;

  /// 24dp — sheets.
  static const double xl = 24;

  /// Fully rounded. Large enough to round any height the app uses.
  static const double full = 999;

  /// A bottom sheet's shape: [xl] on the top corners, square at the bottom
  /// where it meets the screen edge.
  static const BorderRadius sheetTop = BorderRadius.vertical(
    top: Radius.circular(xl),
  );
}
