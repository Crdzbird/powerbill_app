import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

void main() {
  group('Powerbill.fromMap', () {
    test('parses a full row', () {
      final bill = Powerbill.fromMap(const {
        'id': 1,
        'starts_at': '2026-08-02T00:00:00+02:00',
        'ends_at': '2026-08-02T01:00:00+02:00',
        'amount': '0.20669',
        'currency': 'eur',
        'cheapest': false,
        'source': 'ree_pvpc',
        'local_date': '2026-08-02',
        'local_start_time': '00:00',
        'local_end_time': '01:00',
        'hour_label': '00-01h',
      });

      expect(bill.id, 1);
      expect(bill.amount, '0.20669');
      expect(bill.localDate, '2026-08-02');
      expect(bill.hourLabel, '00-01h');
      expect(bill.source, 'ree_pvpc');
      expect(bill.cheapest, isFalse);
    });

    group('offset-aware timestamps', () {
      test('a +02:00 offset resolves to the correct absolute instant', () {
        final bill = Powerbill.fromMap(const {
          'starts_at': '2026-08-02T12:00:00+02:00',
          'ends_at': '2026-08-02T13:00:00+02:00',
        });

        // Madrid noon is 10:00 UTC. The old API sent this same wall clock
        // labelled "Z", which made it 12:00 UTC — the two-hour error.
        expect(bill.startsAt.isUtc, isTrue);
        expect(bill.startsAt, DateTime.utc(2026, 8, 2, 10));
        expect(bill.endsAt, DateTime.utc(2026, 8, 2, 11));
      });

      test('the display fields are NOT derived from the instant', () {
        final bill = Powerbill.fromMap(const {
          'starts_at': '2026-08-02T12:00:00+02:00',
          'ends_at': '2026-08-02T13:00:00+02:00',
          'local_start_time': '12:00',
          'local_end_time': '13:00',
          'hour_label': '12-13h',
        });

        // These must read as Madrid wall clock regardless of the host's
        // timezone — this test passes on a machine set to London or New York
        // exactly as it does on one set to Madrid.
        expect(bill.localStartTime, '12:00');
        expect(bill.localEndTime, '13:00');
        expect(bill.displayRange, '12-13h');
      });

      test('a timestamp without an offset does not crash the parse', () {
        final bill = Powerbill.fromMap(const {'starts_at': 'not-a-date'});
        expect(
          bill.startsAt,
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
        );
      });
    });

    group('amount', () {
      test('is kept as the exact string, never a double', () {
        final bill = Powerbill.fromMap(const {'amount': '0.20669'});

        expect(bill.amount, isA<String>());
        expect(bill.amount, '0.20669');
        // Five decimals survive intact.
        expect(bill.value, Decimal.parse('0.20669'));
      });

      test('handles a negative price', () {
        // Real value from the wholesale series on 2026-08-02: Spanish solar
        // output pushed the price below zero.
        final bill = Powerbill.fromMap(const {
          'amount': '-0.0003',
          'source': 'omie_spot',
        });

        expect(bill.amount, '-0.0003');
        expect(bill.value, Decimal.parse('-0.0003'));
        expect(bill.isNegative, isTrue);
        expect(bill.value < Decimal.zero, isTrue);
      });

      test('a zero price is not confused with a negative one', () {
        expect(Powerbill.fromMap(const {'amount': '0'}).isNegative, isFalse);
      });
    });

    group('sub-hourly intervals', () {
      test('a 15-minute row keeps its published label verbatim', () {
        final bill = Powerbill.fromMap(const {
          'starts_at': '2026-08-02T00:00:00+02:00',
          'ends_at': '2026-08-02T00:15:00+02:00',
          'amount': '-0.0003',
          'source': 'omie_spot',
          'local_date': '2026-08-02',
          'local_start_time': '00:00',
          'local_end_time': '00:15',
          'hour_label': '00:00-00:15',
        });

        // hour_label is not always an hour. It must be displayed, not parsed.
        expect(bill.hourLabel, '00:00-00:15');
        expect(bill.displayRange, '00:00-00:15');
        expect(bill.endsAt.difference(bill.startsAt).inMinutes, 15);
      });

      test('reads the range written for the requested language', () {
        final bill = Powerbill.fromMap(const {
          'starts_at': '2026-11-04T12:00:00+01:00',
          'ends_at': '2026-11-04T13:00:00+01:00',
          'amount': '0.22717',
          'hour_label': '12-13h',
          'period_label': '12-1\u202fPM',
        });

        expect(bill.periodLabel, '12-1\u202fPM');
        expect(bill.hourLabel, '12-13h', reason: 'the publisher label stays');
        expect(bill.toMap['period_label'], '12-1\u202fPM');
        expect(Powerbill.fromMap(const {'amount': '0.1'}).periodLabel, '');
      });

      test('covers() is half-open, so adjacent rows never both match', () {
        final first = Powerbill.fromMap(const {
          'starts_at': '2026-08-02T00:00:00+02:00',
          'ends_at': '2026-08-02T00:15:00+02:00',
        });
        final second = Powerbill.fromMap(const {
          'starts_at': '2026-08-02T00:15:00+02:00',
          'ends_at': '2026-08-02T00:30:00+02:00',
        });

        final boundary = DateTime.utc(2026, 8, 1, 22, 15);
        expect(first.covers(boundary), isFalse);
        expect(second.covers(boundary), isTrue);
      });

      test('covers() is correct from a non-UTC local instant', () {
        final bill = Powerbill.fromMap(const {
          'starts_at': '2026-08-02T12:00:00+02:00',
          'ends_at': '2026-08-02T13:00:00+02:00',
        });

        // Same instant as 10:30 UTC, expressed in the host's zone.
        final inside = DateTime.utc(2026, 8, 2, 10, 30).toLocal();
        expect(bill.covers(inside), isTrue);
      });
    });

    test('a null map yields the epoch sentinel, not "now"', () {
      final bill = Powerbill.fromMap(null);
      expect(
        bill.startsAt,
        DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      );
      expect(bill.endsAt, bill.startsAt);
      expect(bill.value, Decimal.zero);
    });

    test('displayRange falls back to the local times without a label', () {
      final bill = Powerbill.fromMap(const {
        'local_start_time': '08:00',
        'local_end_time': '09:00',
      });
      expect(bill.displayRange, '08:00-09:00');
    });
  });

  group('the taxed price', () {
    test('is read, not worked out', () {
      // Measured against production on 2026-08-18: the server rounds to five
      // decimals where 1.21x does not, so these are the server's own digits.
      final bill = Powerbill.fromMap(const {
        'amount': '0.19773',
        'amount_with_tax': '0.23925',
        'amount_with_tax_label': '0,23925 €/kWh',
      });

      expect(bill.amountWithTax, '0.23925');
      expect(bill.amountWithTaxLabel, '0,23925 €/kWh');
    });

    test('a wholesale row sends null, and that is not zero', () {
      // Consumer tax does not apply to the market price, so the server sends
      // JSON null rather than a figure. Zero would read as free power.
      final bill = Powerbill.fromMap(const {
        'amount': '0.1953',
        'amount_with_tax': null,
      });

      expect(bill.amountWithTax, isEmpty);
    });

    test('a row from before the field survives it', () {
      expect(
        Powerbill.fromMap(const {'amount': '0.10'}).amountWithTax,
        isEmpty,
      );
    });
  });
}
