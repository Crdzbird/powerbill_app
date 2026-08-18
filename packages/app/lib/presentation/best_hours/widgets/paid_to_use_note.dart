import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The line that says this window is priced below zero.
///
/// Real, and worth calling out: the wholesale series goes below zero when
/// Spanish solar output is high, and being paid to run something is the kind
/// of thing nobody believes without being told plainly.
class PaidToUseNote extends StatelessWidget {
  const PaidToUseNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 6,
      children: [
        Icon(
          Icons.trending_down,
          size: 16,
          color: context.colorScheme.onPrimaryContainer,
        ),
        Expanded(
          child: Text(
            context.l10n.paidToUse,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onPrimaryContainer,
            ),
          ),
        ),
      ],
    );
  }
}
