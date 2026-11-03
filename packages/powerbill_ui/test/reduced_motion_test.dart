@TestOn('vm')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Reduce Motion is not a preference about taste. It is set by people for
/// whom movement on a screen causes nausea or migraine, so a thing that keeps
/// sliding past it is not a rough edge.
void main() {
  Future<ScrollableState> pumpMarquee(
    WidgetTester tester, {
    required bool stillness,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: stillness),
          child: const Scaffold(
            body: Center(
              child: SizedBox(
                width: 80,
                child: MarqueeText(
                  startPauseDuration: Duration(milliseconds: 50),
                  child: Text('a line far longer than eighty points of room'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    return tester.state<ScrollableState>(find.byType(Scrollable).first);
  }

  testWidgets('text that does not fit still does not move', (tester) async {
    final scrollable = await pumpMarquee(tester, stillness: true);
    await tester.pump(const Duration(seconds: 2));

    expect(
      scrollable.position.pixels,
      0,
      reason: 'the marquee scrolled anyway',
    );
  });

  testWidgets('and moves when nobody has asked it not to', (tester) async {
    final scrollable = await pumpMarquee(tester, stillness: false);
    await tester.pump(const Duration(seconds: 1));

    expect(
      scrollable.position.pixels,
      greaterThan(0),
      reason: 'the control case has to actually scroll, or the test above '
          'passes for the wrong reason',
    );
    // The animation never settles on its own, so end it here rather than
    // leaving a pending timer behind.
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
