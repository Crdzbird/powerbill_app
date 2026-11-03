import 'package:app/models/day_shape.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The band the current hour sits in, or null when there is no verdict.
///
/// Null when nothing covers right now, which is every day but today, or when
/// there is no day to measure it against. The hero, the wash behind it and the
/// tiles under it all ask this question, and they must not answer it
/// differently.
PriceBand? currentBandOf(PowerbillLoaded state) {
  final current = state.currentPowerbill;
  final shape = dayShapeOf(state.powerbills);
  if (current == null || shape == null) return null;
  return PriceBand.of(
    current.value.toDouble(),
    min: shape.min,
    max: shape.max,
    average: shape.average,
  );
}
