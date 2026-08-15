import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/price/price_band.dart';
import 'package:powerbill_ui/src/price/price_ramp.dart';

/// The colours the four [PriceBand]s render in.
///
/// [PricePositioning.semantic] is the real ramp: green through amber to red.
///
/// Always put it through [map] with the user's colour-vision correction first.
/// The scheme gets that correction on its way through the theme; these do not,
/// and an uncorrected ramp would be the one thing on screen ignoring the
/// setting.
@immutable
final class PricePositioning extends ThemeExtension<PricePositioning> {
  const PricePositioning({
    required this.cheap,
    required this.average,
    required this.above,
    required this.top,
  });

  /// The fallback, for a theme that registers no extension.
  factory PricePositioning.fromColorScheme(ColorScheme scheme) =>
      PricePositioning._(priceRampFromScheme(scheme));

  /// The semantic ramp for [brightness]. Put it through [map] first.
  factory PricePositioning.semantic(Brightness brightness) =>
      PricePositioning._(
        brightness == Brightness.dark ? darkPriceRamp : lightPriceRamp,
      );

  PricePositioning._(({Color cheap, Color average, Color above, Color top}) r)
    : cheap = r.cheap,
      average = r.average,
      above = r.above,
      top = r.top;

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

  /// The four bands with [transform] applied to each — the seam the
  /// colour-vision correction goes through, so this package need not depend on
  /// the one that corrects.
  PricePositioning map(Color Function(Color) transform) => PricePositioning(
    cheap: transform(cheap),
    average: transform(average),
    above: transform(above),
    top: transform(top),
  );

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
