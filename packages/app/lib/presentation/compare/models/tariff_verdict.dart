import 'package:app/presentation/compare/models/energy_contract.dart';
import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';
import 'package:local_powerbill/local_powerbill.dart';

/// What a contract would have come to against what PVPC did.
///
/// ## The assumption, stated once and shown on screen
///
/// Nobody tells this app how much power they used in which hour, so it cannot
/// know what either tariff would really have billed. It compares the two
/// averages over the same hours, which is the comparison you get if you use
/// the same amount in every hour. That is not any household's true profile,
/// and the screen says so rather than presenting a number as a bill.
///
/// It is still worth showing. A contract dearer than PVPC at every hour of a
/// month is dearer whatever the profile, and that is the case the comparison
/// exists to catch.
final class TariffVerdict extends Equatable {
  const TariffVerdict({
    required this.market,
    required this.contract,
    required this.hours,
    required this.days,
  });

  /// Works one out, or null when there is nothing to compare.
  ///
  /// Null on an empty cache, and null when no interval could be classified
  /// into a band. A verdict from two hours of one day would be arithmetic
  /// rather than an answer.
  static TariffVerdict? of({
    required List<PowerbillEntity> intervals,
    required EnergyContract contract,
    int minimumHours = 24,
  }) {
    var market = Decimal.zero;
    var mine = Decimal.zero;
    var hours = 0;
    final days = <String>{};

    for (final interval in intervals) {
      final period = interval.tariffPeriod;
      if (period == null) continue;
      market += interval.value;
      mine += contract.priceFor(period);
      hours += 1;
      days.add(interval.localDate);
    }

    if (hours < minimumHours) return null;
    final count = Decimal.fromInt(hours);
    return TariffVerdict(
      market: (market / count).toDecimal(scaleOnInfinitePrecision: 10),
      contract: (mine / count).toDecimal(scaleOnInfinitePrecision: 10),
      hours: hours,
      days: days.length,
    );
  }

  /// What PVPC averaged over the hours compared, before tax.
  final Decimal market;

  /// What the contract would have averaged over the same hours.
  final Decimal contract;

  /// How much was compared.
  final int hours;
  final int days;

  /// How much more the contract charges per kWh. Negative when it is cheaper.
  Decimal get difference => contract - market;

  /// Whether the contract is the dearer of the two.
  bool get contractIsDearer => difference > Decimal.zero;

  /// Whether the two are close enough that the answer is "it depends".
  ///
  /// A tenth of a cent per kWh is roughly fifty cents a year on a typical
  /// household, which is well inside the error of assuming flat use. Calling
  /// that a winner would be dressing up noise as advice.
  bool get isTooClose => difference.abs() < Decimal.parse('0.001');

  @override
  List<Object?> get props => [market, contract, hours, days];
}
