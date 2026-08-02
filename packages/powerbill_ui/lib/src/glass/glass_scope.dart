import 'package:flutter/material.dart';

/// Decides whether glass chrome may render below it.
///
/// Glass is off unless every one of these holds, and the order is deliberate:
///
///   1. the platform is iOS — this is an iOS material, and on Android it
///      would read as a foreign element rather than a native one;
///   2. the user turned it on, because it is opt-in rather than a default;
///   3. reduce-transparency is off;
///   4. high contrast is off.
///
/// The last two are not polish. Translucent chrome lowers the contrast
/// between a label and whatever happens to be scrolling underneath it, which
/// is the opposite of what this app's colour-vision work exists to protect.
/// A user who has asked the system for more contrast has already answered the
/// question.
///
/// With no scope in the tree, glass is off. A missing provider should lose
/// the effect, never the legibility.
@immutable
final class GlassScope extends InheritedWidget {
  const GlassScope({
    required super.child,
    super.key,
    this.enabled = false,
    this.reduceTransparency = false,
  });

  /// Whether the user opted in.
  final bool enabled;

  /// The in-app reduce-transparency preference.
  ///
  /// Separate from the OS setting, which Flutter does not surface on iOS;
  /// bridge it natively and feed it in here if that becomes worth doing.
  final bool reduceTransparency;

  /// Whether this platform can show glass at all.
  ///
  /// Deliberately iOS and not "Apple": macOS has its own vibrancy conventions
  /// and a desktop window sits over a desktop, not over the app's own content,
  /// so the effect means something different there.
  ///
  /// Read from the theme rather than `defaultTargetPlatform`, so it can be
  /// exercised without a debug global. The app sets
  /// `ThemeData.platform: defaultTargetPlatform`, so on a device the two
  /// agree.
  static bool isSupportedIn(BuildContext context) =>
      Theme.of(context).platform == TargetPlatform.iOS;

  /// The nearest scope, or null.
  static GlassScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<GlassScope>();

  /// Whether glass may render at [context].
  static bool isActiveIn(BuildContext context) {
    if (!isSupportedIn(context)) return false;
    final scope = maybeOf(context);
    if (scope == null || !scope.enabled) return false;
    if (scope.reduceTransparency) return false;
    return !(MediaQuery.maybeOf(context)?.highContrast ?? false);
  }

  @override
  bool updateShouldNotify(GlassScope oldWidget) =>
      enabled != oldWidget.enabled ||
      reduceTransparency != oldWidget.reduceTransparency;
}
