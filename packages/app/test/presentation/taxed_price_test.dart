@TestOn('vm')
library;

import 'package:app/models/extensions/price_extension.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the server figure is shown, not one worked out here', (
    tester,
  ) async {
    // Deliberately not 0.20000 * 1.21. If the client recomputed, this is the
    // number that would not appear.
    await pump(
      tester,
      TextAmountTax.amount(
        amount: Decimal.parse('0.20000'),
        taxed: Decimal.parse('0.21000'),
      ),
    );

    expect(find.textContaining('0.21000'), findsOneWidget);
    expect(find.textContaining('0.24200'), findsNothing);
  });

  testWidgets('without one, the client works it out', (tester) async {
    // Rows cached before the API sent the pair still have to render.
    await pump(tester, TextAmountTax.amount(amount: Decimal.parse('0.20000')));

    expect(find.textContaining('0.24200'), findsOneWidget);
  });

  group('reading the stored pair', () {
    PowerbillEntity row({String withTax = ''}) => intervalsFrom(
      ['0.20000'],
      from: DateTime.utc(2026, 8, 1, 22),
    ).first.copyWith(amountWithTax: withTax);

    test('an empty column is no answer rather than zero', () {
      // Two things arrive empty and they mean opposite things: a row cached
      // before the column existed, and a wholesale row that carries no
      // consumer tax at all. Zero would read as free power for both.
      expect(row().valueWithTax, isNull);
    });

    test('a stored figure is exact', () {
      expect(row(withTax: '0.24205').valueWithTax, Decimal.parse('0.24205'));
    });

    test('an unparseable figure is no answer, not a crash', () {
      expect(row(withTax: 'not a price').valueWithTax, isNull);
    });
  });

  group('the fallback rate', () {
    test('is still exactly 21 per cent', () {
      // Correct today. The point of the change is that it is no longer the
      // only source of the number.
      expect(Decimal.parse('0.20000').withIva, Decimal.parse('0.242'));
    });
  });
}
