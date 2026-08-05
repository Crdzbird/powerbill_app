part of 'glass.dart';

/// What colour the pane is washed with.
///
/// Light tints with `surface`, dark with `onSurface`. That is not a typo: over
/// a dark page the glass has to *lift*, and every surface role in a dark
/// scheme is near-black, so tinting one over another separated nothing — the
/// fill vanished and the pane rendered as a bare outline with the rim carrying
/// it alone. `onSurface` is the scheme's own light tone, so the pane rises the
/// way an elevated surface does while still being a colour the colour-vision
/// correction has been through.
///
/// Dark also wants far less alpha, because it works against the page rather
/// than with it: a sixth of a light tone reads clearly on near-black, and a
/// half looks like frosted plastic.
///
/// Both are well under half what they were when this was a BackdropFilter,
/// where the tint was the only thing separating a label from the backdrop. The
/// shader refracts and blurs first, so the old alphas bought contrast twice
/// and spent the transparency the material exists for.
Color _tintFor(
  ColorScheme scheme, {
  required bool isDark,
  required bool brand,
}) {
  if (brand) return scheme.primary.withValues(alpha: isDark ? 0.20 : 0.16);
  return isDark
      ? scheme.onSurface.withValues(alpha: 0.18)
      : scheme.surface.withValues(alpha: 0.22);
}

/// How the material is tuned, and why each number is not the default.
///
/// The package tunes its defaults for what it is usually used to build:
/// showpiece cards over a photograph. This is navigation chrome that sits
/// under a price for as long as the app is open, so most of these move in the
/// same direction — quieter.
LiquidGlassSettings _tuningFor({
  required GlassBlur blur,
  required Color tint,
  required Color shadow,
  required bool isDark,
}) => LiquidGlassSettings(
  blur: blur.sigma,
  glassColor: tint,
  thickness: blur.thickness,
  // Refraction and chromatic aberration are left at the package's own
  // defaults, and that is a decision rather than an omission. Raising the
  // aberration is the single most effective way to make this look like glass
  // in a screenshot, and also the fastest way to put a red-green fringe along
  // every bar in an app whose entire colour-vision story is about not doing
  // that. The default is already only a hundredth.
  //
  // Light from the top-left, matching the sheen the hand-built surface used to
  // draw and the direction iOS lights its own chrome.
  lightAngle: -0.785,
  lightIntensity: isDark ? 0.6 : 1,
  // Ambient is what fills the pane's interior, and dark needs at least as
  // much of it as light rather than less: over a bright page the backdrop
  // brings its own luminance through the blur, over a dark one there is none
  // to bring. Held back here and the pane reads as an outline round a hole.
  ambientStrength: 0.3,
  // Below the default: a bar has to sit under a price all day without drawing
  // the eye to itself.
  glowIntensity: 0.2,
  // Also below the default. A saturation boost flatters a wallpaper and
  // exaggerates the price colours, which are the one thing on this screen
  // carrying meaning by hue.
  saturation: 1.1,
  shadow: [
    BoxShadow(
      color: shadow.withValues(alpha: isDark ? 0.32 : 0.12),
      blurRadius: 12,
      offset: const Offset(0, 2),
    ),
  ],
);
