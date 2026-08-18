import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/compare/widgets/source_metric.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Cheapest, average and dearest for one series, side by side.
class SourceMetricsRow extends StatelessWidget {
  const SourceMetricsRow({required this.comparison, super.key});

  final SourceComparison comparison;

  @override
  Widget build(BuildContext context) {
    final stats = comparison.stats;

    return Row(
      // A gap between the columns, or the unit of one runs into the value of
      // the next and `€/kWh0.34502` reads as one token.
      spacing: PowerbillSpacing.space2,
      children: [
        // Expanded so three metrics share the width instead of
        // claiming their intrinsic size and overflowing a 390pt
        // phone.
        Expanded(
          child: SourceMetric(
            label: context.l10n.cheapestLabel,
            value: stats.min,
            valueLabel: stats.minLabel,
            unit: comparison.unit,
          ),
        ),
        Expanded(
          child: SourceMetric(
            label: context.l10n.averagePriceLabel,
            value: stats.average,
            valueLabel: stats.averageLabel,
            unit: comparison.unit,
            emphasised: true,
          ),
        ),
        Expanded(
          child: SourceMetric(
            label: context.l10n.dearestLabel,
            value: stats.max,
            valueLabel: stats.maxLabel,
            unit: comparison.unit,
          ),
        ),
      ],
    );
  }
}
