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
      // A transparent Material between the colour and the child, so anything
      // inside that paints ink has something to paint it on. A `ListTile`
      // draws its splash on the nearest Material ancestor, which without this
      // is the one behind the box: the splash goes on under an opaque colour
      // and the row looks dead to the touch. The series picker is a sheet full
      // of them. Transparent, so nothing about the surface changes.
      child: Material(
        type: MaterialType.transparency,
        child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
      ),
    );
  }
}
