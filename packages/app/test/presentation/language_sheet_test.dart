@TestOn('vm')
library;

import 'package:app/presentation/settings/widgets/language/language_bottomsheet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The sheet offers the device's languages first, then the rest of the app's.
///
/// It used to be built from the device's preferred languages alone, keeping
/// only those with a region. A phone set to plain English, as the iOS
/// simulator is, reported no region and the sheet opened empty; a phone with
/// one language could only ever pick that one.
void main() {
  testWidgets('lists every shipped language whatever the device asks for', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const [Locale('fr')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en', 'EN'),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: LanguageBottomSheet()),
      ),
    );
    await tester.pumpAndSettle();

    final rows = find.byType(PlatformTile);
    expect(rows, findsWidgets);
    expect(
      find.descendant(of: rows.first, matching: find.text('France')),
      findsOneWidget,
      reason: 'the device asks for French, so it leads',
    );
    await tester.scrollUntilVisible(
      find.text('Ukraine'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Ukraine'), findsOneWidget);
  });
}
