@TestOn('vm')
library;

import 'package:app/background/no_release_lookup.dart';
import 'package:app/presentation/launch/launch_prompt_gate.dart';
import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:app/presentation/settings/cubit/haptic/haptic_cues_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_firebase/local_firebase.dart';
import 'package:local_gdpr/local_gdpr.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// What a fresh install has to answer before it sees a price.
///
/// One thing, and it is the one with a legal reason to be first. The haptic
/// cue used to follow it immediately, so an install opened two sheets deep
/// over a dashboard nobody had read yet. The update offer queues behind both,
/// and answers nothing here, which is what `NoReleaseLookup` is for.
/// Only the SDK is faked, in the same way `gdpr_cubit_test` does it: the
/// datasources are sealed, and sealing forbids subtyping rather than use.
class _MockAnalytics extends Mock implements FirebaseAnalytics {}

class _MockApp extends Mock implements FirebaseApp {}

void main() {
  late MemoryPreferences preferences;
  late _MockAnalytics analytics;
  late _MockApp app;

  setUp(() {
    preferences = MemoryPreferences();
    analytics = _MockAnalytics();
    app = _MockApp();
    when(() => analytics.app).thenReturn(app);
    when(() => app.isAutomaticDataCollectionEnabled).thenReturn(false);
    when(
      () => analytics.setAnalyticsCollectionEnabled(any()),
    ).thenAnswer((_) async {});
    when(
      () => app.setAutomaticDataCollectionEnabled(any()),
    ).thenAnswer((_) async {});
  });

  Future<void> pumpGate(WidgetTester tester) async {
    // A phone rather than the 800x600 the harness defaults to: the sheet is
    // taller than 600 and its buttons end up below the fold of it.
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          RepositoryProvider<PreferencesDataSource>.value(value: preferences),
          BlocProvider(create: (_) => HapticCuesCubit(preferences)),
          BlocProvider(
            create: (_) => GdprCubit(Gdpr(Analytic(analytics)), preferences),
          ),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: powerbillLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: LaunchPromptGate(
            lookup: NoReleaseLookup(),
            child: Scaffold(body: SizedBox()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a first run asks about analytics and nothing else', (
    tester,
  ) async {
    await pumpGate(tester);

    expect(find.text('Help improve PowerBill?'), findsOneWidget);
    expect(find.text('Feel the price?'), findsNothing);

    // Answered rather than left open. A test that walks away from a modal
    // leaves it pending into the next one, which is how the second test in
    // this file came to find an empty tree.
    await tester.tap(find.text('No thanks'));
    await tester.pumpAndSettle();

    expect(
      find.text('Feel the price?'),
      findsNothing,
      reason: 'the offer used to open on top of the answer',
    );
  });

  testWidgets('the next launch is where the cue is offered', (tester) async {
    // Whether this is a later launch is already recorded: the analytics
    // question having been put means the first run is over.
    await preferences.write<bool>(
      PreferencesEnum.analyticsAsked.cachedName,
      value: true,
    );

    await pumpGate(tester);

    expect(find.text('Help improve PowerBill?'), findsNothing);
    expect(find.text('Feel the price?'), findsOneWidget);

    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
  });

  testWidgets('and only offers it once', (tester) async {
    await preferences.write<bool>(
      PreferencesEnum.analyticsAsked.cachedName,
      value: true,
    );
    await preferences.write<bool>(
      PreferencesEnum.hapticCuesAsked.cachedName,
      value: true,
    );

    await pumpGate(tester);

    expect(find.text('Feel the price?'), findsNothing);
  });
}
