@TestOn('vm')
library;

import 'package:app/presentation/powerbill_tabholder/widget/powerbill_nav_bar.dart';
import 'package:app/presentation/settings/cubit/glass/glass_cubit.dart';
import 'package:app/presentation/settings/widgets/glass/glass_tile.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Wraps [child] in the app's own theme, locale delegates and glass scope.
Widget host({
  required TargetPlatform platform,
  required Widget child,
  bool glassOn = false,
  MemoryPreferences? preferences,
}) {
  return MaterialApp(
    theme: ThemeData(platform: platform),
    locale: const Locale('en'),
    localizationsDelegates: powerbillLocalizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: BlocProvider(
      create: (_) => GlassCubit(preferences ?? MemoryPreferences()),
      child: GlassScope(enabled: glassOn, child: child),
    ),
  );
}

Widget navBarHost({
  required TargetPlatform platform,
  required bool glassOn,
}) => host(
  platform: platform,
  glassOn: glassOn,
  child: const Scaffold(
    bottomNavigationBar: PowerbillNavBar(),
    body: SizedBox.shrink(),
  ),
);

Widget tileHost({
  required TargetPlatform platform,
  MemoryPreferences? preferences,
}) => host(
  platform: platform,
  preferences: preferences,
  child: const Scaffold(body: GlassTile()),
);

void main() {
  setUp(() {
    // The default 800pt test surface is tablet-width, where the bar correctly
    // yields to the navigation rail and renders nothing at all.
    TestWidgetsFlutterBinding.instance.platformDispatcher.implicitView!
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(
      TestWidgetsFlutterBinding.instance.platformDispatcher.implicitView!.reset,
    );
  });

  group('the navigation bar', () {
    testWidgets('frosts on iOS once the setting is on', (tester) async {
      await tester.pumpWidget(
        navBarHost(platform: TargetPlatform.iOS, glassOn: true),
      );
      await tester.pump();

      expect(find.byType(Glass), findsOneWidget);
      // A `CupertinoTabBar` rather than a Material one dressed as it: iOS gets
      // its own widget, inside the same pane.
      expect(find.byType(NavigationBar), findsNothing);
      final bar = tester.widget<CupertinoTabBar>(find.byType(CupertinoTabBar));
      expect(
        bar.backgroundColor,
        Colors.transparent,
        reason: 'an opaque bar leaves the blur with nothing to show',
      );
      expect(bar.border, isNull, reason: 'the pane already draws the edge');
    });

    testWidgets('is untouched on Android, setting or not', (tester) async {
      // The bar must render exactly as it did before any of this existed.
      for (final glassOn in [true, false]) {
        await tester.pumpWidget(
          navBarHost(platform: TargetPlatform.android, glassOn: glassOn),
        );
        await tester.pump();

        expect(find.byType(Glass), findsNothing);
        final bar = tester.widget<NavigationBar>(find.byType(NavigationBar));
        expect(bar.backgroundColor, isNull, reason: 'glassOn: $glassOn');
        expect(bar.elevation, isNull);
      }
    });

    testWidgets('is untouched on iOS while the setting is off', (tester) async {
      await tester.pumpWidget(
        navBarHost(platform: TargetPlatform.iOS, glassOn: false),
      );
      await tester.pump();

      expect(find.byType(Glass), findsNothing);
      // Still the Cupertino bar, because that is a platform decision rather
      // than a glass one. Only the pane and the transparency go away.
      final bar = tester.widget<CupertinoTabBar>(find.byType(CupertinoTabBar));
      expect(bar.backgroundColor, isNull);
      expect(bar.border, isNotNull);
    });
  });

  group('the settings tile', () {
    testWidgets('is offered on iOS', (tester) async {
      await tester.pumpWidget(tileHost(platform: TargetPlatform.iOS));
      await tester.pump();

      expect(find.byType(SwitchListTile), findsOneWidget);
      expect(find.text('Liquid Glass'), findsOneWidget);
      // "Standard" was the other half of the segmented control this replaced.
      // Naming the absence of the effect gave a plain iOS app a brand name.
      expect(find.text('Standard'), findsNothing);
    });

    testWidgets('is absent everywhere else', (tester) async {
      // A control that visibly does nothing invites the user to conclude the
      // app is broken.
      for (final platform in [
        TargetPlatform.android,
        TargetPlatform.macOS,
        TargetPlatform.windows,
      ]) {
        await tester.pumpWidget(tileHost(platform: platform));
        await tester.pump();

        expect(find.byType(SwitchListTile), findsNothing, reason: '$platform');
      }
    });

    testWidgets('persists the choice', (tester) async {
      final preferences = MemoryPreferences();
      await tester.pumpWidget(
        tileHost(platform: TargetPlatform.iOS, preferences: preferences),
      );
      await tester.pump();

      await tester.tap(find.byType(SwitchListTile));
      await tester.pumpAndSettle();

      expect(
        preferences.values[PreferencesEnum.liquidGlass.cachedName],
        isTrue,
      );

      // And back off again, which is the return trip a switch gets for free
      // and a segmented control had to be wired for explicitly.
      await tester.tap(find.byType(SwitchListTile));
      await tester.pumpAndSettle();

      expect(
        preferences.values[PreferencesEnum.liquidGlass.cachedName],
        isFalse,
      );
    });
  });

  group('the cubit', () {
    test('a fresh iOS install starts with glass on', () {
      final cubit = GlassCubit(
        MemoryPreferences(),
        platform: TargetPlatform.iOS,
      );
      expect(cubit.state, isTrue);
    });

    test('a fresh Android install starts with it off', () {
      final cubit = GlassCubit(
        MemoryPreferences(),
        platform: TargetPlatform.android,
      );
      expect(cubit.state, isFalse);
    });

    test('turning it off on iOS is what the next launch reads', () async {
      final preferences = MemoryPreferences();
      await GlassCubit(
        preferences,
        platform: TargetPlatform.iOS,
      ).change(enabled: false);

      final next = GlassCubit(preferences, platform: TargetPlatform.iOS);
      expect(next.state, isFalse);
    });

    test('starts from what was stored', () {
      final cubit = GlassCubit(
        MemoryPreferences(
          initial: {PreferencesEnum.liquidGlass.cachedName: true},
        ),
      );
      expect(cubit.state, isTrue);
    });

    test('writing the value it already holds does nothing', () async {
      final preferences = MemoryPreferences();
      final cubit = GlassCubit(preferences);
      final seen = <bool>[];
      final sub = cubit.stream.listen(seen.add);

      await cubit.change(enabled: false);
      await sub.cancel();

      expect(seen, isEmpty);
      expect(preferences.values, isEmpty);
    });
  });
}
