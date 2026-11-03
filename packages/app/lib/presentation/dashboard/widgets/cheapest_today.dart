import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/presentation/dashboard/widgets/day_tile.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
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
    return DayTile(
      label: context.l10n.cheapestLabel,
      value: (taxed ?? amount.withIva).roundedIn(context).ltrIsolated,
      detail: period,
      valueColour: colour,
      glyph: PriceBand.cheap.glyph,
      glyphColour: colour,
    );
  }
}
