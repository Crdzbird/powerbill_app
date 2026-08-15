@TestOn('vm')
library;

import 'dart:async';

import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/single_route.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Where the material may and may not go.
///
/// Glass is for floating chrome. Put it on something you read and the content
/// behind shows through the content in front, and both lose. That is not a
/// tuning problem — tinting hard enough to fix it just yields an opaque
/// surface with a backdrop filter still being paid for.
void main() {
  // Both sheet tests use the same key, and the open-route registry is static
  // and outlives a test — so without this the second one is handed the first
  // one's sheet and asserts against a widget tree from the previous test.
  setUp(SingleRoute.reset);

  // GlassScope gates on the platform as well as the setting, so the host has
  // to claim iOS or nothing renders glass and the tests pass for the wrong
  // reason.
  Widget host({required bool glass, required Widget child}) => MaterialApp(
    theme: ThemeData(platform: TargetPlatform.iOS),
    home: GlassScope(
      enabled: glass,
      child: Scaffold(body: Builder(builder: (_) => child)),
    ),
  );

  testWidgets('a sheet stays solid even with the material on', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      host(
        glass: true,
        child: Builder(
          builder: (context) {
            ctx = context;
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    unawaited(
      ctx.showSheet(
        const ValueKey('sheet'),
        child: const Text('a list you are meant to read'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('a list you are meant to read'), findsOneWidget);
    // The material, not the renderer. Every sheet is wrapped in `Glass` now
    // that the material is opt-in per call site — what matters is that a
    // caller who asked for nothing still gets the solid branch. Asserting on
    // `Glass` itself would pass only until the wrapper moved, which is the
    // coupling the shader swap already caught once.
    expect(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.byType(GlassSurface),
      ),
      findsNothing,
      reason: 'a sheet is a reading surface unless its caller says otherwise',
    );
  });

  testWidgets('a sheet that asks for the material gets it', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      host(
        glass: true,
        child: Builder(
          builder: (context) {
            ctx = context;
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    unawaited(
      ctx.showSheet(
        const ValueKey('sheet'),
        // What the consent and cue prompts pass: short prose, nothing behind
        // it to bleed through.
        glass: true,
        child: const Text('a sentence or two'),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.byType(GlassSurface),
      ),
      findsOneWidget,
    );
  });

  testWidgets('chrome does take the material', (tester) async {
    await tester.pumpWidget(
      host(glass: true, child: const Glass(child: Text('bar'))),
    );
    await tester.pump();

    expect(find.byType(GlassSurface), findsOneWidget);
  });

  testWidgets('and drops it when the material is off', (tester) async {
    await tester.pumpWidget(
      host(glass: false, child: const Glass(child: Text('bar'))),
    );
    await tester.pump();

    expect(find.byType(GlassSurface), findsNothing);
  });

  testWidgets('a bar clears its own background so glass shows', (
    tester,
  ) async {
    // Glass behind an opaque bar is an expensive no-op: the filter runs and
    // nothing of it is ever visible. Both of Material's opaque layers have to
    // go — the background and the surface tint that rises on scroll.
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.iOS),
        home: const GlassScope(
          enabled: true,
          child: Scaffold(
            appBar: GlassAppBar(title: Text('forecast')),
            body: SizedBox.shrink(),
          ),
        ),
      ),
    );
    await tester.pump();

    final bar = tester.widget<AppBar>(find.byType(AppBar));
    expect(bar.backgroundColor, Colors.transparent);
    expect(bar.surfaceTintColor, Colors.transparent);
    expect(find.byType(GlassSurface), findsOneWidget);
  });

  testWidgets('and keeps it when the material is off', (tester) async {
    // Untouched, not swapped for the solid fallback: a bar on a platform that
    // never had glass must render exactly as it did before.
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.iOS),
        home: const GlassScope(
          // Explicit, because the assertion is about this being off.
          // ignore: avoid_redundant_argument_values
          enabled: false,
          child: Scaffold(
            appBar: GlassAppBar(title: Text('forecast')),
            body: SizedBox.shrink(),
          ),
        ),
      ),
    );
    await tester.pump();

    final bar = tester.widget<AppBar>(find.byType(AppBar));
    expect(bar.backgroundColor, isNull);
    expect(bar.surfaceTintColor, isNull);
    expect(find.byType(GlassSurface), findsNothing);
  });

  // AppBar derives the status-bar icon colour from its own background, and a
  // transparent one reads as dark — so it chose white icons and put them on
  // light glass, where they disappeared. Only visible by running it.
  //
  // Two tests rather than a loop: pumping a second MaterialApp with the same
  // shape reuses elements, and the bar kept the first theme's answer.
  for (final (brightness, expected) in [
    (Brightness.light, Brightness.dark),
    (Brightness.dark, Brightness.light),
  ]) {
    testWidgets('status bar icons stay legible in $brightness', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            platform: TargetPlatform.iOS,
            brightness: brightness,
          ),
          home: const GlassScope(
            enabled: true,
            child: Scaffold(
              appBar: GlassAppBar(title: Text('forecast')),
              body: SizedBox.shrink(),
            ),
          ),
        ),
      );
      await tester.pump();

      final bar = tester.widget<AppBar>(find.byType(AppBar));
      expect(
        bar.systemOverlayStyle?.statusBarIconBrightness,
        expected,
        reason: 'icons vanish on a $brightness backdrop',
      );
    });
  }
}
