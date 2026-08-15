import 'package:material_ui/material_ui.dart';

/// The four price colours for a light surface.
///
/// Green through amber to red, in the order cheap, average, above, top. The
/// ordering is the point: someone should be able to rank two bands without
/// reading either number.
///
/// The bands are spread in **lightness**, not only hue, and that is what makes
/// them survive a colour-vision deficiency. Every simulation matrix is roughly
/// luminance-preserving, so two bands that differ only in hue can collapse
/// onto each other — deuteranopia in particular flattens any pair whose L* is
/// close. The previous ramp did exactly that: at its worst it separated four
/// bands by 0.5 ΔE, which is to say not at all.
const ({Color cheap, Color average, Color above, Color top}) lightPriceRamp = (
  cheap: Color(0xFF00702F),
  average: Color(0xFFB08600),
  above: Color(0xFFC05A10),
  top: Color(0xFF5A0F16),
);

/// The same ramp for a dark surface.
///
/// Lighter and more saturated than its light counterpart, because these hues
/// go muddy against a dark background at the weights that work on white, and
/// spread in lightness for the same reason as the light set.
const ({Color cheap, Color average, Color above, Color top}) darkPriceRamp = (
  cheap: Color(0xFF34D399),
  average: Color(0xFFFCD34D),
  above: Color(0xFFFB7A3C),
  top: Color(0xFFD9455A),
);

/// The ramp derived from [scheme], for a theme that registers no extension.
///
/// `tertiary` and `error` are the scheme's nearest thing to "cheapest" and
/// "dearest"; the middle two interpolate between them. It is a weak ramp —
/// `tertiary` is a muted purple under a blue seed — which is why the semantic
/// one above exists.
({Color cheap, Color average, Color above, Color top}) priceRampFromScheme(
  ColorScheme scheme,
) => (
  cheap: scheme.tertiary,
  average: scheme.onSurfaceVariant,
  above: Color.lerp(scheme.onSurfaceVariant, scheme.error, 0.6)!,
  top: scheme.error,
);
