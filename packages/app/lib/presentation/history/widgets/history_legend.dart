import 'package:app/models/extensions/build_context_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The cheap-to-dear ramp under the month grid, with a word at each end.
///
/// The gradient repeats what the grid's cells are coloured by, so the two are
/// read together — and the words are what keep it usable when the colours are
/// not distinguishable, which is the same bargain every price band in the app
/// makes.
class HistoryLegend extends StatelessWidget {
  const HistoryLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        spacing: 8,
        children: [
          Text(
            context.l10n.cheaperLegend,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          Expanded(
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                gradient: LinearGradient(
                  colors: [
                    context.colorScheme.primary.withValues(alpha: 0.12),
                    context.colorScheme.primary.withValues(alpha: 0.67),
                  ],
                ),
              ),
            ),
          ),
          Text(
            context.l10n.dearerLegend,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
