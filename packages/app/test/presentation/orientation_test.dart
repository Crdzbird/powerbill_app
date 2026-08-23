@TestOn('vm')
library;

import 'package:app/background/live_activity.dart';
import 'package:app/presentation/best_hours/cubit/appliances/appliances_cubit.dart';
import 'package:app/presentation/best_hours/cubit/best_hours_cubit.dart';
import 'package:app/presentation/best_hours/cubit/countdown/countdown_cubit.dart';
import 'package:app/presentation/best_hours/cubit/runs/runs_cubit.dart';
import 'package:app/presentation/best_hours/view/best_hours_view.dart';
import 'package:app/presentation/charge/cubit/charge_cubit.dart';
import 'package:app/presentation/charge/view/charge_view.dart';
import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/compare/cubit/verdict/tariff_verdict_cubit.dart';
import 'package:app/presentation/compare/view/compare_view.dart';
import 'package:app/presentation/dashboard/cubit/generation/generation_cubit.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/day_trend/day_trend_view.dart';
import 'package:app/presentation/history/cubit/history_cubit.dart';
import 'package:app/presentation/history/view/history_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

import '../helpers/repository_harness.dart';

/// The viewport shapes a screen has to survive.
///
/// Landscape phone is the demanding one: the usable height roughly halves,
/// which is where an unscrollable column overflows.
const _viewports = <String, Size>{
  'portrait phone': Size(390, 844),
  'landscape phone': Size(844, 390),
  'small landscape phone': Size(667, 375),
  'portrait tablet': Size(834, 1112),
  'landscape tablet': Size(1280, 800),
  // The 11 inch iPad, whose portrait width is the narrowest a two-column
  // layout is ever asked to divide once the navigation rail has taken its
  // share. Splitting that gave columns narrower than a phone, which is where
  // the source headings first overflowed.
  'ipad portrait': Size(820, 1180),
  'ipad landscape': Size(1180, 820),
  // And the 13 inch, where every column is at its widest and the caps are the
  // only thing stopping a line of text running the whole way across.
  'ipad pro portrait': Size(1024, 1366),
  'ipad pro landscape': Size(1366, 1024),
};

Widget _wrap(Widget child) => MaterialApp(
  locale: const Locale('en'),
  localizationsDelegates: powerbillLocalizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: child,
);

/// Renders [child] at [size] and fails on any layout overflow.
///
/// A RenderFlex overflow surfaces as a FlutterError during paint, which
/// `takeException` picks up — the exact failure mode a short landscape
/// viewport provokes.
///
/// Bounded pumps rather than `pumpAndSettle`: these screens sit inside a
/// RefreshIndicator over an always-scrollable viewport, which never reaches a
/// quiescent frame.
Future<void> expectLaysOut(
  WidgetTester tester,
  Widget child,
  Size size,
) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(_wrap(child));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));

  expect(
    tester.takeException(),
    isNull,
    reason: 'overflowed at ${size.width.toInt()}x${size.height.toInt()}',
  );
}

void main() {
  group('Best Hours', () {
    for (final entry in _viewports.entries) {
      testWidgets('lays out on a ${entry.key}', (tester) async {
        // The database and HTTP client are real, so the setup has to run
        // outside the fake-async zone testWidgets installs — otherwise the
        // sqlite futures never complete and the test simply hangs.
        late RepositoryHarness harness;
        late BestHoursCubit cubit;
        final dayStart = DateTime(2026, 8, 2);

        await tester.runAsync(() async {
          harness = RepositoryHarness();
          await harness.seed(
            intervalsFrom(
              ['0.30', '0.30', '0.05', '0.05', '0.30', '0.30'],
              from: dayStart,
            ),
          );
          cubit = BestHoursCubit(harness.repository);
          await cubit.load(now: dayStart);
        });
        addTearDown(() => tester.runAsync(harness.close));

        await expectLaysOut(
          tester,
          MultiBlocProvider(
            providers: [
              BlocProvider.value(value: cubit),
              BlocProvider(create: (_) => AppliancesCubit(MemoryPreferences())),
              // Unsupported here, which is what a test binding reports and
              // what every Android device reports, so the countdown button
              // is simply not in the tree.
              BlocProvider(create: (_) => CountdownCubit(const LiveActivity())),
              BlocProvider(create: (_) => RunsCubit(MemoryPreferences())),
            ],
            child: const BestHoursView(),
          ),
          entry.value,
        );
        expect(find.byType(CustomScrollView), findsWidgets);
      });
    }

    testWidgets('a full day scrolls instead of overflowing', (tester) async {
      late RepositoryHarness harness;
      late BestHoursCubit cubit;
      final dayStart = DateTime(2026, 8, 2);

      await tester.runAsync(() async {
        harness = RepositoryHarness();
        await harness.seed(
          intervalsFrom(List.filled(24, '0.10'), from: dayStart),
        );
        cubit = BestHoursCubit(harness.repository);
        await cubit.load(now: dayStart);
      });
      addTearDown(() => tester.runAsync(harness.close));

      // The shortest viewport in the set.
      await expectLaysOut(
        tester,
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: cubit),
            BlocProvider(create: (_) => AppliancesCubit(MemoryPreferences())),
            BlocProvider(create: (_) => CountdownCubit(const LiveActivity())),
            BlocProvider(create: (_) => RunsCubit(MemoryPreferences())),
          ],
          child: const BestHoursView(),
        ),
        const Size(667, 375),
      );
    });
  });

  group('Compare', () {
    for (final entry in _viewports.entries) {
      testWidgets('lays out on a ${entry.key}', (tester) async {
        late RepositoryHarness harness;
        late CompareCubit cubit;

        await tester.runAsync(() async {
          harness = RepositoryHarness({
            '/api/sources': (
              200,
              envelope([
                {
                  'code': 'ree_pvpc',
                  'name': 'PVPC (Red Electrica REData)',
                  'kind': 'regulated',
                  'unit': 'EUR/kWh',
                  'is_default': true,
                },
                {
                  'code': 'omie_spot',
                  'name': 'Spot market (OMIE, via REData)',
                  'kind': 'wholesale',
                  'unit': 'EUR/kWh',
                  'is_default': false,
                },
              ]),
            ),
            '/api/prices/compare': (
              200,
              envelope([
                {
                  'source': 'ree_pvpc',
                  'count': 24,
                  'min': '0.009',
                  'max': '0.25224',
                  'average': '0.13208',
                },
                {
                  'source': 'omie_spot',
                  'count': 96,
                  'min': '-0.0003',
                  'max': '0.089',
                  'average': '0.0421',
                },
              ]),
            ),
          });
          cubit = CompareCubit(harness.repository);
          await cubit.load(localDate: '2026-08-02');
        });
        addTearDown(() => tester.runAsync(harness.close));

        await expectLaysOut(
          tester,
          MultiBlocProvider(
            providers: [
              BlocProvider.value(value: cubit),
              // No contract entered, which is the state almost every install
              // is in and the one the card has to lay out in.
              BlocProvider(
                create: (_) =>
                    TariffVerdictCubit(harness.repository, MemoryPreferences()),
              ),
              // Never loaded, so the card is absent. That is the state a
              // layout has to survive: REData is a separate service and can
              // be down while the prices are fine.
              BlocProvider(create: (_) => GenerationCubit(harness.repository)),
            ],
            child: const CompareView(),
          ),
          entry.value,
        );
        expect(find.byType(CustomScrollView), findsWidgets);
      });
    }
  });

  group('History', () {
    for (final entry in _viewports.entries) {
      testWidgets('lays out on a ${entry.key}', (tester) async {
        late RepositoryHarness harness;
        late HistoryCubit cubit;

        await tester.runAsync(() async {
          // A full 31-day month, so the grid is at its tallest.
          final rows = <Map<String, Object?>>[];
          var id = 0;
          for (var day = 1; day <= 31; day++) {
            final date = '2026-08-${day.toString().padLeft(2, '0')}';
            for (var hour = 0; hour < 24; hour++) {
              final start = DateTime.utc(2026, 8, day, hour);
              rows.add({
                'id': id++,
                'starts_at': start.toIso8601String(),
                'ends_at': start
                    .add(const Duration(hours: 1))
                    .toIso8601String(),
                'amount': '0.1$day',
                'source': 'ree_pvpc',
                'local_date': date,
                'local_start_time': '00:00',
                'local_end_time': '01:00',
                'hour_label': '',
                'cheapest': false,
              });
            }
          }
          harness = RepositoryHarness({
            '/api/powerbills': (200, envelope(rows)),
          });
          cubit = HistoryCubit(harness.repository);
          await cubit.loadMonth(year: 2026, month: 8, today: '2026-08-02');
        });
        addTearDown(() => tester.runAsync(harness.close));

        await expectLaysOut(
          tester,
          BlocProvider.value(value: cubit, child: const HistoryView()),
          entry.value,
        );
        // A real sliver, not a shrink-wrapped GridView inside a list.
        expect(find.byType(SliverGrid), findsOneWidget);
        expect(find.byType(GridView), findsNothing);
      });
    }
  });

  group('Day trend', () {
    for (final entry in _viewports.entries) {
      testWidgets('lays out on a ${entry.key}', (tester) async {
        // Two layouts, and the switch between them is the point: a phone puts
        // the list on a sheet over the chart, a tablet puts it alongside. Both
        // have to survive every size, including the landscape phone that is a
        // tablet by width and has no height to give a chart.
        late RepositoryHarness harness;
        late PowerbillCubit cubit;

        await tester.runAsync(() async {
          harness = RepositoryHarness();
          await harness.seed(
            intervalsFrom(
              [for (var hour = 0; hour < 24; hour++) '0.${10 + hour}000'],
              from: DateTime(2026, 8, 2),
            ),
          );
          cubit = PowerbillCubit(harness.repository);
          await cubit.localPowerbills('2026-08-02');
        });
        addTearDown(() => tester.runAsync(harness.close));

        await expectLaysOut(
          tester,
          BlocProvider.value(value: cubit, child: const DayTrendView()),
          entry.value,
        );
      });
    }
  });

  group('Charge', () {
    for (final entry in _viewports.entries) {
      testWidgets('lays out on a ${entry.key}', (tester) async {
        late RepositoryHarness harness;
        late ChargeCubit cubit;

        await tester.runAsync(() async {
          harness = RepositoryHarness();
          await harness.seed(
            intervalsFrom(
              [for (var hour = 0; hour < 24; hour++) '0.${10 + hour}000'],
              from: DateTime(2026, 8, 2),
            ),
          );
          cubit = ChargeCubit(harness.repository);
          await cubit.load(now: DateTime(2026, 8, 2));
        });
        addTearDown(() => tester.runAsync(harness.close));

        await expectLaysOut(
          tester,
          BlocProvider.value(value: cubit, child: const ChargeView()),
          entry.value,
        );
      });
    }
  });

  group('scrolling widgets', () {
    testWidgets('the only ListView left is the horizontal preset strip', (
      tester,
    ) async {
      late RepositoryHarness harness;
      late BestHoursCubit cubit;
      final dayStart = DateTime(2026, 8, 2);

      await tester.runAsync(() async {
        harness = RepositoryHarness();
        await harness.seed(intervalsFrom(['0.10', '0.10'], from: dayStart));
        cubit = BestHoursCubit(harness.repository);
        await cubit.load(now: dayStart);
      });
      addTearDown(() => tester.runAsync(harness.close));

      await expectLaysOut(
        tester,
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: cubit),
            BlocProvider(create: (_) => AppliancesCubit(MemoryPreferences())),
            BlocProvider(create: (_) => CountdownCubit(const LiveActivity())),
            BlocProvider(create: (_) => RunsCubit(MemoryPreferences())),
          ],
          child: const BestHoursView(),
        ),
        const Size(390, 844),
      );

      final lists = tester.widgetList<ListView>(find.byType(ListView));
      for (final list in lists) {
        expect(
          list.scrollDirection,
          Axis.horizontal,
          reason: 'vertical scrolling must go through slivers',
        );
      }
    });
  });
}
