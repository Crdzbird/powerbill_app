@TestOn('vm')
library;

import 'package:app/presentation/dashboard/widgets/band_headline.dart';
import 'package:app/presentation/dashboard/widgets/price_hero.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The first screen, given the data and the settings it will actually meet.
///
/// Spain's wholesale prices go below zero on a sunny day, the band word is
/// one word in English and four in Spanish, Arabic reads the other way, and
/// the accessibility text sizes go past four times. Each of those is a
/// Tuesday, not an edge case, and the headline is set at display size where
/// there is least room to absorb any of them.
void main() {
  Future<void> pumpHero(
    WidgetTester tester, {
    required Decimal amount,
    required Decimal low,
    required Decimal high,
    PriceBand band = PriceBand.cheap,
    Locale locale = const Locale('en'),
    double textScale = 1.0,
    Size size = const Size(390, 844),
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData.fromView(
            tester.view,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: Scaffold(
            // Scrollable, as the dashboard is: at four times the text size
            // the hero is taller than a phone, and there it scrolls rather
            // than being clipped. What is under test here is the hero, not
            // the viewport it is given.
            body: SingleChildScrollView(
              child: PriceHero(
                amount: amount,
                taxed: null,
                period: '13-14h',
                band: band,
                position: 0,
                low: low,
                high: high,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  group('a day that goes below zero', () {
    testWidgets('keeps the sign at headline size', (tester) async {
      await pumpHero(
        tester,
        amount: Decimal.parse('-0.00400'),
        low: Decimal.parse('-0.02000'),
        high: Decimal.parse('0.30000'),
      );

      expect(tester.takeException(), isNull);
      expect(
        find.textContaining('-0.005'),
        findsWidgets,
        reason: 'the taxed figure of a negative price is also negative',
      );
    });

    testWidgets('and at the ends of the scale', (tester) async {
      // Both ends below zero: a whole afternoon paid to take power away.
      await pumpHero(
        tester,
        amount: Decimal.parse('-0.01000'),
        low: Decimal.parse('-0.02000'),
        high: Decimal.parse('-0.00100'),
      );

      expect(tester.takeException(), isNull);
      // The ends of the scale are already taxed where this is fed from the
      // day, and the widget renders what it is given.
      expect(find.textContaining('-0.020'), findsWidgets);
    });
  });

  group('the band word in every language the app ships', () {
    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('$locale survives the longest band at display size', (
        tester,
      ) async {
        for (final band in PriceBand.values) {
          await pumpHero(
            tester,
            amount: Decimal.parse('0.20000'),
            low: Decimal.parse('0.10000'),
            high: Decimal.parse('0.30000'),
            band: band,
            locale: locale,
          );
          expect(
            tester.takeException(),
            isNull,
            reason: '$locale overflowed on ${band.name}',
          );
          expect(find.byType(BandHeadline), findsOneWidget);
        }
      });
    }
  });

  group('right to left', () {
    testWidgets('mirrors the hero without turning the figures round', (
      tester,
    ) async {
      await pumpHero(
        tester,
        amount: Decimal.parse('0.20000'),
        low: Decimal.parse('-0.01000'),
        high: Decimal.parse('0.30000'),
        locale: const Locale('ar'),
      );

      expect(tester.takeException(), isNull);
      expect(
        Directionality.of(tester.element(find.byType(PriceHero))),
        TextDirection.rtl,
      );
      // U+2066 LEFT-TO-RIGHT ISOLATE, built rather than written: a literal
      // one turns the rest of this file round for anyone reading it. Without
      // the fence an Arabic paragraph reorders a price and its sign.
      expect(find.textContaining(String.fromCharCode(0x2066)), findsWidgets);
    });
  });

  group('the accessibility text sizes', () {
    for (final scale in [2.0, 3.0, 4.0, 5.0]) {
      testWidgets('the hero holds at ${scale}x', (tester) async {
        await pumpHero(
          tester,
          amount: Decimal.parse('-0.00400'),
          low: Decimal.parse('-0.02000'),
          high: Decimal.parse('0.30000'),
          band: PriceBand.above,
          locale: const Locale('es'),
          textScale: scale,
        );

        expect(
          tester.takeException(),
          isNull,
          reason: 'clipped or overflowed at ${scale}x',
        );
      });
    }
  });
}
