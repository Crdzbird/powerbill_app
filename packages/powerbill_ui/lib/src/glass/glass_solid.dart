part of 'glass.dart';

/// What renders whenever glass is off: an ordinary opaque surface.
///
/// Deliberately the same shape and padding as the glass one, so turning the
/// setting off changes the material and nothing about the layout.
final class GlassSolid extends StatelessWidget {
  const GlassSolid({
    required this.radius,
    required this.padding,
    required this.child,
    super.key,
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
