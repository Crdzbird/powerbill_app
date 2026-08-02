import 'package:app/presentation/dashboard/widgets/time_period.dart';
import 'package:app/presentation/l10n/arb/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

Widget _wrap(Widget child, {Locale locale = const Locale('en')}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );
}

void main() {
  group('TimePeriod', () {
    testWidgets('renders the publisher label verbatim', (tester) async {
      await tester.pumpWidget(_wrap(TimePeriod.period(label: '12-13h')));
      await tester.pump();

      expect(find.text('12-13h'), findsOneWidget);
    });

    testWidgets('renders a 15-minute label without parsing it', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(TimePeriod.period(label: '00:00-00:15')));
      await tester.pump();

      // hour_label is not always an hour. It must survive untouched.
      expect(find.text('00:00-00:15'), findsOneWidget);
    });

    testWidgets('is identical under a non-Spanish locale', (tester) async {
      await tester.pumpWidget(
        _wrap(TimePeriod.period(label: '12-13h'), locale: const Locale('de')),
      );
      await tester.pump();
      expect(find.text('12-13h'), findsOneWidget);
    });

    testWidgets('shows a placeholder rather than inventing a range', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(TimePeriod.shimmer()));
      await tester.pump();

      expect(find.text('--:--'), findsOneWidget);
    });
  });

  group('a Madrid 12:00-13:00 tariff', () {
    test('displays as 12-13h whatever the device timezone is', () {
      // The row as the API sends it. Parsing yields 10:00 UTC.
      final entity = PowerbillEntity(
        id: 1,
        sourceCode: 'ree_pvpc',
        startsAt: DateTime.parse('2026-08-02T12:00:00+02:00'),
        endsAt: DateTime.parse('2026-08-02T13:00:00+02:00'),
        amount: '0.20669',
        localDate: '2026-08-02',
        localStartTime: '12:00',
        localEndTime: '13:00',
        hourLabel: '12-13h',
        cheapest: false,
      );

      // The instant is correct...
      expect(entity.startsAt, DateTime.utc(2026, 8, 2, 10));
      // ...and the label is independent of it. This assertion holds on a
      // machine set to Madrid, London or New York alike, because nothing here
      // consults the device's zone.
      expect(entity.displayRange, '12-13h');
      expect(entity.localStartTime, '12:00');
      expect(entity.localEndTime, '13:00');

      // Proof the old approach was the broken one: formatting the instant in
      // the device's zone only agrees with the label inside Madrid's offset.
      final derivedHour = entity.startsAt.toLocal().hour;
      final labelHour = int.parse(entity.localStartTime.split(':').first);
      final offsetHours = DateTime.now().timeZoneOffset.inHours;
      expect(derivedHour == labelHour, offsetHours == 2);
    });
  });
}
