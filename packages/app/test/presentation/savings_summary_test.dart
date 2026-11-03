@TestOn('vm')
library;

import 'package:app/background/live_activity.dart';
import 'package:app/presentation/best_hours/cubit/appliances/appliances_cubit.dart';
import 'package:app/presentation/best_hours/cubit/best_hours_cubit.dart';
import 'package:app/presentation/best_hours/cubit/countdown/countdown_cubit.dart';
import 'package:app/presentation/best_hours/cubit/runs/runs_cubit.dart';
import 'package:app/presentation/best_hours/models/run_log.dart';
import 'package:app/presentation/best_hours/view/best_hours_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

import '../helpers/repository_harness.dart';

void main() {
  late RepositoryHarness harness;
  late PreferencesDataSource preferences;
  late BestHoursCubit best;

  final dayStart = DateTime(2026, 8, 2);

  tearDown(() => harness.close());

  Future<void> pump(WidgetTester tester) async {
    await tester.runAsync(() async {
      harness = RepositoryHarness();
      preferences = MemoryPreferences();
      await harness.seed(
        intervalsFrom(
          ['0.30', '0.30', '0.05', '0.05', '0.30', '0.30'],
          from: dayStart,
        ),
      );
      best = BestHoursCubit(harness.repository);
      await best.load(now: dayStart);
    });

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MultiBlocProvider(
          providers: [
            BlocProvider.value(value: best),
            BlocProvider(create: (_) => AppliancesCubit(preferences)),
            BlocProvider(create: (_) => CountdownCubit(const LiveActivity())),
            BlocProvider(create: (_) => RunsCubit(preferences)),
          ],
          child: const BestHoursView(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('nothing is claimed until something has been run', (
    tester,
  ) async {
    await pump(tester);

    // A card reading "0 runs, 0.00 saved" on a fresh install is an
    // accusation, so there is no card at all.
    expect(find.text('This month'), findsNothing);
    expect(find.text('I ran it'), findsOneWidget);
  });

  testWidgets('recording a run totals it, and stores it', (tester) async {
    await pump(tester);

    await tester.ensureVisible(find.text('I ran it'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('I ran it'));
    await tester.pumpAndSettle();

    // Stored, not just drawn: a month that forgets on relaunch is not a
    // record of anything.
    expect(preferences.runs, hasLength(1));
    // The card sits under the alternatives, so on a test viewport it is below
    // the fold and not built until the list has been scrolled to it.
    await tester.dragUntilVisible(
      find.text('This month'),
      find.byType(CustomScrollView),
      const Offset(0, -200),
    );
    await tester.pumpAndSettle();

    expect(find.text('This month'), findsOneWidget);
    // One run is not "1 runs": the string pluralises now.
    expect(find.text('1 run recorded'), findsOneWidget);
  });

  testWidgets('the same window cannot be counted twice', (tester) async {
    await pump(tester);

    await tester.ensureVisible(find.text('I ran it'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('I ran it'));
    await tester.pumpAndSettle();

    expect(find.text('Recorded'), findsOneWidget);

    // Pressed again, on what is now an inert button. The same wash checked
    // twice is still one wash.
    await tester.tap(find.text('Recorded'), warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(preferences.runs, hasLength(1));
  });
}
