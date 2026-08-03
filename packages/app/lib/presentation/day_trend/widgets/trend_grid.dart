import 'package:app/models/day_shape.dart';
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

  @override
  Widget build(BuildContext context) {
    final shape = dayShapeOf(_powerbills);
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
                          : positionIn(shape, value),
                    );
                  },
                ),
              ],
      ),
    );
  }
}
