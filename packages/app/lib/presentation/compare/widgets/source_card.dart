import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/compare/widgets/source_heading.dart';
import 'package:app/presentation/compare/widgets/source_metrics_row.dart';
import 'package:app/presentation/compare/widgets/source_range_bar.dart';
import 'package:app/presentation/widgets/raised_surface.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One price series, with its aggregates for the day.
///
/// A source with no aggregates published nothing, and says so: rendering a
/// zero would claim power was free that day.
///
/// Its own file rather than another private class in the view, which is a list
/// of slivers and was at the size this repository budgets for a source file.
class SourceCard extends StatelessWidget {
  const SourceCard({required this.comparison, this.axis, super.key});

  final SourceComparison comparison;

  /// The price axis every card on screen shares, for the range bar.
  final ({double min, double max})? axis;

  @override
  Widget build(BuildContext context) {
    final stats = comparison.stats;

    final axis = this.axis;
    final low = comparison.low;
    final high = comparison.high;
    final average = comparison.average;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      decoration: raisedSurface(context),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            SourceHeading(comparison: comparison),
            if (axis != null && low != null && high != null && average != null)
              ExcludeSemantics(
                child: SourceRangeBar(
                  low: low.toDouble(),
                  average: average.toDouble(),
                  high: high.toDouble(),
                  axis: axis,
                ),
              ),
            if (!stats.hasData)
              Text(
                context.l10n.noDataPublished,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                ),
              )
            else
              SourceMetricsRow(comparison: comparison),
          ],
        ),
      ),
    );
  }
}
