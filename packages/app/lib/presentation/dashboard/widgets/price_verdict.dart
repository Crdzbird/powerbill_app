import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/day_trend/widgets/trend_price_bar.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The band, said in words and shown as a position.
///
/// Three channels, because one is never enough: the glyph carries it on a
/// greyscale screen, the words carry it to a screen reader, and the bar shows
/// how near an edge of the day this hour actually is — "cheap" at the top of
/// its band and "cheap" at the very bottom are worth telling apart.
class PriceVerdict extends StatelessWidget {
  /// Creates the verdict.
  const PriceVerdict({
    required this.band,
    required this.colour,
    required this.position,
    super.key,
  });

  /// Where this hour sits within its day.
  final PriceBand band;

  /// The band's colour, resolved once by the parent.
  final Color colour;

  /// The same position as 0 to 1, for the bar.
  final double position;

  @override
  Widget build(BuildContext context) {
    final label = switch (band) {
      PriceBand.cheap => context.l10n.bandCheap,
      PriceBand.average => context.l10n.bandAverage,
      PriceBand.above => context.l10n.bandAbove,
      PriceBand.top => context.l10n.bandTop,
    };

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              band.glyph,
              style: context.textTheme.labelLarge?.copyWith(color: colour),
              semanticsLabel: '',
            ),
            const SizedBox(width: PowerbillSpacing.space2),
            Text(
              label,
              style: context.textTheme.titleSmall?.copyWith(
                color: colour,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: PowerbillSpacing.space2),
        TrendPriceBar(fraction: position, colour: colour),
      ],
    );
  }
}
