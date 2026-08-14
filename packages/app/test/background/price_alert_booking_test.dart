import 'package:app/background/price_alert_booking.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

PriceAlertBooking booking({
  PriceAlertKind kind = PriceAlertKind.cheapestHour,
  DateTime? at,
  String localDate = '2026-08-12',
}) => PriceAlertBooking(
  kind: kind,
  at: at ?? DateTime.utc(2026, 8, 12, 12),
  localDate: localDate,
);

void main() {
  test('writes and reads back the same booking', () {
    final it = booking();
    final read = PriceAlertBooking.parse(it.payload);

    expect(read?.kind, it.kind);
    expect(read?.at, it.at);
    expect(read?.localDate, it.localDate);
  });

  test('writes the instant in UTC, whatever zone it was given in', () {
    // The plan is computed in UTC and the payload is compared as a string, so
    // a booking written in local time would never match one written in UTC
    // for the same moment.
    final utc = booking(at: DateTime.utc(2026, 8, 12, 12));
    final local = booking(at: DateTime.utc(2026, 8, 12, 12).toLocal());

    expect(local.payload, utc.payload);
    expect(utc.payload, 'cheapestHour|2026-08-12T12:00:00.000Z|2026-08-12');
  });

  test('reads nothing out of a payload it did not write', () {
    expect(PriceAlertBooking.parse(null), isNull);
    expect(PriceAlertBooking.parse(''), isNull);
    // Another feature's notification.
    expect(PriceAlertBooking.parse('refresh'), isNull);
    // The right shape, a kind this build does not have.
    expect(
      PriceAlertBooking.parse('cheapestDecade|2026-08-12T12:00:00.000Z|x'),
      isNull,
    );
    // The right kind, an instant that is not one.
    expect(PriceAlertBooking.parse('cheapestHour|soon|2026-08-12'), isNull);
  });

  test('matches on the kind and the moment, not on the day', () {
    final it = booking();

    expect(it.matches(booking()), isTrue);
    // The same moment, planned from a day recorded differently. Rebooking an
    // identical notification would gain nothing.
    expect(it.matches(booking(localDate: '2026-08-11')), isTrue);
    expect(it.matches(booking(at: DateTime.utc(2026, 8, 12, 13))), isFalse);
    expect(it.matches(booking(kind: PriceAlertKind.priceSpike)), isFalse);
  });
}
