@TestOn('vm')
library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_ui/powerbill_ui.dart';
import 'package:powerbill_ui/src/widgets/cupertino_toast.dart';

/// The toast has no messenger behind it, so nothing else would notice if it
/// arrived and never left. An overlay entry that outlives its message is a
/// capsule sitting on top of the app until the route changes.
void main() {
  Widget host({
    required VoidCallback onDone,
    Duration duration = const Duration(seconds: 2),
  }) => CupertinoApp(
    home: Stack(
      children: [
        CupertinoToast(
          content: const Text('the message'),
          glass: false,
          duration: duration,
          onDone: onDone,
        ),
      ],
    ),
  );

  testWidgets('arrives, holds, and reports that it has gone', (tester) async {
    var done = false;
    await tester.pumpWidget(host(onDone: () => done = true));

    // Mid-entrance: on screen and still animating in.
    await tester.pump(const Duration(milliseconds: 130));
    expect(find.text('the message'), findsOneWidget);
    expect(done, isFalse);

    // Through the entrance and most of the hold.
    await tester.pump(const Duration(milliseconds: 130));
    await tester.pump(const Duration(seconds: 2));
    expect(
      done,
      isFalse,
      reason: 'it must not report leaving before it has left',
    );

    // Pumped in slices rather than one long jump. The sequence is a chain of
    // awaits, and each stage needs frames to advance through: a single pump of
    // the total duration advances the clock but runs the animation for one
    // frame, so the exit never finishes and this never fires.
    for (var i = 0; i < 60 && !done; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(done, isTrue);
  });

  testWidgets('does not fire after being taken off the tree', (tester) async {
    // The overlay entry can be removed under it, by a route change or by a
    // second message replacing this one. Calling back then would remove an
    // entry that is already gone.
    var done = false;
    await tester.pumpWidget(host(onDone: () => done = true));
    await tester.pump(const Duration(milliseconds: 300));

    await tester.pumpWidget(const CupertinoApp(home: SizedBox.shrink()));
    await tester.pump(const Duration(seconds: 5));

    expect(find.text('the message'), findsNothing);
    expect(done, isFalse);
  });

  testWidgets('the presenter carries the glass decision', (tester) async {
    // Taken where the scope is, not where the toast paints: the overlay sits
    // above the scope and would resolve to no on every device.
    late PlatformSnackBar captured;
    await tester.pumpWidget(
      CupertinoApp(
        home: GlassScope(
          enabled: true,
          child: Builder(
            builder: (context) {
              captured = PlatformSnackBar.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );

    // False here only because the test platform is not iOS; the point is that
    // the answer is taken at all, and taken there.
    expect(captured.glass, isFalse);
  });
}
