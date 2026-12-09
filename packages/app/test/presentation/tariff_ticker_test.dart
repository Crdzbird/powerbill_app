import 'package:app/presentation/dashboard/widgets/tariff_ticker.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ticks every ten seconds, and a rebuild does not restart it', (
    tester,
  ) async {
    final ticks = <DateTime>[];
    Widget ticker(String label) => TariffTicker(
      onTick: ticks.add,
      child: Text(label, textDirection: TextDirection.ltr),
    );

    await tester.pumpWidget(ticker('a'));
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpWidget(ticker('b'));
    await tester.pump(const Duration(seconds: 4));

    expect(ticks, hasLength(1));
  });

  testWidgets('stops in the background and checks at once on return', (
    tester,
  ) async {
    final ticks = <DateTime>[];
    await tester.pumpWidget(
      TariffTicker(onTick: ticks.add, child: const SizedBox()),
    );

    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await tester.pump(const Duration(minutes: 1));
    expect(ticks, isEmpty);

    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(ticks, hasLength(1));
  });
}
