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
                SliverList.separated(
                  itemCount: _powerbills.length,
                  separatorBuilder: (context, index) => Divider(
                    color: context.colorScheme.outline,
                    endIndent: context.width * .05,
                    indent: context.width * .05,
                  ),
                  itemBuilder: (sContext, index) {
                    final powerbill = _powerbills[index];
                    return TrendRow(
                      powerbill: powerbill,
                      band: shape == null
                          ? PriceBand.average
                          : PriceBand.of(
                              powerbill.value.toDouble(),
                              min: shape.min,
                              max: shape.max,
                              average: shape.average,
                            ),
                    );
                  },
                ),
              ],
      ),
    );
  }
}
