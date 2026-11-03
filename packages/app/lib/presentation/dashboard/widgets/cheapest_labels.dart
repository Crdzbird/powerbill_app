import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The caption and the hour in the cheapest-hour card, sized before the
/// price rather than after it.
///
/// With the price sized first and the label given the remainder, a column
/// narrower than a phone left "Cheapest" about fifty points to render in and
/// it broke across two lines mid-word. The price is the long part and the one
/// that can stand to be squeezed, so it takes what is left.
final class CheapestLabels extends StatelessWidget {
  const CheapestLabels({required this.period, super.key});

  /// The publisher's label for the cheapest interval, verbatim.
  final String period;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        context.l10n.cheapestLabel,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.labelMedium?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
      Text(
        period,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.bodyLarge,
      ),
    ],
  );
}
