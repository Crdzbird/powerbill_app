import 'package:material_ui/material_ui.dart';

/// Decides whether glass chrome may render below it.
///
/// Glass is off unless every one of these holds, and the order is deliberate:
///
///   1. the platform is iOS — this is an iOS material, and on Android it
///      would read as a foreign element rather than a native one;
///   2. the user has it on, which a fresh iOS install does until Settings
///      says otherwise;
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

  /// Whether the user has the effect on.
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

  /// Whether a surface that was asked for [glass] should render it.
  ///
  /// This is the one place the null-means-ambient rule lives, so no widget has
  /// to reimplement it and none of them can drift.
  ///
  ///   * `null` — follow the scope, which is what almost every surface wants;
  ///   * `false` — a veto. The call site knows something the scope cannot,
  ///     and the surface stays solid however the app is configured;
  ///   * `true` — a request, not a command.
  ///
  /// The asymmetry is the point. A veto is absolute because a call site can
  /// only ever know more than the scope about its own content — the settings
  /// sheets veto for exactly that reason, having been tried frosted and found
  /// unreadable with a list showing through a list. A request is not absolute
  /// because the things [isActiveIn] checks are not preferences to be talked
  /// out of: the wrong platform, a user who turned it off, reduce
  /// transparency, high contrast. Letting `glass: true` punch through those
  /// would hand any call site a way to undo the accessibility guarantees, and
  /// the surface that most wants to be beautiful is rarely the one that should
  /// get to make that call.
  ///
  /// [byDefault] is the surface's own answer when the call site has no
  /// opinion. Chrome passes true; anything that carries content the user reads
  /// should pass false and make each call site ask for it deliberately.
  static bool resolve(
    BuildContext context, {
    bool? glass,
    bool byDefault = true,
  }) => (glass ?? byDefault) && isActiveIn(context);

  @override
  bool updateShouldNotify(GlassScope oldWidget) =>
      enabled != oldWidget.enabled ||
      reduceTransparency != oldWidget.reduceTransparency;
}
