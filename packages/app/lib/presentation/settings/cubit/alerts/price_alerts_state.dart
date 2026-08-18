import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';
import 'package:local_powerbill/local_powerbill.dart';

/// What the price alerts section is showing.
///
/// The switches and the chosen price together, because they are one section
/// and the price means nothing without the switch above it. Two cubits would
/// have meant two rebuilds for one tap.
final class PriceAlertsState extends Equatable {
  const PriceAlertsState({required this.switches, required this.threshold});

  /// Which alerts have been asked for.
  final Map<PriceAlertKind, bool> switches;

  /// The price the threshold alert watches for, tax included.
  ///
  /// Held whether or not that alert is on, so switching it off and on again
  /// does not lose the figure somebody chose.
  final Decimal threshold;

  /// Whether [kind] is on. Off unless asked for.
  bool isOn(PriceAlertKind kind) => switches[kind] ?? false;

  /// A copy with [kind] set to [enabled].
  PriceAlertsState withSwitch(PriceAlertKind kind, {required bool enabled}) =>
      PriceAlertsState(
        switches: {...switches, kind: enabled},
        threshold: threshold,
      );

  /// A copy watching for [price] instead.
  PriceAlertsState withThreshold(Decimal price) =>
      PriceAlertsState(switches: switches, threshold: price);

  @override
  List<Object?> get props => [switches, threshold];
}
