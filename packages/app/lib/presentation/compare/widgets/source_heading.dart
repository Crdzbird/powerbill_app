import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Which series this is, what kind it is, and how much it published.
class SourceHeading extends StatelessWidget {
  const SourceHeading({required this.comparison, super.key});

  final SourceComparison comparison;

  @override
  Widget build(BuildContext context) {
    final stats = comparison.stats;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: Text(
                comparison.name,
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (comparison.isDefault)
              DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  child: Text(
                    context.l10n.defaultSourceBadge,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
              ),
          ],
        ),
        Row(
          spacing: 8,
          children: [
            Text(
              // The server's translation when it has one. The local pair
              // stays as the fallback rather than being deleted: the
              // catalogue is a separate request that can fail, and a row
              // saying nothing about which series it is would be worse
              // than one saying it in a slightly older vocabulary.
              comparison.kindLabel.isNotEmpty
                  ? comparison.kindLabel
                  : (comparison.isWholesale
                        ? context.l10n.wholesaleMarket
                        : context.l10n.regulatedTariff),
              style: context.textTheme.labelMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            Text(
              '·',
              style: context.textTheme.labelMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            // Never "24" — the wholesale series publishes 96, and the
            // Spanish DST days have 23 and 25.
            Text(
              context.l10n.intervalsPublished(stats.count),
              style: context.textTheme.labelMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        if (comparison.sameAs case final main?)
          Text(
            context.l10n.sameAsSourceToday(main),
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontStyle: FontStyle.italic,
            ),
          ),
      ],
    );
  }
}
