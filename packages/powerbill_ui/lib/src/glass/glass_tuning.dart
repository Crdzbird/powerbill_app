part of 'glass.dart';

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
  ambientStrength: isDark ? 0.18 : 0.3,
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
