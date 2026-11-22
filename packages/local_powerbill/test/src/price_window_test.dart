import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

/// Builds a day of intervals from a list of prices, one interval each.
List<PowerbillEntity> day(
  List<String> prices, {
  Duration each = const Duration(hours: 1),
  DateTime? from,
  String localDate = '2026-08-02',
}) {
  final start = from ?? DateTime.utc(2026, 8, 1, 22);
  return [
    for (var i = 0; i < prices.length; i++)
      PowerbillEntity(
        id: i,
        sourceCode: 'ree_pvpc',
        startsAt: start.add(each * i),
        endsAt: start.add(each * (i + 1)),
        amount: prices[i],
        amountLabel: '',
        amountWithTax: '',
        amountWithTaxLabel: '',
        localDate: localDate,
        localStartTime: _clock(i, each),
        localEndTime: _clock(i + 1, each),
        hourLabel: '',
        periodLabel: '',
        labelLanguage: '',
        cheapest: false,
      ),
  ];
}

String _clock(int index, Duration each) {
  final minutes = (each.inMinutes * index) % (24 * 60);
  final h = (minutes ~/ 60).toString().padLeft(2, '0');
  final m = (minutes % 60).toString().padLeft(2, '0');
  return '$h:$m';
}

void main() {
  group('cheapestWindow', () {
    test('finds the cheapest contiguous run', () {
      // Cheapest two-hour stretch is indexes 3-4.
      final rows = day(['0.30', '0.25', '0.20', '0.05', '0.06', '0.28']);

      final window = rows.cheapestWindow(const Duration(hours: 2))!;

      expect(window.intervals.map((i) => i.id), [3, 4]);
      expect(window.span, const Duration(hours: 2));
      expect(window.startLabel, '03:00');
      expect(window.endLabel, '05:00');
    });

    test('averages by time, not by row count', () {
      final rows = day(['0.10', '0.20']);

      // Equal-length rows: plain mean.
      expect(
        rows.cheapestWindow(const Duration(hours: 2))!.averagePrice,
        Decimal.parse('0.15'),
      );
    });

    test('weights a mixed-length window correctly', () {
      // One hour at 0.40 followed by four 15-minute rows at 0.10.
      final first = PowerbillEntity(
        id: 0,
        sourceCode: 'omie_spot',
        startsAt: DateTime.utc(2026, 8, 1, 22),
        endsAt: DateTime.utc(2026, 8, 1, 23),
        amount: '0.40',
        amountLabel: '',
        amountWithTax: '',
        amountWithTaxLabel: '',
        localDate: '2026-08-02',
        localStartTime: '00:00',
        localEndTime: '01:00',
        hourLabel: '',
        periodLabel: '',
        labelLanguage: '',
        cheapest: false,
      );
      final quarters = day(
        ['0.10', '0.10', '0.10', '0.10'],
        each: const Duration(minutes: 15),
        from: DateTime.utc(2026, 8, 1, 23),
      );

      final window = [first, ...quarters].cheapestWindow(
        const Duration(hours: 2),
      )!;

      // 60 min at 0.40 + 60 min at 0.10 => 0.25, not the row mean of 0.16.
      expect(window.averagePrice, Decimal.parse('0.25'));
    });

    test('handles a 15-minute series', () {
      final rows = day(
        ['0.30', '0.30', '0.05', '0.05', '0.05', '0.05', '0.30', '0.30'],
        each: const Duration(minutes: 15),
      );

      final window = rows.cheapestWindow(const Duration(hours: 1))!;

      expect(window.intervals.map((i) => i.id), [2, 3, 4, 5]);
      expect(window.span, const Duration(hours: 1));
      expect(window.averagePrice, Decimal.parse('0.05'));
    });

    test('prefers a negative-priced window and reports it as negative', () {
      final rows = day(['0.20', '-0.0003', '-0.0002', '0.20']);

      final window = rows.cheapestWindow(const Duration(hours: 2))!;

      expect(window.intervals.map((i) => i.id), [1, 2]);
      expect(window.hasNegativePrice, isTrue);
      expect(window.averagePrice < Decimal.zero, isTrue);
    });

    test('never spans a gap in the published data', () {
      // Two hours either side of a missing 01:00-02:00 row.
      final rows = [
        ...day(['0.01'], from: DateTime.utc(2026, 8, 1, 23)),
        ...day(['0.01'], from: DateTime.utc(2026, 8, 2, 1)),
      ];

      // Each side is only one hour long, so no two-hour window exists.
      expect(rows.cheapestWindow(const Duration(hours: 2)), isNull);
      expect(rows.cheapestWindow(const Duration(hours: 1)), isNotNull);
    });

    test('returns null when the day is shorter than the request', () {
      expect(day(['0.1']).cheapestWindow(const Duration(hours: 4)), isNull);
      expect(
        <PowerbillEntity>[].cheapestWindow(const Duration(hours: 1)),
        isNull,
      );
    });

    test('rejects a non-positive duration rather than looping', () {
      expect(day(['0.1']).cheapestWindow(Duration.zero), isNull);
      expect(day(['0.1']).cheapestWindows(const Duration(hours: -1)), isEmpty);
    });

    test('spans midnight when the next day is contiguous', () {
      // 22:00-00:00 expensive, 00:00-02:00 cheap on the following tariff day.
      final today = day(['0.30', '0.30'], from: DateTime.utc(2026, 8, 2, 20));
      final tomorrow = day(
        ['0.02', '0.02'],
        from: DateTime.utc(2026, 8, 2, 22),
        localDate: '2026-08-03',
      );

      final window = [...today, ...tomorrow].cheapestWindow(
        const Duration(hours: 2),
      )!;

      expect(window.localDate, '2026-08-03');
      expect(window.averagePrice, Decimal.parse('0.02'));
    });
  });

  group('cheapestWindows', () {
    test('returns distinct, non-overlapping options', () {
      final rows = day([
        '0.05', '0.05', '0.05', // cheap block
        '0.40', '0.40',
        '0.10', '0.10', // second-cheapest block
        '0.40',
        '0.20', '0.20', // third
      ]);

      final windows = rows.cheapestWindows(const Duration(hours: 2));

      expect(windows, hasLength(3));
      for (var i = 0; i < windows.length; i++) {
        for (var j = i + 1; j < windows.length; j++) {
          expect(
            windows[i].overlaps(windows[j]),
            isFalse,
            reason: 'options must be genuinely different slots',
          );
        }
      }
      // Cheapest first.
      expect(
        windows.first.averagePrice <= windows[1].averagePrice,
        isTrue,
      );
    });

    test('take caps the number of options', () {
      final rows = day(List.filled(12, '0.10'));
      expect(
        rows.cheapestWindows(const Duration(hours: 2), take: 2),
        hasLength(2),
      );
    });
  });

  group('costFor', () {
    test('prices a load exactly, with no floating point drift', () {
      // 2 h at 0.20 EUR/kWh drawing 1000 W = 2 kWh = 0.40 EUR.
      final window = day(['0.20', '0.20']).cheapestWindow(
        const Duration(hours: 2),
      )!;

      expect(window.costFor(1000), Decimal.parse('0.4'));
    });

    test('prices a partial-kilowatt load', () {
      // 2 h at 0.20 drawing 800 W = 1.6 kWh = 0.32 EUR.
      final window = day(['0.20', '0.20']).cheapestWindow(
        const Duration(hours: 2),
      )!;

      expect(window.costFor(800), Decimal.parse('0.32'));
    });

    test('a negative window yields a negative cost', () {
      final window = day(['-0.10', '-0.10']).cheapestWindow(
        const Duration(hours: 2),
      )!;

      expect(window.costFor(1000), Decimal.parse('-0.2'));
    });
  });

  group('dearestWindow', () {
    test('finds the worst slot, for the savings comparison', () {
      final rows = day(['0.05', '0.05', '0.50', '0.50', '0.20']);

      final worst = rows.dearestWindow(const Duration(hours: 2))!;

      expect(worst.intervals.map((i) => i.id), [2, 3]);
      expect(worst.averagePrice, Decimal.parse('0.50'));
    });

    test('returns null on an empty day', () {
      expect(
        <PowerbillEntity>[].dearestWindow(const Duration(hours: 1)),
        isNull,
      );
    });
  });
}
