import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/widgets/charge_link.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What the screen is for, which basis its prices are on, and the way through
/// to the charge planner.
///
/// The basis is here rather than on each figure. It used to be appended to
/// every unit price on the screen, where the card's half-row and the
/// alternatives' subtitle both ran out of width and broke it mid-phrase, so
/// the line ended `(excl.` and the next one began `tax)`. One statement
/// covering everything below it says the same thing and breaks nothing.
final class BestHoursIntro extends StatelessWidget {
  const BestHoursIntro({required this.appliance, super.key});

  final Appliance appliance;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Text(
            context.l10n.bestHoursSubtitle,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Text(
            context.l10n.pricesIncludeTax,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        ChargeLink(appliance: appliance),
      ],
    );
  }
}
