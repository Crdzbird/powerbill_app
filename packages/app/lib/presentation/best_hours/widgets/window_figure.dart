import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One of the two figures the recommended slot is worth: what it costs, and
/// what it saves.
///
/// They were sentences: "About 0.10215 EUR", then "Saves about 0.57718 EUR
/// against the priciest slot", five decimals of a euro in body text, so the
/// payoff of the whole screen read like a footnote. Set as figures, in cents,
/// they are the first thing on the card after the time.
final class WindowFigure extends StatelessWidget {
  /// Creates the figure.
  const WindowFigure({
    required this.label,
    required this.amount,
    required this.caption,
    this.colour,
    super.key,
  });

  /// What the figure is.
  final String label;

  /// The amount in euros, already formatted.
  final String amount;

  /// What it assumes, or what it is measured against.
  final String caption;

  /// The figure's colour, for a saving, which is the good news.
  final Color? colour;

  @override
  Widget build(BuildContext context) {
    final quiet = context.colorScheme.onSurfaceVariant;
    return MergeSemantics(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: PowerbillSpacing.space1,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.labelMedium?.copyWith(color: quiet),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: amount.ltrIsolated,
                    style: context.textTheme.headlineSmall?.copyWith(
                      color: colour,
                      fontWeight: FontWeight.w800,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  TextSpan(
                    text: ' EUR',
                    style: context.textTheme.labelLarge?.copyWith(color: quiet),
                  ),
                ],
              ),
            ),
          ),
          Text(
            caption,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.bodySmall?.copyWith(color: quiet),
          ),
        ],
      ),
    );
  }
}
