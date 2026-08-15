import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/glass/glass_blur.dart';
import 'package:powerbill_ui/src/glass/glass_scope.dart';
import 'package:powerbill_ui/src/tokens/powerbill_radius.dart';

part 'glass_solid.dart';
part 'glass_surface.dart';
part 'glass_tuning.dart';

/// A chrome surface that frosts what is behind it, or renders solid.
///
/// ## Where it belongs
///
/// Chrome first: a navigation bar, a rail, an app bar, a sheet handle —
/// things that float over content rather than carry it.
///
/// It is also allowed on surfaces that do carry content — sheets, dialogs —
/// but there it is opt-in per call site through [glass], and the default for
/// such a surface is off. That is not squeamishness. A frosted settings sheet
/// was tried and reverted: the list behind it showed through the list in
/// front of it and both became hard to read, and tinting hard enough to fix
/// it only produced an opaque sheet with extra steps. So the rule is not
/// "never over content" but "over content only where someone looked at the
/// result", and [GlassScope.resolve] is where a call site records that it did.
///
/// A price is still the case to be most careful with: it is hard enough to
/// read without the previous hour's price sliding around underneath it.
///
/// ## What this is and is not
///
/// Refraction through the edge, a Fresnel rim, a specular highlight and a
/// little chromatic aberration — the material's behaviour, not just its
/// colour. What it still is not is Apple's own implementation: there is no
/// specular response to device motion, because nothing here reads the
/// gyroscope.
///
/// ## Cost
///
/// This is a fragment shader over whatever is scrolling behind it, which is
/// among the more expensive things you can put on a screen. Each surface sits
/// in its own `RepaintBoundary` and the guidance is at most two on screen at
/// once. When [GlassScope] says no — wrong platform, not opted in, reduce
/// transparency, high contrast — this builds a plain surface and no shader is
/// created at all.
final class Glass extends StatelessWidget {
  const Glass({
    required this.child,
    super.key,
    this.blur = GlassBlur.regular,
    this.brandTint = false,
    this.radius = PowerbillRadius.lg,
    this.padding,
    this.glass,
    this.glassByDefault = true,
  });

  /// The chrome itself. Must stay legible over whatever passes behind it.
  final Widget child;

  /// How much to blur the backdrop.
  final GlassBlur blur;

  /// Tints the surface with the brand colour instead of the neutral one, for
  /// accent chrome that should read as part of the app rather than as a pane
  /// over it.
  final bool brandTint;

  /// Corner radius. Pills pass [PowerbillRadius.full].
  final double radius;

  /// Inner padding.
  final EdgeInsetsGeometry? padding;

  /// This call site's opinion. Null follows the ambient scope, false vetoes,
  /// true asks. [GlassScope.resolve] says why true cannot force.
  final bool? glass;

  /// What this surface does when [glass] is null. Chrome leaves it true;
  /// surfaces carrying content pass false so each use has to ask.
  final bool glassByDefault;

  /// Renders [GlassSurface] when [GlassScope] allows it and [GlassSolid]
  /// otherwise. Both are public so a test can assert which material came out
  /// without naming the renderer behind it — the whole point of this class is
  /// that the renderer is free to change.
  @override
  Widget build(BuildContext context) {
    if (!GlassScope.resolve(context, glass: glass, byDefault: glassByDefault)) {
      return GlassSolid(radius: radius, padding: padding, child: child);
    }
    return GlassSurface(
      blur: blur,
      brandTint: brandTint,
      radius: radius,
      padding: padding,
      child: child,
    );
  }
}
