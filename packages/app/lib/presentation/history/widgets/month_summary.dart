import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/history/cubit/history_cubit.dart';
import 'package:app/presentation/history/widgets/summary_metric.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The month's headline figures: average, cheapest day, priciest day.
///
/// Averaged client-side from the cached pre-tax amounts, which is why the card
/// says so underneath. The API renders only the pre-tax figure, so nothing
/// here carries tax — and with the dashboard showing both, a number with no
/// qualifier left the reader to guess which one it matched.
class MonthSummary extends StatelessWidget {
  const MonthSummary({required this.state, super.key});

  final HistoryLoaded state;

  @override
  Widget build(BuildContext context) {
    final cheapest = state.cheapestDay;
    final dearest = state.dearestDay;

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: PowerbillSpacing.space2,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: PowerbillSpacing.space2,
              children: [
                // Expanded so the metrics share the width rather than claiming
                // intrinsic size and overflowing a 390pt phone.
                Expanded(
                  child: SummaryMetric(
                    label: context.l10n.monthAverage,
                    value: state.monthlyAverage,
                  ),
                ),
                if (cheapest != null)
                  Expanded(
                    child: SummaryMetric(
                      label: context.l10n.cheapestDay,
                      value: cheapest.average,
                      day: cheapest.localDate,
                    ),
                  ),
                if (dearest != null)
                  Expanded(
                    child: SummaryMetric(
                      label: context.l10n.dearestDay,
                      value: dearest.average,
                      day: dearest.localDate,
                    ),
                  ),
              ],
            ),
            // These are averaged client-side from the cached pre-tax amounts,
            // so they carry no tax either — same qualifier, same reason.
            Text(
              context.l10n.pricesExcludeTax,
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
