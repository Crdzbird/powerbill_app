import 'dart:ui';

/// The width classes PowerBill lays out for.
///
/// Orientation is deliberately *not* folded in here. A landscape phone is
/// 844 logical pixels wide, which is genuinely tablet-width and should get the
/// navigation rail and the readable-width cap — while a portrait tablet is
/// tablet-width too. Width answers "how much room is there across", and
/// orientation answers "which way is the content stacked"; conflating them
/// makes both questions harder to answer.
enum PowerbillBreakpoint {
  /// Below 390: the small phones still in the install base — an SE, an older
  /// Android. One column, tight margins, nothing cropped.
  phoneCompact,

  /// 390–429: the design baseline (390x844).
  phoneMedium,

  /// 430–599: large phones. Same single column, more breathing room.
  phoneLarge,

  /// 600–1199: tablets, and phones held sideways. Navigation rail.
  tablet,

  /// 1200 and up: desktop and web. Navigation rail, content capped.
  desktop;

  /// Resolves the class from logical [size].
  ///
  /// Note the boundaries are half-open and exhaustive. The tuple this replaced
  /// used `width < 600` / `width > 600` / `width >= 1200`, which left exactly
  /// 600.0 matching none of the three.
  static PowerbillBreakpoint resolve(Size size) {
    final width = size.width;
    if (width >= 1200) return desktop;
    if (width >= 600) return tablet;
    if (width >= 430) return phoneLarge;
    if (width >= 390) return phoneMedium;
    return phoneCompact;
  }

  /// Whether this is a handset-width layout: one column, bottom navigation.
  bool get isHandset =>
      this == phoneCompact || this == phoneMedium || this == phoneLarge;

  /// Whether navigation belongs in a rail rather than a bottom bar.
  ///
  /// This is the 600 cutoff the nav bar and body already used, kept exactly so
  /// the switch happens on the same devices it always did.
  bool get usesNavigationRail => !isHandset;
}
