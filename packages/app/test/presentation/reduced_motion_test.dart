@TestOn('vm')
library;

import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/compare/widgets/compare_skeleton.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

/// Four screens hold a full-page skeleton while they load, so the sweep
/// across them is the largest movement in the app and the clearest case
/// Reduce Motion exists for.
void main() {
  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    required bool stillness,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: stillness),
          child: Scaffold(body: child),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
  }

  testWidgets('a loading screen holds still when asked to', (tester) async {
    await pump(tester, const CompareSkeleton(), stillness: true);

    expect(find.byType(Shimmer), findsNothing);
    expect(
      find.byType(Opacity),
      findsWidgets,
      reason: 'a still placeholder at full strength reads as real content',
    );
  });

  testWidgets('and sweeps when nobody has asked it not to', (tester) async {
    await pump(tester, const CompareSkeleton(), stillness: false);

    expect(
      find.byType(Shimmer),
      findsOneWidget,
      reason: 'the control case has to actually sweep',
    );
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the extension is what decides, not each screen', (
    tester,
  ) async {
    // Every skeleton in the app goes through `shimmer`, so this is the one
    // place the decision has to be made, and the one place to assert it.
    await pump(
      tester,
      Builder(builder: (context) => const Text('x').shimmer(context)),
      stillness: true,
    );
    expect(find.byType(Shimmer), findsNothing);
  });
}
