import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/presentation/dashboard/widgets/cheapest_labels.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The cheapest hour of the day, which is the question behind the question.
///
/// Knowing this hour is expensive is only half an answer. The useful half is
/// when to do it instead, and the cubit was already working this out for the
/// notifications while nothing on screen ever showed it.
///
/// The figure carries no unit. It is the same unit as the price above it,
/// stated once there, and three copies of `EUR/kWh (incl. tax)` on one screen
/// is how two facts come to read as clutter.
///
/// Both halves are flexed rather than one sized and the other given what is
/// left. Either way round one of them overflows at an accessibility text
/// size, and this card was rendering in no test until the cheapest hour
/// stopped coming from a database query that could return nothing.
final class CheapestToday extends StatelessWidget {
  const CheapestToday({
    required this.amount,
    required this.taxed,
    required this.period,
    super.key,
  });

  /// The pre-tax price of that hour, and the taxed figure the server sent for
  /// it where there is one.
  final Decimal amount;
  final Decimal? taxed;

  /// The publisher's label for it, verbatim.
  final String period;

  @override
  Widget build(BuildContext context) {
    final colour = PricePositioning.of(context).cheap;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: PowerbillSpacing.space6,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(PowerbillRadius.lg),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: PowerbillSpacing.space4,
            vertical: PowerbillSpacing.space3,
          ),
          child: Row(
            spacing: PowerbillSpacing.space3,
            children: [
              Text(
                PriceBand.cheap.glyph,
                style: context.textTheme.labelLarge?.copyWith(color: colour),
                semanticsLabel: '',
              ),
              Expanded(flex: 3, child: CheapestLabels(period: period)),
              Expanded(
                flex: 2,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    (taxed ?? amount.withIva).roundedIn(context).ltrIsolated,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleSmall?.copyWith(
                      color: colour,
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
