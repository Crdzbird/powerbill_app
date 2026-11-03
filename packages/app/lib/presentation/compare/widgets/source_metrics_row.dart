import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/compare/widgets/source_metric.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Cheapest, average and dearest for one series, side by side.
///
/// Top-aligned, so the three labels sit on one line although only the average
/// carries the unit under it. Each column is expanded so the three share the
/// width rather than overflowing a 390 point phone at their intrinsic size.
class SourceMetricsRow extends StatelessWidget {
  const SourceMetricsRow({required this.comparison, super.key});

  final SourceComparison comparison;

  @override
  Widget build(BuildContext context) {
    final stats = comparison.stats;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: PowerbillSpacing.space2,
      children: [
        Expanded(
          child: SourceMetric(
            label: context.l10n.cheapestLabel,
            value: stats.min,
            unit: comparison.unit,
          ),
        ),
        Expanded(
          child: SourceMetric(
            label: context.l10n.averagePriceLabel,
            value: stats.average,
            unit: comparison.unit,
            emphasised: true,
          ),
        ),
        Expanded(
          child: SourceMetric(
            label: context.l10n.dearestLabel,
            value: stats.max,
            unit: comparison.unit,
          ),
        ),
      ],
    );
  }
}
