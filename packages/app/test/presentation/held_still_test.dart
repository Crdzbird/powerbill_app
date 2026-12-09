import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/widgets/held_still.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

Widget _placeholder({required bool still}) => MaterialApp(
  home: HeldStill(
    still: still,
    child: Builder(
      builder: (context) => const SizedBox(width: 40, height: 10).shimmer(
        context,
      ),
    ),
  ),
);

void main() {
  testWidgets('a loading placeholder sweeps', (tester) async {
    await tester.pumpWidget(_placeholder(still: false));

    expect(find.byType(Shimmer), findsOneWidget);
  });

  testWidgets('a failed load placeholder holds still and dims', (
    tester,
  ) async {
    await tester.pumpWidget(_placeholder(still: true));

    expect(find.byType(Shimmer), findsNothing);
    expect(find.byType(Opacity), findsOneWidget);
    expect(tester.hasRunningAnimations, isFalse);
  });
}
