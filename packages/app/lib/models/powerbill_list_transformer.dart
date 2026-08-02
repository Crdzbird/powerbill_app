import 'package:fl_chart/fl_chart.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Turns intervals into chart points.
extension PowerbillListTransformer on List<PowerbillEntity> {
  /// One flat step per interval, as `(fractional hour, price)` pairs.
  ///
  /// The x-axis comes from the pre-rendered wall-clock strings, so a
  /// 15-minute row lands at `0.25` just as naturally as an hourly one lands at
  /// `1.0` — and it renders identically whatever the device's timezone is.
  ///
  /// The y-axis is the exact `Decimal` price converted to a `double` here and
  /// only here. That is a pixel coordinate, not a stored value: the canonical
  /// price stays the API's decimal string all the way to this last step.
  /// Negative prices are passed straight through — the wholesale series really
  /// does go below zero.
  List<FlSpot> toFlSpots() {
    if (isEmpty) return [];
    final spots = <FlSpot>[];
    for (final entity in this) {
      final price = entity.value.toDouble();
      spots
        ..add(FlSpot(entity.fractionalStartHour, price))
        ..add(FlSpot(entity.fractionalEndHour, price));
    }
    return spots;
  }
}
