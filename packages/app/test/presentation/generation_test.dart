@TestOn('vm')
library;

import 'package:app/presentation/dashboard/cubit/generation/generation_cubit.dart';
import 'package:app/presentation/dashboard/widgets/generation_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

import '../helpers/repository_harness.dart';

void main() {
  late RepositoryHarness harness;
  final dayStart = DateTime.utc(2026, 8, 1, 22);

  tearDown(() => harness.close());

  /// The day the endpoint answers with, as the backend documents it.
  Map<String, Object?> mix() => envelope({
    'local_date': '2026-08-02',
    'renewable_share': 0.5284,
    'renewable_share_label': '52,84 %',
    'co2_grams_per_kwh': 118.42,
    'co2_grams_per_kwh_label': '118,42 g',
    'renewable_mwh': 391652.5,
    'non_renewable_mwh': 349567.2,
    'total_mwh': 741219.7,
    'emissions_tonnes_co2': 87776.3,
    'publisher': 'Red Electrica REData',
  });

  Future<void> pump(
    WidgetTester tester, {
    Object? body,
    int status = 200,
  }) async {
    late GenerationCubit cubit;
    await tester.runAsync(() async {
      harness = RepositoryHarness({'/api/generation': (status, body)});
      await harness.seed(intervalsFrom(['0.10'], from: dayStart));
      cubit = GenerationCubit(harness.repository);
      await cubit.load(now: dayStart);
    });

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BlocProvider.value(
          value: cubit,
          child: const Scaffold(body: GenerationCard()),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the day the publisher rendered, not one worked out here', (
    tester,
  ) async {
    await pump(tester, body: mix());

    expect(find.textContaining('52,84 %'), findsOneWidget);
    expect(find.textContaining('118,42 g'), findsOneWidget);
  });

  testWidgets('says the figures are for a whole day', (tester) async {
    await pump(tester, body: mix());

    // The publisher has no hourly series, so the card must never read as
    // though it could name a greenest hour.
    expect(find.textContaining('whole day'), findsOneWidget);
  });

  testWidgets('a day REData cannot serve leaves no card at all', (
    tester,
  ) async {
    // 503 is what the endpoint answers when its upstream is down. There is
    // nothing a reader could do about it, so there is nothing to show.
    await pump(tester, status: 503);

    expect(find.byType(Card), findsNothing);
    expect(find.textContaining('renewable'), findsNothing);
  });

  testWidgets('a day that has not happened yet leaves no card', (tester) async {
    await pump(tester, status: 404);

    expect(find.textContaining('renewable'), findsNothing);
  });
}
