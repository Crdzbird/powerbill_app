import 'package:flutter/material.dart';

/// The four price colours for a light surface.
///
/// Green through amber to red, in the order cheap, average, above, top. The
/// ordering is the point: someone should be able to rank two bands without
/// reading either number.
const ({Color cheap, Color average, Color above, Color top}) lightPriceRamp = (
  cheap: Color(0xFF157F3D),
  average: Color(0xFFB08900),
  above: Color(0xFFC2410C),
  top: Color(0xFFB3261E),
);

/// The same ramp for a dark surface.
///
/// Lighter and more saturated than its light counterpart, because these hues
/// go muddy against a dark background at the weights that work on white.
const ({Color cheap, Color average, Color above, Color top}) darkPriceRamp = (
  cheap: Color(0xFF4ADE80),
  average: Color(0xFFFBBF24),
  above: Color(0xFFFB923C),
  top: Color(0xFFF87171),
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
