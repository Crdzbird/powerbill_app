import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Pumps [Glass] under a scope, and reports whether it actually frosted.
///
/// Presence of a [BackdropFilter] is the honest check: when glass is off the
/// chrome must not merely look opaque, the filter must never be built, or the
/// cost is still paid for nothing.
Future<bool> pumpGlass(
  WidgetTester tester, {
  TargetPlatform platform = TargetPlatform.iOS,
  bool enabled = true,
  bool reduceTransparency = false,
  bool highContrast = false,
  bool? glass,
  bool glassByDefault = true,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: ThemeData(platform: platform),
      home: MediaQuery(
        data: MediaQueryData(highContrast: highContrast),
        child: GlassScope(
          enabled: enabled,
          reduceTransparency: reduceTransparency,
          child: Glass(
            glass: glass,
            glassByDefault: glassByDefault,
            child: const Text('chrome'),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  // The material, not the renderer behind it. This was `BackdropFilter` until
  // the shader swap, which is exactly the coupling naming the branches was
  // meant to remove — the app's own glass tests were re-anchored then and this
  // one was missed.
  return find.byType(GlassSurface).evaluate().isNotEmpty;
}

void main() {
  group('on iOS', () {
    testWidgets('frosts when the user opted in', (tester) async {
      expect(await pumpGlass(tester), isTrue);
    });

    testWidgets('stays solid until the user opts in', (tester) async {
      // Opt-in, not a default: nobody gets a translucent navigation bar
      // because they installed an update.
      expect(await pumpGlass(tester, enabled: false), isFalse);
    });

    testWidgets('yields to reduce transparency', (tester) async {
      expect(
        await pumpGlass(tester, reduceTransparency: true),
        isFalse,
        reason: 'a user who asked for less transparency asked for less',
      );
    });

    testWidgets('yields to high contrast', (tester) async {
      // Translucent chrome lowers the contrast between a label and whatever
      // is scrolling behind it, which is the thing this user asked not to
      // have to deal with.
      expect(await pumpGlass(tester, highContrast: true), isFalse);
    });

    testWidgets('renders its child either way', (tester) async {
      await pumpGlass(tester);
      expect(find.text('chrome'), findsOneWidget);

      await pumpGlass(tester, enabled: false);
      expect(find.text('chrome'), findsOneWidget);
    });
  });

  group('everywhere else', () {
    for (final platform in [
      TargetPlatform.android,
      TargetPlatform.macOS,
      TargetPlatform.windows,
      TargetPlatform.linux,
      TargetPlatform.fuchsia,
    ]) {
      testWidgets('${platform.name} never frosts, even when opted in', (
        tester,
      ) async {
        expect(
          await pumpGlass(tester, platform: platform),
          isFalse,
          reason: 'this is an iOS material and was asked to stay there',
        );
      });
    }

    testWidgets('macOS is excluded on purpose, not by omission', (
      tester,
    ) async {
      // Apple, but not iOS: a desktop window floats over the desktop rather
      // than over the app's own content, so the effect means something else.
      late bool supported;
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: TargetPlatform.macOS),
          home: Builder(
            builder: (context) {
              supported = GlassScope.isSupportedIn(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(supported, isFalse);
    });
  });

  group('without a scope', () {
    testWidgets('renders solid rather than assuming', (tester) async {
      // A forgotten provider should cost the effect, never the legibility.
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: TargetPlatform.iOS),
          home: const Glass(child: Text('chrome')),
        ),
      );
      await tester.pump();

      expect(find.byType(BackdropFilter), findsNothing);
      expect(find.text('chrome'), findsOneWidget);
    });
  });

  group('the scope', () {
    testWidgets('rebuilds dependents when the setting changes', (tester) async {
      expect(await pumpGlass(tester, enabled: false), isFalse);
      expect(await pumpGlass(tester), isTrue);
    });

    testWidgets('notifies only on a change that matters', (tester) async {
      const before = GlassScope(enabled: true, child: SizedBox.shrink());
      const same = GlassScope(enabled: true, child: SizedBox.shrink());
      const different = GlassScope(child: SizedBox.shrink());

      expect(before.updateShouldNotify(same), isFalse);
      expect(before.updateShouldNotify(different), isTrue);
    });
  });

  group('the call site opinion', () {
    testWidgets('null follows the scope', (tester) async {
      expect(await pumpGlass(tester), isTrue);
      expect(await pumpGlass(tester, enabled: false), isFalse);
    });

    testWidgets('false vetoes a scope that says yes', (tester) async {
      // The veto is the whole reason the parameter exists: the settings
      // sheets need to stay solid while the rest of the app is frosted.
      expect(await pumpGlass(tester, glass: false), isFalse);
    });

    testWidgets('a content surface stays solid until asked', (tester) async {
      expect(await pumpGlass(tester, glassByDefault: false), isFalse);
      expect(
        await pumpGlass(tester, glass: true, glassByDefault: false),
        isTrue,
      );
    });

    testWidgets('true cannot force past the guards', (tester) async {
      // Each of these is the point of the asymmetry. If any one of them ever
      // returns true, a call site has been handed a way to switch off an
      // accessibility guarantee by writing `glass: true`.
      expect(
        await pumpGlass(tester, glass: true, platform: TargetPlatform.android),
        isFalse,
        reason: 'the material is iOS-only',
      );
      expect(
        await pumpGlass(tester, glass: true, enabled: false),
        isFalse,
        reason: 'the user never opted in',
      );
      expect(
        await pumpGlass(tester, glass: true, reduceTransparency: true),
        isFalse,
        reason: 'reduce transparency is not a preference to argue with',
      );
      expect(
        await pumpGlass(tester, glass: true, highContrast: true),
        isFalse,
        reason: 'nor is high contrast',
      );
    });
  });
}
