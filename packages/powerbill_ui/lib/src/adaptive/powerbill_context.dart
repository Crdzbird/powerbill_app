import 'dart:ui' show FlutterView;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/adaptive/adaptive_design.dart';
import 'package:powerbill_ui/src/layout/powerbill_breakpoint.dart';
import 'package:powerbill_ui/src/layout/powerbill_layout.dart';

/// The reads every widget in this package needs from its context.
///
/// These are shorthands over `Theme`, `MediaQuery` and `Localizations`, plus
/// the two layout tokens. Nothing here decides anything — it only shortens the
/// lookup, so a widget can say `context.textTheme` instead of carrying the
/// three-line incantation around.
///
/// It lives in the UI package rather than the app because the widgets that
/// need it live here now. Anything that has to ask the app a question — which
/// font the user picked, which colour-blindness transform is on, how a theme
/// is built — is deliberately not here and stays with the app, which is the
/// only layer that knows the answer.
extension PowerbillContext on BuildContext {
  /// The resolved theme.
  ThemeData get theme => Theme.of(this);

  /// The resolved text theme.
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// The resolved colour scheme.
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// The locale this subtree is being localised into.
  Locale get locale => Localizations.localeOf(this);

  /// Screen width. Depends only on size, so it does not rebuild on an inset
  /// change the way a full `MediaQuery.of` would.
  double get width => MediaQuery.sizeOf(this).width;

  /// Screen height, on the same terms as [width].
  double get height => MediaQuery.sizeOf(this).height;

  /// Portrait or landscape.
  Orientation get orientation => MediaQuery.orientationOf(this);

  /// Light or dark, from the theme rather than the platform, so an in-app
  /// override is respected.
  Brightness get brightness => Theme.of(this).brightness;

  /// The view this subtree is painted into.
  FlutterView get view => View.of(this);

  /// The whole `MediaQueryData`. Prefer the narrower getters above where one
  /// will do — this rebuilds on any change to any of it.
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// The width class this screen is being laid out at.
  PowerbillBreakpoint get breakpoint =>
      PowerbillBreakpoint.resolve(MediaQuery.sizeOf(this));

  /// Spacing tokens for the current width class.
  PowerbillLayout get layout => PowerbillLayout.of(breakpoint);

  /// The languages the device asks for, best first.
  ///
  /// Filtered for a non-empty language code because the platform can report a
  /// placeholder locale before it has settled, and a blank code matches
  /// nothing downstream.
  List<Locale> get deviceLocales => WidgetsBinding
      .instance
      .platformDispatcher
      .locales
      .where((locale) => locale.languageCode.isNotEmpty)
      .toList();

  /// Selection handles that match the design this subtree renders.
  TextSelectionControls get textSelectionControls => isApple
      ? CupertinoTextSelectionControls()
      : MaterialTextSelectionControls();

  /// Framework strings — button labels, barrier labels — already localised.
  MaterialLocalizations get materialLocalizations =>
      MaterialLocalizations.of(this);

  /// Whether this screen is taller than it is wide.
  bool get isPortrait => orientation == Orientation.portrait;

  /// Whether this screen is wider than it is tall.
  bool get isLandscape => orientation == Orientation.landscape;

  /// The bundle assets should be loaded from.
  AssetBundle get assetBundle => DefaultAssetBundle.of(this);

  /// Whether this subtree renders Cupertino controls. [AdaptiveDesign] says
  /// why this reads the theme, and why macOS is no longer included.
  bool get isApple => AdaptiveDesign.isCupertinoIn(this);

  /// The platform this subtree is rendering as. [AdaptiveDesign] says why this
  /// reads the theme, and why macOS is no longer included.
  TargetPlatform get platform => Theme.of(this).platform;
}
