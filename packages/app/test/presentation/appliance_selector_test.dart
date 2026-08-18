@TestOn('vm')
library;

import 'package:app/presentation/best_hours/cubit/appliances/appliances_cubit.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_store.dart';
import 'package:app/presentation/best_hours/widgets/appliance_chip.dart';
import 'package:app/presentation/best_hours/widgets/appliance_editor_sheet.dart';
import 'package:app/presentation/best_hours/widgets/appliance_selector.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

void main() {
  late PreferencesDataSource preferences;
  late Appliance selected;

  setUp(() {
    preferences = MemoryPreferences();
    selected = Appliance.initial;
  });

  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BlocProvider(
          create: (_) => AppliancesCubit(preferences),
          child: Scaffold(
            body: StatefulBuilder(
              builder: (_, setState) => ApplianceSelector(
                selected: selected,
                onSelected: (it) => setState(() => selected = it),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  /// Scrolls the row to whatever is asked for.
  ///
  /// The row is horizontal and there is never room for every chip, which is
  /// the whole reason it scrolls. In an 800pt test viewport the way to add one
  /// sits past the right edge, so nothing after the fifth chip can be tapped
  /// without dragging first.
  Future<void> reveal(WidgetTester tester, Finder target) =>
      tester.scrollUntilVisible(
        target,
        200,
        scrollable: find.byType(Scrollable).first,
      );

  /// Fills the sheet in and presses Save.
  Future<void> describe(
    WidgetTester tester, {
    required String name,
    String watts = '1200',
  }) async {
    await tester.enterText(find.byType(TextField).first, name);
    await tester.enterText(find.byType(TextField).last, watts);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
  }

  testWidgets('the five the app ships, and a way to add another', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('Washing machine'), findsOneWidget);

    await reveal(tester, find.byType(AddApplianceChip));

    expect(find.text('Add'), findsOneWidget);
  });

  testWidgets('what somebody adds becomes a chip they can pick', (
    tester,
  ) async {
    await pump(tester);

    await reveal(tester, find.byType(AddApplianceChip));
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.byType(ApplianceEditorSheet), findsOneWidget);

    await describe(tester, name: 'Bread maker');

    await reveal(tester, find.text('Bread maker'));

    expect(find.text('Bread maker'), findsOneWidget);
    // Stored, not just drawn: a chip that vanishes on the next launch is not
    // an appliance somebody owns.
    expect(preferences.customAppliances.single.watts, 1200);
  });

  testWidgets('Save waits until there is something to save', (tester) async {
    await pump(tester);
    await reveal(tester, find.byType(AddApplianceChip));
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    Widget save() => tester.widget(
      find.ancestor(
        of: find.text('Save'),
        matching: find.byWidgetPredicate((it) => it is ButtonStyleButton),
      ),
    );
    expect((save() as ButtonStyleButton).onPressed, isNull);

    await tester.enterText(find.byType(TextField).first, 'Kettle');
    await tester.pumpAndSettle();

    expect((save() as ButtonStyleButton).onPressed, isNotNull);
  });

  testWidgets('a long press takes one away, and only the added ones', (
    tester,
  ) async {
    await preferences.addAppliance(
      const Appliance(name: 'Oven', duration: Duration(hours: 1), watts: 2000),
    );
    await pump(tester);

    await tester.longPress(find.text('Washing machine'));
    await tester.pumpAndSettle();
    await reveal(tester, find.text('Oven'));
    expect(find.text('Oven'), findsOneWidget);

    await tester.longPress(find.text('Oven'));
    await tester.pumpAndSettle();

    expect(find.text('Oven'), findsNothing);
    expect(preferences.customAppliances, isEmpty);
  });
}
