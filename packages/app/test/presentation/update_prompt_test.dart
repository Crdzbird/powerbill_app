@TestOn('vm')
library;

import 'package:app/background/release_lookup.dart';
import 'package:app/models/app_release.dart';
import 'package:app/presentation/launch/launch_prompt_gate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// A store that answers whatever the test says, and counts being sent to.
final class _FakeLookup implements ReleaseLookup {
  _FakeLookup(this.release);

  final AppRelease? release;
  int opened = 0;

  @override
  Future<AppRelease?> newerRelease() async => release;

  @override
  Future<void> openUpdate() async => opened++;
}

void main() {
  late MemoryPreferences preferences;

  setUp(() async {
    preferences = MemoryPreferences();
    for (final key in [
      PreferencesEnum.analyticsAsked,
      PreferencesEnum.hapticCuesAsked,
    ]) {
      await preferences.write<bool>(key.cachedName, value: true);
    }
  });

  Future<void> pumpGate(WidgetTester tester, _FakeLookup lookup) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      RepositoryProvider<PreferencesDataSource>.value(
        value: preferences,
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: powerbillLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: LaunchPromptGate(
            lookup: lookup,
            child: const Scaffold(body: SizedBox()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('offers the release the store is serving, by name', (
    tester,
  ) async {
    await pumpGate(
      tester,
      _FakeLookup(const AppRelease(id: '1.3', name: '1.3')),
    );

    expect(find.text('A new version is available'), findsOneWidget);
    expect(find.text('Version 1.3'), findsOneWidget);

    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
  });

  testWidgets('a release with no name shows no version line', (tester) async {
    await pumpGate(tester, _FakeLookup(const AppRelease(id: '4201')));

    expect(find.text('A new version is available'), findsOneWidget);
    expect(find.textContaining('Version'), findsNothing);

    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
  });

  testWidgets('nothing newer means no sheet at all', (tester) async {
    await pumpGate(tester, _FakeLookup(null));

    expect(find.text('A new version is available'), findsNothing);
  });

  testWidgets('Later records the release and the next launch is quiet', (
    tester,
  ) async {
    const release = AppRelease(id: '1.3', name: '1.3');
    await pumpGate(tester, _FakeLookup(release));

    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();

    expect(
      preferences.read<String>(PreferencesEnum.updateOffered.cachedName),
      '1.3',
    );

    await pumpGate(tester, _FakeLookup(release));

    expect(
      find.text('A new version is available'),
      findsNothing,
      reason: 'asking again every launch is nagging, not notifying',
    );
  });

  testWidgets('but the release after it is offered', (tester) async {
    await preferences.write<String>(
      PreferencesEnum.updateOffered.cachedName,
      value: '1.3',
    );

    await pumpGate(
      tester,
      _FakeLookup(const AppRelease(id: '1.4', name: '1.4')),
    );

    expect(find.text('A new version is available'), findsOneWidget);

    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
  });

  testWidgets('Update hands over to the store', (tester) async {
    final lookup = _FakeLookup(const AppRelease(id: '1.3', name: '1.3'));
    await pumpGate(tester, lookup);

    await tester.tap(find.text('Update'));
    await tester.pumpAndSettle();

    expect(lookup.opened, 1);
    expect(
      preferences.read<String>(PreferencesEnum.updateOffered.cachedName),
      '1.3',
      reason: 'an accepted offer is not put again either',
    );
  });
}
