import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  group('SystemState', () {
    testWidgets('shows the message and the action', (tester) async {
      var retried = false;
      await tester.pumpWidget(
        host(
          SystemState(
            message: 'Something went wrong',
            retryLabel: 'Retry',
            onRetry: () => retried = true,
          ),
        ),
      );

      expect(find.text('Something went wrong'), findsOneWidget);
      await tester.tap(find.text('Retry'));
      expect(retried, isTrue);
    });

    testWidgets('omits the button when there is nothing to retry', (
      tester,
    ) async {
      await tester.pumpWidget(host(const SystemState(message: 'No data')));

      expect(find.byType(FilledButton), findsNothing);
    });

    testWidgets('an empty state does not read as an error', (tester) async {
      await tester.pumpWidget(
        host(const SystemState.empty(message: 'No prices for this day')),
      );

      final scheme = Theme.of(
        tester.element(find.byType(SystemState)),
      ).colorScheme;
      final icon = tester.widget<Icon>(find.byType(Icon));
      expect(icon.color, scheme.onSurfaceVariant);
      expect(icon.color, isNot(scheme.error));
    });
  });
}
