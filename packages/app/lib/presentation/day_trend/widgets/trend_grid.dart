import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/day_trend/widgets/trend_row.dart';
import 'package:flutter/material.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class TrendGrid extends StatelessWidget {
  const TrendGrid({
    super.key,
    List<PowerbillEntity> powerbills = const [],
    ScrollController? scrollController,
    bool shimmer = false,
  }) : _scrollController = scrollController,
       _powerbills = powerbills,
       _shimmer = shimmer;

  factory TrendGrid.shimmer({ScrollController? scrollController}) =>
      TrendGrid(shimmer: true, scrollController: scrollController);

  final List<PowerbillEntity> _powerbills;
  final ScrollController? _scrollController;
  final bool _shimmer;

  /// The day's shape, as the three numbers a band is measured against.
  ///
  /// Computed once per build rather than per row: each of these walks the
  /// whole list, and the wholesale series publishes ninety-six rows.
  ///
  /// This is where the stats cross into `double`, and the only place they do.
  /// A band is a visual bucket, not arithmetic — every amount on screen is
  /// still rendered from the exact `Decimal`.
  ({double min, double max, double average})? _dayShape() {
    final minimum = _powerbills.lowestAmount;
    final maximum = _powerbills.highestAmount;
    final average = _powerbills.calculateAverageAmount();
    if (minimum == null || maximum == null || average == null) return null;
    return (
      min: minimum.toDouble(),
      max: maximum.toDouble(),
      average: average.toDouble(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shape = _dayShape();
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(15),
      ),
      child: CustomScrollView(
        controller: _scrollController,
        semanticChildCount: _shimmer ? 5 : _powerbills.length,
        slivers: _shimmer
            ? [
                SliverPadding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      context.l10n.chronologicalPrice,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ).shimmer(context),
                  ),
                ),
                SliverList.separated(
                  itemCount: 5,
                  separatorBuilder: (_, _) => Divider(
                    color: context.colorScheme.outline,
                    endIndent: context.width * .05,
                    indent: context.width * .05,
                  ),

                  itemBuilder: (_, _) => const TrendRow.shimmer(),
                ),
              ]
            : [
                SliverPadding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      context.l10n.chronologicalPrice,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                // No separators any more. Every row carries a bar, and a bar
                // every few pixels already gives the list its rhythm — a rule
                // between each pair on top of that was one line too many.
                SliverList.builder(
                  itemCount: _powerbills.length,
                  itemBuilder: (sContext, index) {
                    final powerbill = _powerbills[index];
                    final value = powerbill.value.toDouble();
                    return TrendRow(
                      powerbill: powerbill,
                      band: shape == null
                          ? PriceBand.average
                          : PriceBand.of(
                              value,
                              min: shape.min,
                              max: shape.max,
                              average: shape.average,
                            ),
                      fraction: shape == null
                          ? 0.5
                          : _fraction(value, shape.min, shape.max),
                    );
                  },
                ),
              ],
      ),
    );
  }
}

/// Where [value] sits between [min] and [max], as 0 to 1.
///
/// A day whose hours are all priced identically has no range to sit in, so
/// every bar goes to the middle rather than dividing by zero or drawing
/// twenty-four full ones.
double _fraction(double value, double min, double max) {
  final span = max - min;
  if (span <= 0) return 0.5;
  return ((value - min) / span).clamp(0.0, 1.0);
}
