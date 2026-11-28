import 'package:app/models/alerts/alert_destination.dart';
import 'package:app/models/alerts/alert_kind.dart';
import 'package:app/models/alerts/alert_tap.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:flutter_test/flutter_test.dart';

String where(AlertKind kind, {String? day}) =>
    AlertDestination.of(AlertTap(kind, day: day)).location;

void main() {
  group('a tap goes by kind', () {
    test('cheapest hour and below price open the dashboard', () {
      expect(where(AlertKind.cheapestHour), PowerbillRoutes.dashboard.path);
      expect(where(AlertKind.belowPrice), PowerbillRoutes.dashboard.path);
    });

    test('cheapest window and weekly open Best hours', () {
      expect(where(AlertKind.cheapestWindow), PowerbillRoutes.bestHours.path);
      expect(where(AlertKind.weekly), PowerbillRoutes.bestHours.path);
    });

    test('price spike and tomorrow open the trend for the day sent', () {
      for (final kind in [AlertKind.priceSpike, AlertKind.tomorrowCheapest]) {
        final destination = AlertDestination.of(
          AlertTap(kind, day: '2026-11-29'),
        );
        expect(destination.location, PowerbillRoutes.dayTrend.path);
        expect(destination.extra, {'localDate': '2026-11-29'});
      }
    });

    test('only the trend carries a day', () {
      final destination = AlertDestination.of(
        const AlertTap(AlertKind.cheapestHour, day: '2026-11-29'),
      );
      expect(destination.extra, isNull);
    });
  });

  group('a push message', () {
    test('is read from its data', () {
      final tap = AlertTap.fromData({
        'kind': 'price_spike',
        'title': 'Price about to rise',
        'body': 'From 19:00',
        'series': 'ree_pvpc',
        'day': '2026-11-28',
        'sent_at': '2026-11-28T17:00:00Z',
      });
      expect(tap?.kind, AlertKind.priceSpike);
      expect(tap?.day, '2026-11-28');
    });

    test('of a kind nobody knows is not an alert', () {
      expect(AlertTap.fromData({'kind': 'cheapest_decade'}), isNull);
      expect(AlertTap.fromData({}), isNull);
      expect(AlertTap.fromData(null), isNull);
    });
  });

  group('a local notification payload', () {
    test('round-trips the kind and the day', () {
      const tap = AlertTap(AlertKind.tomorrowCheapest, day: '2026-11-29');
      final read = AlertTap.fromPayload(tap.payload);
      expect(read?.kind, AlertKind.tomorrowCheapest);
      expect(read?.day, '2026-11-29');
    });

    test('from a threshold booking opens the dashboard', () {
      final tap = AlertTap.fromPayload(
        'belowThreshold|2026-11-28T12:00:00.000Z|2026-11-28',
      );
      expect(tap?.kind, AlertKind.belowPrice);
      expect(
        AlertDestination.of(tap!).location,
        PowerbillRoutes.dashboard.path,
      );
    });

    test('that is not an alert is ignored', () {
      expect(AlertTap.fromPayload(null), isNull);
      expect(AlertTap.fromPayload(''), isNull);
      expect(AlertTap.fromPayload('refresh'), isNull);
    });
  });
}
