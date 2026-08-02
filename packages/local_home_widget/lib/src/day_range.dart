import 'package:decimal/decimal.dart';
import 'package:local_home_widget/src/widget_payload_builder.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What a day's prices look like as a whole: its cheapest, its dearest and
/// its mean.
///
/// Walked once and reused, because both the band and the chart height are
/// measured against the same three numbers.
final class DayRange {
  const DayRange._({
    required this.min,
    required this.max,
    required this.average,
  });

  /// Measures [day]. Must not be called with an empty day.
  factory DayRange.of(List<IntervalInput> day) {
    var minimum = day.first.value;
    var maximum = day.first.value;
    var total = Decimal.zero;
    for (final entry in day) {
      if (entry.value < minimum) minimum = entry.value;
      if (entry.value > maximum) maximum = entry.value;
      total += entry.value;
    }
    final average = (total / Decimal.fromInt(day.length)).toDecimal(
      scaleOnInfinitePrecision: 10,
    );
    return DayRange._(
      min: minimum.toDouble(),
      max: maximum.toDouble(),
      average: average.toDouble(),
    );
  }

  /// The cheapest price of the day.
  final double min;

  /// The dearest.
  final double max;

  /// The mean.
  final double average;

  /// Whether every hour costs the same, so there is no shape to draw and no
  /// cheap hour to point at.
  bool get isFlat => max <= min;

  /// The shortest a bar may be drawn, so no hour disappears from the chart.
  static const int minimumBar = 6;

  /// Where [value] sits between [min] and [max], as 0 to 100.
  ///
  /// Scaled against the day's own range rather than from zero: prices
  /// cluster, and a chart drawn from zero would render a day swinging from
  /// 0.08 to 0.25 as a row of near-identical bars, hiding the one thing it
  /// exists to show.
  int heightFor(double value) {
    if (isFlat) return 60;
    return minimumBar +
        ((100 - minimumBar) * ((value - min) / (max - min))).round();
  }

  /// Which band [value] falls in.
  PriceBand bandFor(double value) =>
      PriceBand.of(value, min: min, max: max, average: average);
}
