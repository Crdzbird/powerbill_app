@TestOn('vm')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The rule three screens hang on: Best hours, Compare and Charge all put
/// their tail beside them through this, and all three overflowed when it split
/// a width it should not have.
void main() {
  Future<void> pumpAt(WidgetTester tester, double width) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: width,
              child: const SplitBody(
                primary: [Text('what you came for')],
                secondary: [Text('the tail')],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Offset at(WidgetTester tester, String label) =>
      tester.getTopLeft(find.text(label));

  group('SplitBody', () {
    testWidgets('stacks below the split width', (tester) async {
      await pumpAt(tester, 719);

      expect(
        at(tester, 'the tail').dy,
        greaterThan(at(tester, 'what you came for').dy),
        reason: 'one column, in the order they were given',
      );
    });

    testWidgets('divides at the split width and above', (tester) async {
      for (final width in [720.0, 900.0, 1200.0]) {
        await pumpAt(tester, width);

        final primary = at(tester, 'what you came for');
        final secondary = at(tester, 'the tail');
        expect(
          secondary.dx,
          greaterThan(primary.dx),
          reason: 'two columns at ${width.toInt()}',
        );
        expect(secondary.dy, primary.dy);
      }
    });

    testWidgets('measures itself, not the window', (tester) async {
      // The navigation rail takes its share of a tablet before the body sees
      // any of it, so a 667 point landscape phone offers 584 here. Deciding
      // from the window would have split that into columns of 284.
      tester.view
        ..physicalSize = const Size(667, 375)
        ..devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await pumpAt(tester, 584);

      expect(
        at(tester, 'the tail').dy,
        greaterThan(at(tester, 'what you came for').dy),
      );
    });

    testWidgets('caps a divided body and leaves a handset alone', (
      tester,
    ) async {
      // Asserted inside the build rather than from a captured context: an
      // element from an earlier pump is deactivated by the next one and then
      // answers for whatever the view says now, so the phone case quietly
      // measured the tablet.
      for (final (size, expected) in [
        (const Size(390, 844), null),
        (const Size(1024, 1366), SplitBody.splitWidth),
      ]) {
        tester.view
          ..physicalSize = size
          ..devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) {
                expect(
                  SplitBody.capFor(context),
                  expected,
                  reason: 'at ${size.width.toInt()} points across',
                );
                return const SizedBox.shrink();
              },
            ),
          ),
        );
      }
    });
  });
}
