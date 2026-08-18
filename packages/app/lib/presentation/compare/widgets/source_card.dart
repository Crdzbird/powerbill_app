import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/compare/widgets/source_heading.dart';
import 'package:app/presentation/compare/widgets/source_metrics_row.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One price series, with its aggregates for the day.
///
/// Its own file rather than another private class in the view, which is a list
/// of slivers and was at the size this repository budgets for a source file.
class SourceCard extends StatelessWidget {
  const SourceCard({required this.comparison, super.key});

  final SourceComparison comparison;

  @override
  Widget build(BuildContext context) {
    final stats = comparison.stats;

    return PlatformCard(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            SourceHeading(comparison: comparison),
            const PlatformDivider(height: 4),
            // Null aggregates mean the source published nothing. Rendering a
            // zero here would claim power was free that day.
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
            // Once under the row, not three times inside it: the qualifier is
            // the same for all three and there is no width for it in a
            // 390pt column. The API renders only the pre-tax figure, so
            // saying nothing left the reader to guess which of the two the
            // dashboard's pair these match.
            if (stats.hasData)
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
