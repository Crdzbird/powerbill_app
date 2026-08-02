import 'package:flutter/material.dart';
import 'package:powerbill_ui/src/price/price_band.dart';

/// The colours the four [PriceBand]s render in.
///
/// These are derived from the active [ColorScheme] rather than fixed to a
/// palette. That is not a stylistic preference: the app's scheme is built with
/// `ColorScheme.fromSeed` and then corrected for the user's colour-vision type
/// before it reaches the widget tree. A hardcoded green would sail straight
/// past that correction and be the one colour on screen the user cannot
/// distinguish.
///
/// It is still a [ThemeExtension], so a theme may override the whole set — but
/// [PricePositioning.of] falls back to the derived values, so nothing breaks
/// if a theme forgets to register it.
@immutable
final class PricePositioning extends ThemeExtension<PricePositioning> {
  const PricePositioning({
    required this.cheap,
    required this.average,
    required this.above,
    required this.top,
  });

  /// Derives the set from [scheme].
  ///
  /// `tertiary` already means "cheapest" elsewhere in the app and `error`
  /// already means "dearest", so those two are kept. The middle two are
  /// interpolations between them, which keeps the whole ramp inside the
  /// corrected scheme.
  factory PricePositioning.fromColorScheme(ColorScheme scheme) {
    return PricePositioning(
      cheap: scheme.tertiary,
      average: scheme.onSurfaceVariant,
      above: Color.lerp(scheme.onSurfaceVariant, scheme.error, 0.6)!,
      top: scheme.error,
    );
  }

  /// The set in scope, or one derived from the ambient theme.
  factory PricePositioning.of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<PricePositioning>() ??
        PricePositioning.fromColorScheme(theme.colorScheme);
  }

  /// Clearly below average.
  final Color cheap;

  /// Around average.
  final Color average;

  /// Above average.
  final Color above;

  /// The peak.
  final Color top;

  /// The colour for [band].
  Color call(PriceBand band) => switch (band) {
    PriceBand.cheap => cheap,
    PriceBand.average => average,
    PriceBand.above => above,
    PriceBand.top => top,
  };

  @override
  PricePositioning copyWith({
    Color? cheap,
    Color? average,
    Color? above,
    Color? top,
  }) => PricePositioning(
    cheap: cheap ?? this.cheap,
    average: average ?? this.average,
    above: above ?? this.above,
    top: top ?? this.top,
  );

  @override
  PricePositioning lerp(PricePositioning? other, double t) {
    if (other == null) return this;
    return PricePositioning(
      cheap: Color.lerp(cheap, other.cheap, t)!,
      average: Color.lerp(average, other.average, t)!,
      above: Color.lerp(above, other.above, t)!,
      top: Color.lerp(top, other.top, t)!,
    );
  }
}
