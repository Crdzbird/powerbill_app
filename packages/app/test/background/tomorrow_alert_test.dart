@TestOn('vm')
library;

import 'package:app/background/tomorrow_alert.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:mocktail/mocktail.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// The datasource is sealed, so the real one runs and only the plugin under it
/// is stood in for. Sealing forbids subtyping, not use.
class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin {}

List<PowerbillEntity> day(List<String> prices) {
  final start = DateTime.utc(2026, 8, 2, 22);
  return [
    for (var i = 0; i < prices.length; i++)
      PowerbillEntity(
        id: i,
        sourceCode: 'ree_pvpc',
        startsAt: start.add(Duration(hours: i)),
        endsAt: start.add(Duration(hours: i + 1)),
        amount: prices[i],
        amountLabel: '',
        amountWithTax: '',
        amountWithTaxLabel: '',
        localDate: '2026-08-03',
        localStartTime: '0$i:00',
        localEndTime: '0${i + 1}:00',
        hourLabel: '',
        periodLabel: '',
        labelLanguage: '',
        cheapest: false,
      ),
  ];
}

void main() {
  late AppLocalizations l10n;
  late _MockPlugin plugin;
  late List<String> shown;

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  setUp(() {
    plugin = _MockPlugin();
    shown = [];
    registerFallbackValue(const NotificationDetails());
    registerFallbackValue(const InitializationSettings());
    tzdata.initializeTimeZones();
    registerFallbackValue(tz.TZDateTime.utc(2026));
    when(
      () => plugin.initialize(settings: any(named: 'settings')),
    ).thenAnswer((_) async => true);
    when(
      () => plugin.show(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        notificationDetails: any(named: 'notificationDetails'),
        payload: any(named: 'payload'),
      ),
    ).thenAnswer((call) async {
      shown.add('${call.namedArguments[#body]}');
    });
  });

  TomorrowAlert alert({bool on = true}) => TomorrowAlert(
    LocalNotification(MemoryPreferences(), plugin),
    MemoryPreferences(initial: on ? {'alertTomorrow': true} : {}),
  );

  test('switched off, nothing is said', () async {
    await alert(on: false).announce(prices: day(['0.30', '0.05']), l10n: l10n);

    expect(shown, isEmpty);
  });

  test('an empty day is silence, not a notification about nothing', () async {
    // What a failed fetch looks like from here.
    await alert().announce(prices: const [], l10n: l10n);

    expect(shown, isEmpty);
  });

  test('names the cheapest hour of the day it was given', () async {
    await alert().announce(
      prices: day(['0.30', '0.05', '0.28']),
      l10n: l10n,
    );

    // The publisher's own wall clock, straight off the row.
    expect(shown.single, contains('01:00'));
    expect(shown.single, contains('02:00'));
  });

  test('is booked outside the ids the day scheduler reconciles', () {
    // A fifth PriceAlertKind would be cancelled by the next reschedule, which
    // reconciles every id it recognises against the plan for today.
    expect(TomorrowAlert.id, isNot(inInclusiveRange(9001, 9004)));
  });
}
