@TestOn('vm')
library;

import 'package:app/presentation/best_hours/widgets/best_hours_skeleton.dart';
import 'package:app/presentation/charge/widgets/charge_skeleton.dart';
import 'package:app/presentation/compare/widgets/compare_skeleton.dart';
import 'package:app/presentation/history/widgets/history_skeleton.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A centred spinner says that something is happening and nothing about what,
/// and then the content arrives and the screen jumps from one shape to a
/// completely different one. Four screens did that. Each holds the shape it
/// is about to have now, so what a reader waits in front of is the layout.
void main() {
  Future<void> pump(WidgetTester tester, Widget skeleton) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MaterialApp(home: Scaffold(body: skeleton)));
    await tester.pump(const Duration(milliseconds: 200));
  }

  const skeletons = <String, Widget>{
    'Compare': CompareSkeleton(),
    'Best hours': BestHoursSkeleton(),
    'History': HistorySkeleton(),
    'Charge': ChargeSkeleton(),
  };

  for (final MapEntry(key: name, value: skeleton) in skeletons.entries) {
    testWidgets('$name holds the shape rather than spinning', (tester) async {
      await pump(tester, skeleton);

      expect(tester.takeException(), isNull);
      expect(
        find.byType(SkeletonBlock),
        findsWidgets,
        reason: '$name draws nothing while it loads',
      );
      expect(
        find.byType(CircularProgressIndicator),
        findsNothing,
        reason: '$name still spins',
      );
    });
  }

  testWidgets('a skeleton survives the largest text size', (tester) async {
    // Every block is a fixed height, so the risk is the opposite of the usual
    // one: the shapes stay put while the real content grows past them. What
    // must not happen is an overflow in the skeleton itself.
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData.fromView(
            tester.view,
          ).copyWith(textScaler: const TextScaler.linear(4)),
          child: const Scaffold(body: HistorySkeleton()),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));

    expect(tester.takeException(), isNull);
  });
}
