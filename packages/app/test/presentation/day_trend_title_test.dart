@TestOn('vm')
library;

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/day_trend/day_trend_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

import '../helpers/repository_harness.dart';

/// The day-trend bar has to say which day it is showing.
///
/// The screen is reached two ways: from the dashboard, where it is today's
/// prices, and from the History calendar, where it is whichever day was
/// tapped. Both used to arrive under the same heading, so a day from three
/// weeks ago was indistinguishable from today.
void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  Future<void> pumpTrend(WidgetTester tester, String? localDate) async {
    harness = RepositoryHarness();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BlocProvider(
          create: (_) => PowerbillCubit(harness.repository),
          child: DayTrendView(localDate: localDate),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('titles a day from the calendar with its own date', (
    tester,
  ) async {
    await pumpTrend(tester, '2026-08-09');

    expect(
      find.text('Sun, Aug 9'),
      findsOneWidget,
      reason: 'month first, as English writes a date',
    );
  });

  testWidgets('keeps the dashboard heading for today', (tester) async {
    await pumpTrend(tester, null);

    expect(find.text("The day's prices"), findsOneWidget);
  });
}
