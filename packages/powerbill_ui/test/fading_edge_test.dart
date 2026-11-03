import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The fade exists to say a row keeps going past the edge. It was missing at
/// rest, which is the only moment it matters: the state starts at
/// "not scrollable" and every path that recomputed it gave up on the first
/// frame, when the controller has no dimensions yet. So a row of chips sat
/// cut down the middle against a hard edge until somebody scrolled it, and a
/// chip sliced in half reads as a rendering fault rather than an invitation.
void main() {
  Future<FadingEdgeScrollViewState> pumpRow(
    WidgetTester tester, {
    required int items,
  }) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 300,
            height: 48,
            child: FadingEdgeScrollView.fromScrollView(
              child: ListView.builder(
                controller: controller,
                scrollDirection: Axis.horizontal,
                itemCount: items,
                itemBuilder: (_, _) => const SizedBox(width: 120),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return tester.state<FadingEdgeScrollViewState>(
      find.byType(FadingEdgeScrollView),
    );
  }

  testWidgets('a row that overflows fades before it is touched', (
    tester,
  ) async {
    final state = await pumpRow(tester, items: 6);
    expect(
      state.fadesAtEnd,
      isTrue,
      reason: 'the chip at the edge is cut, not faded',
    );
  });

  testWidgets('a row that fits does not fade', (tester) async {
    final state = await pumpRow(tester, items: 2);
    expect(
      state.fadesAtEnd,
      isFalse,
      reason: 'nothing is past the edge to invite anyone to',
    );
  });
}
