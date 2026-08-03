import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:powerbill_ui/src/glass/glass_blur.dart';
import 'package:powerbill_ui/src/glass/glass_scope.dart';
import 'package:powerbill_ui/src/tokens/powerbill_radius.dart';

part 'glass_solid.dart';
part 'glass_surface.dart';

/// A chrome surface that frosts what is behind it, or renders solid.
///
/// ## Chrome only
///
/// Put this behind a navigation bar, a rail, an app bar, a sheet handle —
/// things that float over content. Never behind content the user is reading.
/// A price is hard enough to read without the previous hour's price sliding
/// around underneath it.
///
/// ## What this is and is not
///
/// A backdrop blur with a tint, a sheen and a rim: the look, not Apple's
/// actual material. There is no refraction and no specular response to
/// device motion. It is close enough to feel at home on iOS and honest
/// enough not to pretend otherwise.
///
/// ## Cost
///
/// `BackdropFilter` is one of the more expensive things to put over scrolling
/// content, so each surface sits in its own `RepaintBoundary` and the
/// guidance is at most two on screen at once. When [GlassScope] says no —
/// wrong platform, not opted in, reduce transparency, high contrast — this
/// builds a plain surface and no filter is created at all.
final class Glass extends StatelessWidget {
  const Glass({
    required this.child,
    super.key,
    this.blur = GlassBlur.regular,
    this.brandTint = false,
    this.radius = PowerbillRadius.lg,
    this.padding,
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

  @override
  Widget build(BuildContext context) {
    if (!GlassScope.isActiveIn(context)) {
      return _GlassSolid(radius: radius, padding: padding, child: child);
    }
    return _GlassSurface(
      blur: blur,
      brandTint: brandTint,
      radius: radius,
      padding: padding,
      child: child,
    );
  }
}
