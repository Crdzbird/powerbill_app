import 'package:app/presentation/compare/cubit/compare_cubit.dart';

/// The one price axis every source is drawn against.
///
/// Shared, because that is the whole comparison. Each card drawn against its
/// own range would put every source's cheapest hour at the left edge and its
/// dearest at the right, and three identical bars say nothing. Against one
/// axis the wholesale series visibly reaches further down than the regulated
/// tariff, which is what the screen is there to show.
///
/// Null when no source published anything to draw.
({double min, double max})? compareAxis(List<SourceComparison> rows) {
  final values = [
    for (final row in rows) ...[row.stats.min, row.stats.max],
  ].nonNulls.map((value) => value.toDouble()).toList();
  if (values.isEmpty) return null;
  return (
    min: values.reduce((a, b) => a < b ? a : b),
    max: values.reduce((a, b) => a > b ? a : b),
  );
}
