import 'package:app/presentation/dashboard/widgets/band_haptics.dart';
import 'package:app/presentation/dashboard/widgets/band_headline.dart';
import 'package:app/presentation/dashboard/widgets/band_scale.dart';
import 'package:app/presentation/dashboard/widgets/price_figure.dart';
import 'package:app/presentation/dashboard/widgets/price_spoken.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Whether to use power right now, and what it costs if you do.
///
/// That is the order, and it is the inversion this screen needed. It used to
/// lead with `0.03395 EUR/kWh (incl. tax)` at display size and put "Low"
/// underneath at a third the size, so the largest type on the first screen
/// was spent on five decimals nobody acts on and the judgement everybody
/// opens the app for was a footnote to it.
///
/// Four lines, each answering the next question: when, whether, how much, and
/// how that compares with the rest of the day. The gap before the scale is
/// wider because it is a different kind of thing from the figures above it,
/// and the haptic cue is a long press rather than a tap, or a buzzing target
/// would fire on every scroll touch.
final class PriceHero extends StatelessWidget {
  /// Creates the hero.
  const PriceHero({
    required this.amount,
    required this.taxed,
    required this.period,
    required this.band,
    required this.position,
    required this.low,
    required this.high,
    super.key,
  });

  /// The pre-tax price of the current interval, exact.
  final Decimal amount;

  /// The server's taxed figure, or null when the client must work one out.
  final Decimal? taxed;

  /// The publisher's own label for the interval, rendered verbatim.
  final String period;

  /// Where this hour sits within its day, and the same as 0 to 1 for the bar.
  final PriceBand band;
  final double position;

  /// The cheapest and dearest prices of the day, which the scale is drawn
  /// between.
  final Decimal low;
  final Decimal high;

  @override
  Widget build(BuildContext context) {
    final colour = PricePositioning.of(context)(band);

    return Semantics(
      label: spokenPrice(context, amount, band, taxed: taxed),
      hint: context.l10n.bandHapticHint,
      excludeSemantics: true,
      onLongPress: () => _feel(context),
      child: GestureDetector(
        onLongPress: () => _feel(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: PowerbillSpacing.space6,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: PowerbillSpacing.space2,
            children: [
              Text(
                context.l10n.nowWithPeriod(period),
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  letterSpacing: 0.6,
                ),
              ),
              BandHeadline(band: band, colour: colour),
              PriceFigure(amount: amount, taxed: taxed),
              const SizedBox(height: PowerbillSpacing.space2),
              BandScale(
                position: position,
                colour: colour,
                low: low,
                high: high,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Taps today's band out in Morse, when the cue is switched on.
  Future<void> _feel(BuildContext context) =>
      BandHaptics.playIfEnabled(context, band);
}
