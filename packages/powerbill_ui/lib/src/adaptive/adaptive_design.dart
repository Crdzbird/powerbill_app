import 'package:flutter/material.dart';
import 'package:powerbill_ui/src/glass/glass_scope.dart';

/// Which design language a subtree should render in.
///
/// ## Read from the theme, never from `defaultTargetPlatform`
///
/// The global says what hardware this is. The theme says what the app has been
/// told to look like, and those are allowed to differ — `ThemeData.platform`
/// is overridable, and a widget test pumps a theme rather than a device.
/// Reading the global makes every adaptive widget untestable off a real phone
/// and silently ignores an override the framework offers for exactly this.
///
/// [GlassScope] already resolved this the same way. This is the same rule for
/// everything else that forks on platform.
///
/// ## Cupertino is iOS, not "Apple"
///
/// macOS has its own conventions and a desktop window is not a phone screen,
/// so it renders Material here rather than pretending a desktop is a large
/// iPhone. That is a narrower rule than the `isApple` check the app grew up
/// with, and deliberately so.
enum AdaptiveDesign {
  /// iOS: Cupertino controls.
  cupertino,

  /// Everywhere else: Material.
  material;

  /// What [context] should render as.
  static AdaptiveDesign of(BuildContext context) =>
      switch (Theme.of(context).platform) {
        TargetPlatform.iOS => AdaptiveDesign.cupertino,
        _ => AdaptiveDesign.material,
      };

  /// Whether [context] renders Cupertino controls.
  static bool isCupertinoIn(BuildContext context) =>
      of(context) == AdaptiveDesign.cupertino;
}
