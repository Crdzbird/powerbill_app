@TestOn('vm')
library;

import 'package:app/presentation/compare/widgets/source_metric.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

Widget host(Widget child) => MaterialApp(
  locale: const Locale('es'),
  localizationsDelegates: powerbillLocalizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  group('a price the server rendered', () {
    testWidgets('is shown verbatim, never re-formatted', (tester) async {
      await tester.pumpWidget(
        host(
          TextAmountNoTax.amount(
            amount: Decimal.parse('0.23052'),
            label: '0,23052 €/kWh',
          ),
        ),
      );

      // The comma, the five decimals and the unit are all the server's. A
      // client that rounded to two would print "0,23 €" beside the server's
      // own rendering elsewhere, and the pair would read as bad data.
      expect(find.textContaining('0,23052 €/kWh'), findsOneWidget);
      expect(find.textContaining('0.23052'), findsNothing);
    });

    testWidgets('a compared figure is set at three decimals', (tester) async {
      await tester.pumpWidget(
        host(
          SourceMetric(
            label: 'Media',
            value: Decimal.parse('0.13208'),
            unit: 'EUR/kWh',
            emphasised: true,
          ),
        ),
      );

      expect(
        find.textContaining('0,132'),
        findsOneWidget,
        reason: 'three decimals, in the separator of the language on screen',
      );
      expect(find.textContaining('0,13208'), findsNothing);
      expect(
        find.text('EUR/kWh'),
        findsOneWidget,
        reason: 'the unit once, under the average',
      );
    });

    testWidgets('falls back to formatting when absent', (tester) async {
      // Rows cached before the column existed carry no label. Blank would be
      // a regression; the old client rendering is the floor.
      await tester.pumpWidget(
        host(TextAmountNoTax.amount(amount: Decimal.parse('0.23052'))),
      );

      expect(
        find.textContaining('0,23052'),
        findsOneWidget,
        reason: 'formatted in the separator of the language on screen',
      );
    });
  });

  group('a price that does not exist', () {
    testWidgets('shows no number and no bare unit', (tester) async {
      await tester.pumpWidget(
        host(
          const SourceMetric(
            label: 'Media',
            value: null,
            unit: 'EUR/kWh',
          ),
        ),
      );

      // "nothing published" — never 0 €/kWh, and never a unit on its own,
      // which reads as a price of zero to anyone skimming.
      expect(find.text('-'), findsOneWidget);
      expect(find.text('EUR/kWh'), findsNothing);
      expect(find.textContaining('0,00'), findsNothing);
    });
  });
}
