import 'package:app/models/day_shape.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The cheapest hour not yet over, when the day's cheapest is behind us.
///
/// At 18:00 a 04:00 low is trivia. Null on a browsed day, which has no now,
/// and while the day's cheapest is still to come.
PowerbillEntity? cheapestAhead(PowerbillLoaded state) {
  final now = state.currentPowerbill;
  final cheapest = state.cheapestPowerbill;
  if (now == null || cheapest == null) return null;
  if (!cheapest.endsAt.isAfter(now.startsAt)) {
    return state.powerbills
        .where((row) => row.endsAt.isAfter(now.startsAt))
        .toList()
        .cheapestBill;
  }
  return null;
}

/// The band [row] falls in across the whole day, as the hero bands it.
PriceBand bandInDay(PowerbillLoaded state, PowerbillEntity row) {
  final shape = dayShapeOf(state.powerbills);
  if (shape == null) return PriceBand.cheap;
  return PriceBand.of(
    row.value.toDouble(),
    min: shape.min,
    max: shape.max,
    average: shape.average,
  );
}
