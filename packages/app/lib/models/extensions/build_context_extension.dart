import 'dart:async';
import 'dart:ui';
import 'package:app/models/extensions/color_scheme_extension.dart';
import 'package:app/presentation/settings/cubit/daltonism/daltonism_cubit.dart';
import 'package:app/presentation/settings/cubit/font/font_cubit.dart';
import 'package:app/presentation/widgets/platform_outline_button.dart';
import 'package:app/presentation/widgets/platform_text_button.dart';
import 'package:daltonism/daltonism.dart';
import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_font/local_font.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

extension BuildContextExtension on BuildContext {
  Map<String, Completer<Object?>> get _keys => <String, Completer<Object?>>{};

  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => Theme.of(this).textTheme;

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  Locale get locale => Localizations.localeOf(this);

  double get width => MediaQuery.sizeOf(this).width;

  double get height => MediaQuery.sizeOf(this).height;

  Orientation get orientation => MediaQuery.orientationOf(this);

  Brightness get brightness => Theme.of(this).brightness;

  FlutterView get view => View.of(this);

  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// The width class this screen is being laid out at.
  PowerbillBreakpoint get breakpoint =>
      PowerbillBreakpoint.resolve(MediaQuery.sizeOf(this));

  /// Spacing tokens for the current width class.
  PowerbillLayout get layout => PowerbillLayout.of(breakpoint);

  List<Locale> get deviceLocales => WidgetsBinding
      .instance
      .platformDispatcher
      .locales
      .where((locale) => locale.languageCode.isNotEmpty)
      .toList();

  TextSelectionControls get textSelectionControls => isApple
      ? CupertinoTextSelectionControls()
      : MaterialTextSelectionControls();

  MaterialLocalizations get materialLocalizations =>
      MaterialLocalizations.of(this);

  bool get isPortrait => orientation == Orientation.portrait;
  bool get isLandscape => orientation == Orientation.landscape;

  AssetBundle get assetBundle => DefaultAssetBundle.of(this);

  /// Whether this subtree renders Cupertino controls. [AdaptiveDesign] says
  /// why this reads the theme, and why macOS is no longer included.
  bool get isApple => AdaptiveDesign.isCupertinoIn(this);

  (ThemeData dayMode, ThemeData darkMode) get themeModes => (
    ThemeData(
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.fuchsia: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
      useMaterial3: true,
      fontFamily: select<FontCubit, FontEnum>((cubit) => cubit.state).font,
      fontFamilyFallback: FontEnum.fonts,
      brightness: Brightness.light,
      platform: defaultTargetPlatform,
      cupertinoOverrideTheme: const NoDefaultCupertinoThemeData(
        brightness: Brightness.light,
      ),
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)
          .colorBlindnessColorScheme(
            select<DaltonismCubit, DaltonismEnum>((cubit) => cubit.state),
            seed: Colors.blue,
          ),
      extensions: [_prices(Brightness.light)],
    ),
    ThemeData(
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.fuchsia: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
      platform: defaultTargetPlatform,
      useMaterial3: true,
      cupertinoOverrideTheme: const NoDefaultCupertinoThemeData(
        brightness: Brightness.dark,
      ),
      fontFamily: select<FontCubit, FontEnum>((cubit) => cubit.state).font,
      fontFamilyFallback: FontEnum.fonts,
      brightness: Brightness.dark,
      colorScheme:
          ColorScheme.fromSeed(
            brightness: Brightness.dark,
            seedColor: Colors.blue,
          ).colorBlindnessColorScheme(
            select<DaltonismCubit, DaltonismEnum>((cubit) => cubit.state),
            seed: Colors.blue,
          ),
      extensions: [_prices(Brightness.dark)],
    ),
  );

  /// The price ramp, left alone.
  ///
  /// It used to be put through `colorBlindness`, which *simulates* a
  /// deficiency. That is the wrong direction for a user who already has one:
  /// they then view the simulated colour through their own eyes, so the
  /// transform lands twice. Measured in Lab across all eight types, it made
  /// the worst-separated pair of bands closer every single time — an
  /// accessibility setting that left things slightly worse than switching it
  /// off.
  ///
  /// Daltonizing instead helps protanopia and tritanopia and hurts
  /// deuteranopia, so there is no one transform to reach for either. The ramp
  /// is spread in lightness precisely so it needs none: see [lightPriceRamp].
  PricePositioning _prices(Brightness brightness) =>
      PricePositioning.semantic(brightness);

  Future<Object?> showAdaptiveDatePicker(
    Key key, {
    ValueSetter<DateTime>? onDateTimeChanged,
    ValueSetter<DatePickerEntryMode>? onDatePickerModeChanged,
    ValueSetter<DateTime>? onCupertinoDateConfirmed,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    DateTime? current,
    DatePickerEntryMode initialEntryMode = DatePickerEntryMode.calendar,
    DatePickerMode initialDatePickerMode = DatePickerMode.day,
    CupertinoDatePickerMode mode = CupertinoDatePickerMode.dateAndTime,
    bool useRootNavigator = true,
    bool canPop = true,
  }) {
    if (_keys.containsKey('${key.hashCode}')) {
      return _keys[key.toStringHashCode]!.future;
    }
    _keys[key.toStringHashCode] = Completer<Object?>();
    if (isApple) {
      var selectedDate = initialDate ?? DateTime.now();
      return showCupertinoModalPopup<Object?>(
        context: this,
        useRootNavigator: useRootNavigator,
        barrierDismissible: canPop,
        builder: (bContext) {
          return PopScope(
            onPopInvokedWithResult: (didPop, result) =>
                _keys.remove(key.toStringHashCode),
            canPop: canPop,
            child: Container(
              height: bContext.isPortrait
                  ? bContext.height * .25
                  : bContext.height * .4,
              width: bContext.width,
              decoration: BoxDecoration(
                color: bContext.colorScheme.surface,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(bContext.width * .05),
                ),
              ),
              child: StatefulBuilder(
                builder: (stateContext, setState) {
                  return Column(
                    spacing: 8,
                    children: [
                      Flexible(
                        child: CupertinoDatePicker(
                          backgroundColor: stateContext.colorScheme.surface,
                          mode: mode,
                          initialDateTime: initialDate ?? DateTime.now(),
                          maximumDate: lastDate,
                          minimumDate: firstDate,
                          onDateTimeChanged: (value) {
                            setState(() {
                              selectedDate = value;
                            });
                            onDateTimeChanged?.call(value);
                          },
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Spacer(),
                          PlatformOutlinedButton(
                            onPressed: selectedDate == DateTime.now()
                                ? null
                                : () {
                                    Navigator.of(
                                      stateContext,
                                    ).pop(selectedDate);
                                  },
                            child: Text(materialLocalizations.okButtonLabel),
                          ),
                          PlatformTextButton(
                            onPressed: Navigator.of(stateContext).pop,
                            child: Text(
                              materialLocalizations.cancelButtonLabel,
                            ),
                          ),
                          const Spacer(),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      );
    }
    return showDatePicker(
      context: this,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime.now(),
      lastDate: lastDate ?? DateTime.now(),
      initialDatePickerMode: initialDatePickerMode,
      onDatePickerModeChange: (value) {
        onDatePickerModeChanged?.call(value);
        Navigator.of(this).pop(value);
      },
      builder: (_, child) {
        return PopScope(
          onPopInvokedWithResult: (didPop, result) =>
              _keys.remove(key.toStringHashCode),
          canPop: canPop,
          child: child ?? const SizedBox.shrink(),
        );
      },
      currentDate: current ?? DateTime.now(),
      initialEntryMode: initialEntryMode,
      useRootNavigator: useRootNavigator,
      locale: locale,
    );
  }

  Future<Object?> showSheet(
    Key key, {
    required Widget child,
    bool canPop = true,
    bool useNestedNavigation = false,
    bool isScrollControlled = true,
    bool useRootNavigator = true,
    bool showDragHandle = false,
    bool enableDrag = true,
    bool useSafeArea = true,
    double elevation = 0,
    BoxConstraints? constraints,
  }) {
    if (_keys.containsKey('${key.hashCode}')) {
      return _keys[key.toStringHashCode]!.future;
    }
    _keys[key.toStringHashCode] = Completer<Object?>();
    return showModalBottomSheet<Object?>(
      context: this,
      useRootNavigator: useRootNavigator,
      isScrollControlled: isScrollControlled,
      isDismissible: canPop,
      elevation: elevation,
      showDragHandle: showDragHandle,
      enableDrag: enableDrag,
      useSafeArea: useSafeArea,
      constraints: constraints,
      barrierLabel: materialLocalizations.modalBarrierDismissLabel,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      builder: (_) {
        return PopScope(
          onPopInvokedWithResult: (didPop, result) =>
              _keys.remove(key.toStringHashCode),
          canPop: canPop,
          // Deliberately not glass. The material is for floating chrome, not
          // for surfaces you read: with the sheet frosted, the settings list
          // behind it showed through the language list in front of it and
          // both became hard to read. Tinting hard enough to fix that just
          // makes an opaque sheet with extra steps.
          child: SafeArea(top: false, child: child),
        );
      },
    );
  }
}
