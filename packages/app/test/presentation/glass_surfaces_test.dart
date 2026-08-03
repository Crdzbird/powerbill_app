@TestOn('vm')
library;

import 'dart:async';

import 'package:app/models/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Where the material may and may not go.
///
/// Glass is for floating chrome. Put it on something you read and the content
/// behind shows through the content in front, and both lose. That is not a
/// tuning problem — tinting hard enough to fix it just yields an opaque
/// surface with a backdrop filter still being paid for.
void main() {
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
    expect(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.byType(Glass),
      ),
      findsNothing,
      reason: 'a sheet is a reading surface, not floating chrome',
    );
  });

  testWidgets('chrome does take the material', (tester) async {
    await tester.pumpWidget(
      host(glass: true, child: const Glass(child: Text('bar'))),
    );
    await tester.pump();

    expect(find.byType(BackdropFilter), findsOneWidget);
  });

  testWidgets('and drops it when the material is off', (tester) async {
    await tester.pumpWidget(
      host(glass: false, child: const Glass(child: Text('bar'))),
    );
    await tester.pump();

    expect(find.byType(BackdropFilter), findsNothing);
  });
}
