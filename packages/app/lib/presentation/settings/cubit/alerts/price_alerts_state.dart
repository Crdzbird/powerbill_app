import 'package:app/models/alerts/alert_kind.dart';
import 'package:app/models/extensions/price_alert_kind_extension.dart';
import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';
import 'package:local_powerbill/local_powerbill.dart';

/// What the price alerts section is showing.
///
/// The switches and the chosen price together, because they are one section
/// and the price means nothing without the switch above it. Two cubits would
/// have meant two rebuilds for one tap.
final class PriceAlertsState extends Equatable {
  const PriceAlertsState({
    required this.switches,
    required this.threshold,
    this.tomorrow = false,
    this.weekly = false,
  });

  /// Which alerts have been asked for.
  final Map<PriceAlertKind, bool> switches;

  /// The price the threshold alert watches for, tax included.
  ///
  /// Held whether or not that alert is on, so switching it off and on again
  /// does not lose the figure somebody chose.
  final Decimal threshold;

  /// Whether tomorrow's prices landing is announced.
  ///
  /// Not a [PriceAlertKind]: it is about a day the scheduler is not planning,
  /// and it is shown when the prices arrive rather than booked for a moment.
  final bool tomorrow;

  /// Whether the Sunday evening summary is on.
  final bool weekly;

  /// Whether [kind] is on. Off unless asked for.
  bool isOn(PriceAlertKind kind) => switches[kind] ?? false;

  /// The broadcast alerts switched on, which decide the push topics.
  Set<AlertKind> get broadcasts => {
    for (final MapEntry(:key, :value) in switches.entries)
      if (value && key.alertKind.isBroadcast) key.alertKind,
    if (tomorrow) AlertKind.tomorrowCheapest,
  };

  /// A copy with [kind] set to [enabled].
  PriceAlertsState withSwitch(PriceAlertKind kind, {required bool enabled}) =>
      PriceAlertsState(
        switches: {...switches, kind: enabled},
        threshold: threshold,
        tomorrow: tomorrow,
        weekly: weekly,
      );

  /// A copy with the tomorrow announcement set to [enabled].
  PriceAlertsState withTomorrow({required bool enabled}) => PriceAlertsState(
    switches: switches,
    threshold: threshold,
    tomorrow: enabled,
    weekly: weekly,
  );

  /// A copy with the weekly summary set to [enabled].
  PriceAlertsState withWeekly({required bool enabled}) => PriceAlertsState(
    switches: switches,
    threshold: threshold,
    tomorrow: tomorrow,
    weekly: enabled,
  );

  /// A copy watching for [price] instead.
  PriceAlertsState withThreshold(Decimal price) => PriceAlertsState(
    switches: switches,
    threshold: price,
    tomorrow: tomorrow,
    weekly: weekly,
  );

  @override
  List<Object?> get props => [switches, threshold, tomorrow, weekly];
}
