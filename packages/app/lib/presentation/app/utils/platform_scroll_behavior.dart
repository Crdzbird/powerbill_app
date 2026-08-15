import 'package:material_ui/material_ui.dart';

/// The scroll feel each platform expects, with everything else left to
/// Material.
///
/// Subclasses [MaterialScrollBehavior] rather than the bare [ScrollBehavior]
/// this used to extend. The base class is not a neutral starting point — it is
/// the pre-Material-3 one, so extending it had quietly opted the app out of
/// two things [MaterialApp] gives every other Flutter app: Android overscrolled
/// with the old glow, in a hardcoded colour that ignores the theme, instead of
/// the Material 3 stretch; and desktop drew an unthemed [RawScrollbar] on
/// *both* axes, where Material draws a themed [Scrollbar] on the vertical one
/// only.
///
/// Overriding nothing but the physics leaves all of that to the superclass, so
/// this class holds exactly one decision.
final class PlatformScrollBehavior extends MaterialScrollBehavior {
  const PlatformScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    // getPlatform reads the *theme's* platform, where the previous version
    // read dart:io's global. That is the difference between a widget test
    // being able to pump an iOS theme and get iOS physics, and the feel being
    // untestable off a real device.
    return switch (getPlatform(context)) {
      // Both rates are Cupertino's own — macOS settles faster than iOS. They
      // are not interchangeable: a bounce that decelerates at the wrong rate
      // reads as lag rather than as a different curve.
      TargetPlatform.macOS => const BouncingScrollPhysics(
        decelerationRate: ScrollDecelerationRate.fast,
      ),
      TargetPlatform.iOS => const BouncingScrollPhysics(),
      // Android, Fuchsia, Linux, Windows and the web all want whatever
      // Material says they want.
      _ => super.getScrollPhysics(context),
    };
  }
}
