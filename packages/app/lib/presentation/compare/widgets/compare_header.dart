import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What the screen compares, and on what footing.
///
/// The tax note used to sit at the foot of every card. It says the same thing
/// of all of them, so it is said once here, where it qualifies everything
/// below it rather than repeating under each.
final class CompareHeader extends StatelessWidget {
  /// Creates the header.
  const CompareHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final quiet = context.colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 2,
        children: [
          Text(
            context.l10n.compareSourcesSubtitle,
            style: context.textTheme.bodyMedium?.copyWith(color: quiet),
          ),
          Text(
            context.l10n.pricesExcludeTax,
            style: context.textTheme.labelSmall?.copyWith(color: quiet),
          ),
        ],
      ),
    );
  }
}
