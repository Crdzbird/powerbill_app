@TestOn('vm')
library;

import 'package:app/background/live_activity.dart';
import 'package:app/presentation/best_hours/cubit/appliances/appliances_cubit.dart';
import 'package:app/presentation/best_hours/cubit/best_hours_cubit.dart';
import 'package:app/presentation/best_hours/cubit/countdown/countdown_cubit.dart';
import 'package:app/presentation/best_hours/cubit/runs/runs_cubit.dart';
import 'package:app/presentation/best_hours/view/best_hours_view.dart';
import 'package:app/presentation/best_hours/widgets/share_plan_button.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

import '../helpers/repository_harness.dart';

void main() {
  late RepositoryHarness harness;
  late BestHoursCubit best;
  late List<MethodCall> shared;

  final dayStart = DateTime(2026, 8, 2);

  /// The channel share_plus talks to. Mocked, because a test has no share
  /// sheet and the point is what gets handed to it.
  const channel = MethodChannel('dev.fluttercommunity.plus/share');

  setUp(() {
    shared = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          shared.add(call);
          return 'dev.fluttercommunity.plus/share/success';
        });
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    await harness.close();
  });

  Future<void> pump(WidgetTester tester) async {
    await tester.runAsync(() async {
      harness = RepositoryHarness();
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
            BlocProvider(create: (_) => AppliancesCubit(MemoryPreferences())),
            BlocProvider(create: (_) => CountdownCubit(const LiveActivity())),
            BlocProvider(create: (_) => RunsCubit(MemoryPreferences())),
          ],
          child: const BestHoursView(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the plan is offered for sending', (tester) async {
    await pump(tester);

    expect(find.byType(SharePlanButton), findsOneWidget);
  });

  testWidgets('what is sent says what, when and what it costs', (tester) async {
    await pump(tester);

    await tester.tap(find.byType(SharePlanButton));
    await tester.pumpAndSettle();

    final text = (shared.single.arguments as Map<Object?, Object?>)['text']!;
    // The publisher's own wall clock, not the sender's device clock: the
    // household reading this is being told a Spanish hour.
    expect(
      text,
      contains(RegExp(r'2:00\sAM')),
      reason: 'the Madrid hour, written the way English writes times',
    );
    expect(text, contains(RegExp(r'4:00\sAM')));
    expect(text, contains('Washing machine'));
    // The cost for the selected appliance with tax, not the price per kWh.
    expect(text, contains('€0.09680'));
  });

  testWidgets('a saving worth naming travels with it', (tester) async {
    await pump(tester);

    await tester.tap(find.byType(SharePlanButton));
    await tester.pumpAndSettle();

    final text = (shared.single.arguments as Map<Object?, Object?>)['text']!;
    expect(text, contains('Saves about'));
  });
}
