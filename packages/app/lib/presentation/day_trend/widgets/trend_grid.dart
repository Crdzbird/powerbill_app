import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter/material.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/models/extensions/widget_extension.dart';
import 'package:power_bill/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:power_bill/presentation/dashboard/widgets/text_amount_tax.dart';
import 'package:power_bill/presentation/dashboard/widgets/time_period.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/widgets/platform_tile.dart'; // for formatting date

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
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(15),
      ),
      child: CustomScrollView(
        controller: _scrollController,
        semanticChildCount: _shimmer ? 5 : _powerbills.length,
        slivers:
            _shimmer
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
                    separatorBuilder:
                        (_, __) => Divider(
                          color: context.colorScheme.outline,
                          endIndent: context.width * .05,
                          indent: context.width * .05,
                        ),

                    itemBuilder: (sContext, _) {
                      return PlatformTile(
                        title: TimePeriod.shimmer(),
                        trailing: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 5,
                          children: [
                            TextAmountNoTax.shimmer(),
                            TextAmountTax.shimmer(),
                          ],
                        ),
                      ).shimmer(sContext);
                    },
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
                    separatorBuilder:
                        (context, index) => Divider(
                          color: context.colorScheme.outline,
                          endIndent: context.width * .05,
                          indent: context.width * .05,
                        ),
                    itemBuilder: (sContext, index) {
                      final powerbill = _powerbills[index];
                      return PlatformTile(
                        title: TimePeriod.period(
                          from: powerbill.start.toLocale(isUtc: true),
                          to: powerbill.end.toLocale(isUtc: true),
                          style: context.textTheme.labelMedium,
                        ),
                        trailing: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 5,
                          children: [
                            TextAmountNoTax.amount(
                              amount: powerbill.amount,
                              style: context.textTheme.labelMedium,
                            ),
                            TextAmountTax.amount(
                              amount: powerbill.ivaAmount,
                              style: context.textTheme.labelMedium,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
      ),
    );
  }
}
