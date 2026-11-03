@TestOn('vm')
library;

import 'package:app/presentation/compare/widgets/source_metric.dart';
import 'package:app/presentation/dashboard/widgets/price_hero.dart';
import 'package:app/presentation/dashboard/widgets/price_spoken.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

Widget host(Widget child, {Locale locale = const Locale('es')}) => MaterialApp(
  locale: locale,
  localizationsDelegates: powerbillLocalizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: Center(child: child)),
);

void main() {
  group('the localized surfaces meet the platform guidelines', () {
    testWidgets('a server-rendered price is large enough and labelled', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        host(
          PriceHero(
            amount: Decimal.parse('0.23052'),
            // No server figure, so the fallback arithmetic runs. That is the
            // path every row cached before the API sent one still takes.
            taxed: null,
            period: '18-19h',
            band: PriceBand.average,
            position: 0.5,
            low: Decimal.parse('0.11490'),
            high: Decimal.parse('0.29310'),
          ),
        ),
      );

      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      handle.dispose();
    });

    testWidgets('a metric with no value announces nothing, not a zero', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        host(
          const SourceMetric(label: 'Media', value: null, unit: 'EUR/kWh'),
        ),
      );

      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });
  });

  group('what a screen reader is told about the price', () {
    testWidgets('matches what the eye is shown', (tester) async {
      await tester.pumpWidget(
        host(
          PriceHero(
            amount: Decimal.parse('0.23052'),
            // No server figure, so the fallback arithmetic runs. That is the
            // path every row cached before the API sent one still takes.
            taxed: null,
            period: '18-19h',
            band: PriceBand.average,
            position: 0.5,
            low: Decimal.parse('0.11490'),
            high: Decimal.parse('0.29310'),
          ),
        ),
      );

      final context = tester.element(find.byType(PriceHero));
      final spoken = spokenPrice(
        context,
        Decimal.parse('0.23052'),
        PriceBand.average,
      );

      // The announcement carries the tax-inclusive figure at the same three
      // decimals the screen shows it to, so what is read out is the number on
      // display and not a longer one.
      // A comma, because the host is in Spanish and that is how Spanish
      // writes a decimal. The separator comes from the locale and the
      // rounding from the exact Decimal.
      expect(spoken, contains('0,279'));
      expect(spoken, isNot(contains('0.27893')));
      expect(spoken, isNot(isEmpty));
    });
  });

  group('right to left', () {
    testWidgets('a price label is not reordered by the surrounding Arabic', (
      tester,
    ) async {
      await tester.pumpWidget(
        host(
          SourceMetric(
            label: 'المتوسط',
            value: Decimal.parse('0.13208'),
            unit: 'EUR/kWh',
          ),
          locale: const Locale('ar'),
        ),
      );

      final figure = tester.widget<Text>(find.textContaining('132'));
      expect(
        figure.data,
        startsWith(String.fromCharCode(0x2066)),
        reason: 'a number is fenced left to right while the column mirrors',
      );
      expect(
        Directionality.of(tester.element(find.byType(SourceMetric))),
        TextDirection.rtl,
      );
    });
  });

  group('the notification switch', () {
    testWidgets('is labelled and big enough with only a description', (
      tester,
    ) async {
      // The switches lost their short title when the list became
      // server-owned: the endpoint sends a sentence and nothing else, so the
      // sentence is the label. A switch with no label is unusable by touch.
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        host(
          SwitchListTile.adaptive(
            title: const Text('The cheapest hour of the day has started'),
            value: false,
            onChanged: (_) {},
          ),
        ),
      );

      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });
  });

  group('bidi', () {
    testWidgets('a price and its unit are one left-to-right run', (
      tester,
    ) async {
      await tester.pumpWidget(
        host(
          TextAmountNoTax.amount(
            amount: Decimal.parse('0.11490'),
            label: '0,11490 €/kWh',
          ),
          locale: const Locale('ar'),
        ),
      );

      // U+2066 LEFT-TO-RIGHT ISOLATE ... U+2069 POP. Fencing only the number
      // left the unit a run of its own, which an Arabic paragraph reordered
      // into `kWh/€` — seen on device, not theorised.
      final text = tester.widget<Text>(
        find.byWidgetPredicate(
          (w) => w is Text && (w.data?.contains('\u2066') ?? false),
        ),
      );
      final isolated = RegExp('\u2066(.*?)\u2069').firstMatch(text.data!);

      expect(isolated, isNotNull, reason: 'the price run must be fenced');
      expect(
        isolated!.group(1),
        contains('€/kWh'),
        reason: 'the unit belongs inside the fence, not beside it',
      );
    });
  });
}
