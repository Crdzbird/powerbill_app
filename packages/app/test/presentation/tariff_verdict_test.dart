@TestOn('vm')
library;

import 'package:app/presentation/compare/models/contract_store.dart';
import 'package:app/presentation/compare/models/energy_contract.dart';
import 'package:app/presentation/compare/models/tariff_verdict.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

void main() {
  Decimal price(String value) => Decimal.parse(value);

  /// A working day of 24 hourly intervals, all at [amount].
  ///
  /// 18 August 2026 is a Tuesday, so it has all three bands in it.
  List<PowerbillEntity> flatDay(String amount, {String date = '2026-08-18'}) =>
      intervalsFrom(
        List.filled(24, amount),
        // Midnight in the publication zone, which is what the wall clock the
        // classifier reads is rendered from.
        from: DateTime.utc(2026, 8, 17, 22),
        localDate: date,
      );

  group('a verdict', () {
    test('is not given from too little', () {
      // Two hours of one day is arithmetic, not an answer.
      final short = flatDay('0.10').take(2).toList();

      expect(
        TariffVerdict.of(
          intervals: short,
          contract: EnergyContract.fixed(price('0.20')),
        ),
        isNull,
      );
    });

    test('is not given from an empty cache', () {
      expect(
        TariffVerdict.of(
          intervals: const [],
          contract: EnergyContract.fixed(price('0.20')),
        ),
        isNull,
      );
    });

    test('names the dearer of the two, and by how much', () {
      final verdict = TariffVerdict.of(
        intervals: flatDay('0.10'),
        contract: EnergyContract.fixed(price('0.14')),
      )!;

      expect(verdict.market, price('0.10'));
      expect(verdict.contract, price('0.14'));
      expect(verdict.difference, price('0.04'));
      expect(verdict.contractIsDearer, isTrue);
      expect(verdict.days, 1);
      expect(verdict.hours, 24);
    });

    test('a cheaper contract reads as cheaper', () {
      final verdict = TariffVerdict.of(
        intervals: flatDay('0.20'),
        contract: EnergyContract.fixed(price('0.15')),
      )!;

      expect(verdict.contractIsDearer, isFalse);
      expect(verdict.difference, price('-0.05'));
    });

    test('a hair apart is called level rather than a winner', () {
      // Half a tenth of a cent per kWh is well inside the error of assuming
      // flat use, and dressing that up as advice would be dishonest.
      final verdict = TariffVerdict.of(
        intervals: flatDay('0.10'),
        contract: EnergyContract.fixed(price('0.1005')),
      )!;

      expect(verdict.isTooClose, isTrue);
    });

    test('a banded contract is weighted by the hours in each band', () {
      // A working day is 8 valle hours, 8 llano and 8 punta, so a contract
      // at 0.10 / 0.20 / 0.30 averages 0.20 over it.
      final verdict = TariffVerdict.of(
        intervals: flatDay('0.20'),
        contract: EnergyContract(
          punta: price('0.30'),
          llano: price('0.20'),
          valle: price('0.10'),
        ),
      )!;

      expect(verdict.contract, price('0.20'));
      expect(verdict.isTooClose, isTrue);
    });

    test('a weekend is all valle, so the same contract looks cheaper', () {
      // 22 August 2026 is a Saturday.
      final verdict = TariffVerdict.of(
        intervals: flatDay('0.20', date: '2026-08-22'),
        contract: EnergyContract(
          punta: price('0.30'),
          llano: price('0.20'),
          valle: price('0.10'),
        ),
      )!;

      expect(verdict.contract, price('0.10'));
      expect(verdict.contractIsDearer, isFalse);
    });

    test('counts the days it actually compared', () {
      final verdict = TariffVerdict.of(
        intervals: [
          ...flatDay('0.10'),
          ...flatDay('0.10', date: '2026-08-19'),
        ],
        contract: EnergyContract.fixed(price('0.10')),
      )!;

      expect(verdict.days, 2);
      expect(verdict.hours, 48);
    });
  });

  group('a stored contract', () {
    late PreferencesDataSource preferences;

    setUp(() => preferences = MemoryPreferences());

    test('is absent until somebody enters one', () {
      expect(preferences.energyContract, isNull);
    });

    test('survives storage exactly', () async {
      await preferences.setEnergyContract(
        EnergyContract(
          punta: price('0.2145'),
          llano: price('0.1533'),
          valle: price('0.0891'),
        ),
      );

      final stored = preferences.energyContract!;
      expect(stored.punta, price('0.2145'));
      expect(stored.valle, price('0.0891'));
      expect(stored.isFixed, isFalse);
    });

    test('forgetting removes it rather than zeroing it', () async {
      await preferences.setEnergyContract(EnergyContract.fixed(price('0.15')));

      await preferences.setEnergyContract(null);

      // A contract at zero would compare as free power and report an
      // enormous saving.
      expect(preferences.energyContract, isNull);
    });

    test('nonsense is not a contract', () {
      expect(EnergyContract.parse('{'), isNull);
      expect(EnergyContract.parse('{"punta":"x"}'), isNull);
      expect(
        EnergyContract.parse('{"punta":"-1","llano":"1","valle":"1"}'),
        isNull,
      );
    });
  });
}
