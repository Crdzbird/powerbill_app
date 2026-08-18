@TestOn('vm')
library;

import 'package:app/presentation/dashboard/screen/dashboard_screen.dart';
import 'package:app/presentation/dashboard/timer/local_timer.dart';
import 'package:app/presentation/settings/cubit/series/price_series_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

/// Pumps the screen, not the view.
///
/// Every other test here pumps `DashboardView` with a cubit already built, so
/// nothing exercised `DashboardScreen` itself — which is where the providers
/// are wired, and where reading localisations inside `BlocProvider.create`
/// threw "tried to listen to an InheritedWidget in a life-cycle that will
/// never be called again". A crash on the app's first screen, invisible to
/// three hundred passing tests.
void main() {
  testWidgets('builds without listening in a one-shot lifecycle', (
    tester,
  ) async {
    late RepositoryHarness harness;
    await tester.runAsync(() async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(['0.10', '0.30'], from: DateTime.utc(2026, 8, 2, 10)),
      );
    });
    addTearDown(() => tester.runAsync(harness.close));

    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<PowerbillRepository>.value(
            value: harness.repository,
          ),
          RepositoryProvider<LocalTimerDatasource>.value(value: LocalTimer()),
        ],
        // Above the router in the real app, so it is above the screen here.
        child: BlocProvider(
          create: (_) =>
              PriceSeriesCubit(MemoryPreferences(), harness.repository),
          child: const MaterialApp(
            locale: Locale('en'),
            localizationsDelegates: powerbillLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: DashboardScreen(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);

    // The screen fires a tariff-day lookup and runs a clock. Let both settle
    // before tearing the tree down, or the test ends with them in flight.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
