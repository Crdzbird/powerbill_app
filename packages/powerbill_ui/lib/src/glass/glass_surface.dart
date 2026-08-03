part of 'glass.dart';

/// The frosted recipe: shadow, clip, blur the backdrop, tint it, then a lit
/// top edge and a diagonal sheen over the content, with a hairline rim.
///
/// The tint comes from the [ColorScheme] rather than a fixed palette. The
/// app's scheme is corrected for the user's colour vision before it reaches
/// any widget, and a hardcoded tint would be the one surface on screen
/// ignoring that.
///
/// The highlight and the sheen are white on purpose: they are light rather
/// than colour, and a specular reflection has no hue of its own. Neutrals also
/// happen to be what the colour-vision transforms leave alone — every row of
/// every simulation matrix sums to one — so white survives the correction.
///
/// They go in `foregroundDecoration`, over the content rather than behind it —
/// a reflection on a pane of glass, not a wash tinting what sits on it.
final class _GlassSurface extends StatelessWidget {
  const _GlassSurface({
    required this.blur,
    required this.brandTint,
    required this.radius,
    required this.padding,
    required this.child,
  });

  final GlassBlur blur;
  final bool brandTint;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final corners = BorderRadius.circular(radius);
    final isDark = scheme.brightness == Brightness.dark;

    // Enough tint to keep labels readable over a busy backdrop. Dark themes
    // need more, because a blurred bright backdrop stays bright and would
    // otherwise swallow light text.
    final tint = brandTint
        ? scheme.primary.withValues(alpha: isDark ? 0.32 : 0.28)
        : scheme.surface.withValues(alpha: isDark ? 0.62 : 0.55);

    return RepaintBoundary(
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: corners,
          // Glass is floating chrome, and something floating casts a shadow.
          // Without one it reads as a smudge on the content behind it.
          boxShadow: [
            BoxShadow(
              color: scheme.shadow.withValues(alpha: isDark ? 0.32 : 0.12),
              blurRadius: 12,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: corners,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: blur.sigma, sigmaY: blur.sigma),
            child: Container(
              padding: padding,
              decoration: BoxDecoration(
                borderRadius: corners,
                color: tint,
                border: Border.all(
                  color: scheme.outlineVariant.withValues(alpha: 0.4),
                  width: 0.5,
                ),
              ),
              foregroundDecoration: BoxDecoration(
                borderRadius: corners,
                border: Border(
                  top: BorderSide(
                    color: Colors.white.withValues(
                      alpha: isDark ? 0.18 : 0.38,
                    ),
                  ),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withValues(alpha: isDark ? 0.14 : 0.30),
                    const Color(0x00FFFFFF),
                  ],
                  stops: const [0, 0.6],
                ),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
