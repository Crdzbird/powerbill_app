import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/legal/legal_section.dart';
import 'package:powerbill_ui/src/tokens/powerbill_radius.dart';
import 'package:powerbill_ui/src/tokens/powerbill_spacing.dart';

/// One section of a legal document: badge, heading, paragraphs, bullets.
class LegalSectionView extends StatelessWidget {
  /// Creates the section.
  const LegalSectionView({
    required this.section,
    required this.muted,
    super.key,
  });

  /// The section to render.
  final LegalSection section;

  /// The muted foreground the host resolved once.
  final Color muted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: PowerbillSpacing.space5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (section.number case final number?) ...[
                _NumberBadge(number: number),
                const SizedBox(width: PowerbillSpacing.space3),
              ],
              Expanded(
                child: Text(
                  section.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          for (final paragraph in section.paragraphs) ...[
            const SizedBox(height: PowerbillSpacing.space2),
            Text(paragraph, style: theme.textTheme.bodyMedium),
          ],
          for (final bullet in section.bullets) ...[
            const SizedBox(height: PowerbillSpacing.space2),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('•  ', style: theme.textTheme.bodyMedium),
                Expanded(
                  child: Text(bullet, style: theme.textTheme.bodyMedium),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _NumberBadge extends StatelessWidget {
  const _NumberBadge({required this.number});

  final String number;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(PowerbillRadius.sm),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: PowerbillSpacing.space2,
          vertical: 2,
        ),
        child: Text(
          number,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSecondaryContainer,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
