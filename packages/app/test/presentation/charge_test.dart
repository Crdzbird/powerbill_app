@TestOn('vm')
library;

import 'package:app/presentation/charge/cubit/charge_cubit.dart';
import 'package:app/presentation/charge/view/charge_view.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

import '../helpers/repository_harness.dart';

void main() {
  late RepositoryHarness harness;
  late ChargeCubit cubit;

  /// Midnight in the publication zone on the tariff day the rows declare.
  final dayStart = DateTime.utc(2026, 8, 1, 22);

  tearDown(() => harness.close());

  Future<void> pump(WidgetTester tester, {List<String>? prices}) async {
    await tester.runAsync(() async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(
          prices ?? ['0.30', '0.05', '0.28', '0.06', '0.30', '0.29'],
          from: dayStart,
        ),
      );
      cubit = ChargeCubit(harness.repository);
      await cubit.load(now: dayStart);
    });

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BlocProvider.value(value: cubit, child: const ChargeView()),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('opens on a plan, not on an empty form', (tester) async {
    await pump(tester);

    // Something is planned the moment the screen arrives, so nobody has to
    // guess what the controls are for.
    expect(find.text('Charge the car'), findsOneWidget);
    expect(find.textContaining('Delivers'), findsOneWidget);
  });

  testWidgets('says so when the deadline arrives before the car is full', (
    tester,
  ) async {
    await pump(tester);

    // Six hours at 3.4 kW is 20.4 kWh, so the default 20 fits. Asking for 40
    // does not, and the screen has to admit it.
    final state = cubit.state as ChargeReady;
    cubit.change(target: Decimal.fromInt(40));
    await tester.pumpAndSettle();

    expect(find.textContaining('short by then'), findsOneWidget);
    expect(state.plan.isShort, isFalse, reason: 'the default fitted');
  });

  testWidgets('a cheaper charge costs less than a longer one', (tester) async {
    await pump(tester);

    final small = (cubit.state as ChargeReady).plan.cost;
    cubit.change(target: Decimal.fromInt(5));
    await tester.pumpAndSettle();
    final smaller = (cubit.state as ChargeReady).plan.cost;

    expect(smaller, lessThan(small));
  });

  testWidgets('pulling the deadline back drops the hours beyond it', (
    tester,
  ) async {
    await pump(tester);
    final ready = cubit.state as ChargeReady;

    // The second interval's end: only two hours are available now.
    cubit.change(deadline: ready.intervals[1].endsAt);
    await tester.pumpAndSettle();

    final plan = (cubit.state as ChargeReady).plan;
    expect(plan.slots.length, lessThanOrEqualTo(2));
    for (final slot in plan.slots) {
      expect(slot.interval.endsAt.isAfter(ready.intervals[1].endsAt), isFalse);
    }
  });

  testWidgets('says what it delivers in kWh, not in float noise', (
    tester,
  ) async {
    // The last slot is charged for whole minutes rounded up, so a plan meets a
    // round target by delivering a hair over it. Printed exactly, that reached
    // the screen as "Delivers 20.0033333333 kWh".
    await pump(tester);

    final delivers = tester
        .widgetList<Text>(find.byType(Text))
        .map((text) => text.data)
        .whereType<String>()
        .firstWhere(
          (label) => label.contains('kWh') && label.contains('eliver'),
        );

    expect(
      delivers,
      isNot(matches(RegExp(r'\.\d{3,}'))),
      reason: 'no more than two decimals belong on a kWh figure',
    );
  });

  testWidgets('no prices is said rather than shown as a free charge', (
    tester,
  ) async {
    await pump(tester, prices: []);

    expect(find.textContaining('No prices cached yet'), findsOneWidget);
  });
}
