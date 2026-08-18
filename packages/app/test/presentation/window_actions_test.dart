@TestOn('vm')
library;

import 'package:app/background/live_activity.dart';
import 'package:app/presentation/best_hours/cubit/appliances/appliances_cubit.dart';
import 'package:app/presentation/best_hours/cubit/best_hours_cubit.dart';
import 'package:app/presentation/best_hours/cubit/countdown/countdown_cubit.dart';
import 'package:app/presentation/best_hours/cubit/runs/runs_cubit.dart';
import 'package:app/presentation/best_hours/view/best_hours_view.dart';
import 'package:app/presentation/best_hours/widgets/countdown_button.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

import '../helpers/repository_harness.dart';

/// The three actions on the recommendation card, on a phone that has all
/// three.
///
/// This is the case every other test missed. `CountdownCubit` reports
/// unsupported wherever there is no platform, which is every test and every
/// Android device, so the countdown button was never built and the widest row
/// the app can draw was never laid out. It overflowed by 41 pixels on an
/// iPhone 17 Pro and no test said a word.
void main() {
  late RepositoryHarness harness;

  const channel = MethodChannel('ni.devotion.powerbill/live_activity');
  final dayStart = DateTime(2026, 8, 2);

  /// Every viewport the app claims to lay out on, at its narrowest.
  const viewports = <String, Size>{
    'iPhone SE': Size(320, 568),
    'iPhone 17 Pro': Size(390, 844),
    'small landscape phone': Size(667, 375),
  };

  setUp(() {
    // A phone that will take a Live Activity, which is what puts the third
    // button on the card.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (_) async => true);
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    await harness.close();
  });

  for (final entry in viewports.entries) {
    testWidgets('all three actions fit on a ${entry.key}', (tester) async {
      tester.view
        ..physicalSize = entry.value
        ..devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      late BestHoursCubit best;
      late CountdownCubit countdown;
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
        countdown = CountdownCubit(const LiveActivity());
        await countdown.check();
      });

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: powerbillLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MultiBlocProvider(
            providers: [
              BlocProvider.value(value: best),
              BlocProvider.value(value: countdown),
              BlocProvider(
                create: (_) => AppliancesCubit(MemoryPreferences()),
              ),
              BlocProvider(create: (_) => RunsCubit(MemoryPreferences())),
            ],
            child: const BestHoursView(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // The button is there, so this really is the wide case.
      expect(find.byType(CountdownButton), findsOneWidget);
      expect(
        tester.takeException(),
        isNull,
        reason: 'overflowed at ${entry.value.width.toInt()} wide',
      );
    });
  }
}
