@TestOn('vm')
library;

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/widget_builder/language_refetch.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import '../helpers/repository_harness.dart';

/// Today as the API returns it, with the hour range written as [period].
Map<String, Object?> day(String localDate, String period) => envelope([
  {
    'id': 1,
    'starts_at': '${localDate}T14:00:00Z',
    'ends_at': '${localDate}T15:00:00Z',
    'amount': '0.17100',
    'source': 'ree_pvpc',
    'local_date': localDate,
    'local_start_time': '15:00',
    'local_end_time': '16:00',
    'hour_label': '15-16h',
    'period_label': period,
    'cheapest': false,
  },
]);

/// Switching language fetches the day again, so the ranges the server writes
/// follow the language on screen instead of waiting for a pull to refresh.
void main() {
  late RepositoryHarness harness;
  late AppLocalizations english;

  setUpAll(() async {
    english = await AppLocalizations.delegate.load(const Locale('en', 'EN'));
  });

  tearDown(() async {
    ApiLanguage.tag = null;
    await harness.close();
  });

  Future<(PowerbillCubit, String)> loaded(String period) async {
    harness = RepositoryHarness(<String, (int, Object?)>{});
    final today = await harness.repository.currentTariffDay();
    harness.adapter.responses['/api/powerbills'] = (200, day(today, period));
    ApiLanguage.tag = 'ca-ES';
    final cubit = PowerbillCubit(harness.repository);
    await cubit.fetchPowerbills(localDate: today);
    return (cubit, today);
  }

  test('relocalize stores the day again in the new language', () async {
    final (cubit, today) = await loaded('15-16');
    harness.adapter.responses['/api/powerbills'] = (200, day(today, '3-4 PM'));
    ApiLanguage.tag = 'en-EN';
    harness.adapter.requested.clear();

    await cubit.relocalize(english);

    final row = (cubit.state as PowerbillLoaded).powerbills.single;
    expect(harness.adapter.requested, contains('/api/powerbills'));
    expect(row.rangeFor('en-EN'), '3-4 PM');
    expect(row.labelLanguage, 'en-EN');
  });

  test('offline, the cached day stays on screen', () async {
    final (cubit, _) = await loaded('15-16');
    harness.adapter.responses['/api/powerbills'] = (500, null);
    ApiLanguage.tag = 'en-EN';

    await cubit.relocalize(english);

    expect(
      cubit.state,
      isA<PowerbillLoaded>(),
      reason: 'a language change is no reason to show an error',
    );
    final row = (cubit.state as PowerbillLoaded).powerbills.single;
    expect(row.rangeFor('en-EN'), '15-16h');
  });

  testWidgets('fires on a change of language, not on the first build', (
    tester,
  ) async {
    late PowerbillCubit cubit;
    await tester.runAsync(() async => cubit = (await loaded('15-16')).$1);
    final locale = ValueNotifier(const Locale('ca', 'ES'));
    addTearDown(locale.dispose);

    await tester.pumpWidget(
      ValueListenableBuilder<Locale>(
        valueListenable: locale,
        builder: (_, value, _) => MaterialApp(
          locale: value,
          localizationsDelegates: powerbillLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: BlocProvider.value(
            value: cubit,
            child: const LanguageRefetch(child: SizedBox()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    harness.adapter.requested.clear();

    await tester.pump();
    expect(harness.adapter.requested, isEmpty);

    locale.value = const Locale('en', 'EN');
    for (var i = 0; i < 50 && harness.adapter.requested.isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 20));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
    }

    expect(harness.adapter.requested, contains('/api/powerbills'));
  });
}
