@TestOn('vm')
library;

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/day_trend/widgets/day_prices_sheet.dart';
import 'package:app/presentation/day_trend/widgets/trend_grid.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

import '../helpers/repository_harness.dart';

/// The hourly list is glass beside the chart and solid on the dashboard sheet.
///
/// On the sheet there is nothing behind the list to see through, and the
/// glass drew its own rim a second time, part way down the list, from a frame
/// captured while the sheet was still sliding up.
void main() {
  final rows = intervalsFrom(
    ['0.20669', '0.21000', '0.19000'],
    from: DateTime(2026, 8, 2),
  );

  Future<void> pump(WidgetTester tester, Widget child) async {
    late RepositoryHarness harness;
    late PowerbillCubit cubit;
    await tester.runAsync(() async {
      harness = RepositoryHarness();
      await harness.seed(rows);
      cubit = PowerbillCubit(harness.repository);
      await cubit.localPowerbills('2026-08-02');
    });
    addTearDown(() => tester.runAsync(harness.close));

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.iOS),
        locale: const Locale('en'),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: GlassScope(
          enabled: true,
          child: BlocProvider.value(
            value: cubit,
            child: Scaffold(body: child),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('the dashboard sheet lists the day solid', (tester) async {
    await pump(tester, const DayPricesSheet());

    expect(find.byType(GlassSurface), findsNothing);
    expect(find.byType(GlassSolid), findsOneWidget);
  });

  testWidgets('the list beside the chart keeps its glass', (tester) async {
    await pump(tester, TrendGrid(powerbills: rows));

    expect(find.byType(GlassSurface), findsOneWidget);
  });
}
