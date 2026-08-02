part of 'glass.dart';

/// The frosted recipe: clip, blur the backdrop, tint it, then a sheen across
/// the top and a hairline rim so the surface has an edge to it.
///
/// Every colour comes from the [ColorScheme] rather than a fixed palette. The
/// app's scheme is corrected for the user's colour vision before it reaches
/// any widget, and a hardcoded tint would be the one surface on screen that
/// ignored that.
final class _GlassSurface extends StatelessWidget {
  const _GlassSurface({
    required this.blur,
    required this.radius,
    required this.padding,
    required this.child,
  });

  final GlassBlur blur;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final corners = BorderRadius.circular(radius);
    final isDark = scheme.brightness == Brightness.dark;

    return RepaintBoundary(
      child: ClipRRect(
        borderRadius: corners,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur.sigma, sigmaY: blur.sigma),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: corners,
              // Enough tint to keep labels readable over a busy backdrop.
              // Dark themes need more, because a blurred bright backdrop
              // stays bright and would swallow light text.
              color: scheme.surface.withValues(alpha: isDark ? 0.62 : 0.55),
              border: Border.all(
                color: scheme.outlineVariant.withValues(alpha: 0.4),
                width: 0.5,
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  scheme.onSurface.withValues(alpha: isDark ? 0.06 : 0.04),
                  scheme.onSurface.withValues(alpha: 0),
                ],
              ),
            ),
            child: Padding(
              padding: padding ?? EdgeInsets.zero,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// What renders whenever glass is off: an ordinary opaque surface.
///
/// Deliberately the same shape and padding as the glass one, so turning the
/// setting off changes the material and nothing about the layout.
final class _GlassSolid extends StatelessWidget {
  const _GlassSolid({
    required this.radius,
    required this.padding,
    required this.child,
  });

  final double radius;
  final EdgeInsetsGeometry? padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: scheme.surfaceContainer,
      ),
      child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
    );
  }
}
