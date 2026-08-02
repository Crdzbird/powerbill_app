import 'package:flutter/animation.dart';

/// Durations and curves for animation.
///
/// Every animation should answer one of three questions: where did this go,
/// what changed, or what is this. One that answers none of them is decoration,
/// and decoration on a screen people check while doing something else is
/// noise.
///
/// Under `MediaQuery.disableAnimationsOf`, replace movement and scale with
/// opacity alone, capped at [reducedMotionMax].
abstract final class PowerbillMotion {
  /// Entrances and sheets: decelerates without overshooting.
  static const Curve easeSoft = Cubic(0.16, 1, 0.3, 1);

  /// Functional movement — something moving from A to B.
  static const Curve easeStandard = Cubic(0.2, 0, 0, 1);

  /// Taps and toggles.
  static const Duration fast = Duration(milliseconds: 150);

  /// Navigation and sheets.
  static const Duration base = Duration(milliseconds: 240);

  /// Entrances.
  static const Duration slow = Duration(milliseconds: 360);

  /// The cap for an opacity-only fallback under reduced motion.
  static const Duration reducedMotionMax = Duration(milliseconds: 120);

  /// Delay between consecutive items in a list entrance.
  static const Duration stagger = Duration(milliseconds: 40);

  /// Stagger at most this many items; the rest arrive with the last one.
  /// A list that staggers all the way down feels slow rather than lively.
  static const int staggerMaxItems = 6;
}
