@TestOn('vm')
library;

import 'package:app/presentation/dashboard/widgets/cheapest_today.dart';
import 'package:app/presentation/dashboard/widgets/tomorrow_tile.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

import '../helpers/repository_harness.dart';

/// The two tiles under the curve, side by side on a phone, in every language
/// the app ships and at the largest text size they share a row at.
///
/// The tomorrow tile carries the longest new strings on the screen: "Sobald
/// die Preise für morgen veröffentlicht sind" in half of a 390 point phone.
void main() {
  final from = DateTime.utc(2026, 8, 2);
  final today = intervalsFrom(['0.20000', '0.20000'], from: from);
  final tomorrow = intervalsFrom(['0.15000', '0.15000'], from: from);

  for (final locale in AppLocalizations.supportedLocales) {
    for (final scale in [1.0, 1.4]) {
      for (final next in [const <Never>[], tomorrow]) {
        final published = next.isNotEmpty ? 'published' : 'pending';
        testWidgets('$locale at ${scale}x, $published', (tester) async {
          tester.view
            ..physicalSize = const Size(390, 844)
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
                ).copyWith(textScaler: TextScaler.linear(scale)),
                child: Scaffold(
                  body: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 12,
                        children: [
                          Expanded(
                            child: CheapestToday(
                              amount: Decimal.parse('0.05600'),
                              taxed: null,
                              period: '14-15h',
                            ),
                          ),
                          Expanded(
                            child: TomorrowTile(today: today, tomorrow: next),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );

          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
