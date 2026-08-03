import 'package:local_powerbill/local_powerbill.dart';

/// The three numbers a `PriceBand` is measured against.
typedef DayShape = ({double min, double max, double average});

/// The day's shape, or null when there is nothing to measure.
///
/// Computed once per build rather than per row: each of these walks the whole
/// list, and the wholesale series publishes ninety-six of them.
///
/// This is where the stats cross into `double`, and the only place they do. A
/// band is a visual bucket, not arithmetic — every amount on screen is still
/// rendered from the exact `Decimal`.
DayShape? dayShapeOf(List<PowerbillEntity> powerbills) {
  final minimum = powerbills.lowestAmount;
  final maximum = powerbills.highestAmount;
  final average = powerbills.calculateAverageAmount();
  if (minimum == null || maximum == null || average == null) return null;
  return (
    min: minimum.toDouble(),
    max: maximum.toDouble(),
    average: average.toDouble(),
  );
}

/// Where [value] sits between the day's cheapest and dearest, as 0 to 1.
///
/// A day whose hours are all priced the same has no range to sit in, so
/// everything goes to the middle rather than dividing by zero.
double positionIn(DayShape shape, double value) {
  final span = shape.max - shape.min;
  if (span <= 0) return 0.5;
  return ((value - shape.min) / span).clamp(0.0, 1.0);
}
