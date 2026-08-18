import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';
import 'package:local_powerbill/local_powerbill.dart';

/// What somebody actually pays for a kWh.
///
/// Two shapes, because Spanish households are on one or the other: a single
/// price at all hours, which is what most fixed offers are, or the three bands
/// of a 2.0TD contract. Both are stored as exact decimals, in the same terms
/// as the published amounts, which is before tax.
final class EnergyContract extends Equatable {
  const EnergyContract({
    required this.punta,
    required this.llano,
    required this.valle,
  });

  /// A contract charging the same at every hour.
  const EnergyContract.fixed(Decimal price)
    : this(punta: price, llano: price, valle: price);

  /// Reads one back, or null when there is nothing usable stored.
  static EnergyContract? parse(String? stored) {
    if (stored == null || stored.isEmpty) return null;
    final decoded = _decode(stored);
    if (decoded is! Map<String, Object?>) return null;
    final punta = Decimal.tryParse('${decoded['punta']}');
    final llano = Decimal.tryParse('${decoded['llano']}');
    final valle = Decimal.tryParse('${decoded['valle']}');
    if (punta == null || llano == null || valle == null) return null;
    if (punta < Decimal.zero) return null;
    return EnergyContract(punta: punta, llano: llano, valle: valle);
  }

  /// The three prices. All equal on a fixed contract.
  final Decimal punta;
  final Decimal llano;
  final Decimal valle;

  /// Whether the same price applies at every hour.
  bool get isFixed => punta == llano && llano == valle;

  /// What this contract charges for [period].
  Decimal priceFor(TariffPeriod period) => switch (period) {
    TariffPeriod.punta => punta,
    TariffPeriod.llano => llano,
    TariffPeriod.valle => valle,
  };

  /// Written back exactly as [parse] reads it.
  String toJson() => jsonEncode({
    'punta': punta.toString(),
    'llano': llano.toString(),
    'valle': valle.toString(),
  });

  static Object? _decode(String stored) {
    try {
      return jsonDecode(stored);
    } on FormatException {
      return null;
    }
  }

  @override
  List<Object?> get props => [punta, llano, valle];
}
