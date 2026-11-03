@TestOn('vm')
library;

import 'package:app/presentation/powerbill_tabholder/widget/powerbill_nav_bar.dart';
import 'package:app/presentation/powerbill_tabholder/widget/powerbill_tab_bars.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The tab bar is the one part of the app that is on screen whatever else is,
/// and both platforms' versions take a fixed height that does not grow with
/// the label under the glyph. At the largest accessibility size it overflowed
/// and clipped all three labels.
void main() {
  Future<void> pumpBar(
    WidgetTester tester, {
    required double textScale,
    Locale locale = const Locale('en'),
  }) async {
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
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: const Scaffold(bottomNavigationBar: PowerbillNavBar()),
        ),
      ),
    );
    await tester.pump();
  }

  for (final scale in [1.0, 2.0, 3.0, 4.0]) {
    testWidgets('the tab bar holds at ${scale}x', (tester) async {
      await pumpBar(tester, textScale: scale);
      expect(
        tester.takeException(),
        isNull,
        reason: 'the bar overflowed at ${scale}x',
      );
    });
  }

  testWidgets('and in the language with the longest labels', (tester) async {
    // "Mejores horas" and "Comparar" against "Best hours" and "Compare".
    await pumpBar(tester, textScale: 3, locale: const Locale('es'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('it grows with the text and then stops', (tester) async {
    // Growing without limit would hand a third of a phone to the chrome.
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(8)),
          child: Builder(
            builder: (context) => Text('${tabBarHeight(context, 50)}'),
          ),
        ),
      ),
    );

    expect(find.text('100.0'), findsOneWidget);
  });
}
