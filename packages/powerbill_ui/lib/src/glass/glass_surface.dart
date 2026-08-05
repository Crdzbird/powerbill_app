part of 'glass.dart';

/// The frosted recipe, rendered by `liquid_glass_widgets`.
///
/// ## Why a shader and not a BackdropFilter
///
/// This used to be a hand-built stack: blur the backdrop, tint it, lay a lit
/// top edge and a diagonal sheen over the content. It was a decent frosted
/// pane and it was honest about being one — no refraction, no specular
/// response, nothing that behaves like a lens. Which is the part that makes
/// the real material read as glass rather than as a translucent rectangle.
///
/// [GlassContainer] renders the whole pipeline: refraction through a
/// superellipse edge, a Fresnel rim that brightens at grazing angles, a
/// specular highlight, and chromatic aberration at the edge where the
/// backdrop bends. The sheen and rim are no longer drawn by hand because they
/// fall out of the lighting model.
///
/// ## The tint still comes from the scheme
///
/// The app's [ColorScheme] is corrected for the user's colour vision before it
/// reaches any widget, and a hardcoded glass colour would be the one surface
/// on screen ignoring that.
final class GlassSurface extends StatelessWidget {
  const GlassSurface({
    required this.blur,
    required this.brandTint,
    required this.radius,
    required this.padding,
    required this.child,
    super.key,
  });

  final GlassBlur blur;
  final bool brandTint;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;

    // Enough tint to keep labels readable over a busy backdrop, and no more.
    //
    // These were nearly twice as strong when this was a BackdropFilter, where
    // the tint was the only thing separating a label from whatever was behind
    // it. The shader refracts and blurs before the tint is applied, so the
    // same alpha now buys legibility that was already paid for and spends the
    // transparency the material exists for — the bar went opaque and you could
    // no longer see the list pass underneath.
    final tint = brandTint
        ? scheme.primary.withValues(alpha: isDark ? 0.20 : 0.16)
        : scheme.surface.withValues(alpha: isDark ? 0.30 : 0.22);

    return RepaintBoundary(
      child: GlassContainer(
        padding: padding,
        // Premium captures what is behind the surface into a texture and
        // refracts *that*. Standard approximates it with a shader and no
        // capture, which on a bar over a scrolling list renders a convincing
        // pane of glass with nothing behind it — the effect looked opaque, and
        // the whole point is watching the prices pass underneath.
        //
        // Not a performance gamble: widget-level quality means "premium if the
        // device can take it", and the adaptive scope in [GlassRuntime.wrap]
        // caps it on hardware that cannot. It is also what the package itself
        // defaults a bottom bar to, for the same reason — chrome is static, so
        // the capture is not being redone every frame of a scroll.
        quality: GlassQuality.premium,
        // Premium refracts through a captured layer, and it asserts if it
        // cannot find one. Each surface provisions its own rather than sharing
        // an ancestor's, which is right for what this widget is: chrome bars
        // are independent panes over the page, not a group of shapes meant to
        // blend into one another.
        useOwnLayer: true,
        // A superellipse, not a rounded rectangle: it is the curve iOS uses
        // for its own chrome, and at a bar's radius of zero the two are the
        // same shape anyway.
        shape: LiquidRoundedSuperellipse(borderRadius: radius),
        settings: _tuningFor(
          blur: blur,
          tint: tint,
          shadow: scheme.shadow,
          isDark: isDark,
        ),
        child: child,
      ),
    );
  }
}
