import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What this hour costs, under the verdict that qualifies it.
///
/// ## The unit is stated once
///
/// The dashboard used to carry `EUR/kWh (incl. tax)` three times: on the
/// taxed figure, on the untaxed one and again on the cheapest-hour card. The
/// unit does not change between them, and a string longer than the number it
/// qualifies, repeated, is how a screen with two facts on it reads as
/// cluttered. It is a caption here, below both figures, and nowhere else on
/// the screen.
///
/// ## Both figures, because the listing promises both
///
/// The taxed one is what a bill charges and is set larger. The pre-tax one is
/// what the market publishes, and it is the figure the Compare screen and the
/// hourly list are measured in, so dropping it would leave the dashboard
/// quoting a number the rest of the app does not.
final class PriceFigure extends StatelessWidget {
  /// Creates the figure.
  const PriceFigure({required this.amount, required this.taxed, super.key});

  /// The pre-tax price, exact.
  final Decimal amount;

  /// The taxed figure the server sent, or null when the client must work one
  /// out from [amount].
  final Decimal? taxed;

  @override
  Widget build(BuildContext context) {
    final caption = context.textTheme.labelMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    final figure = (taxed ?? amount.withIva).roundedIn(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: PowerbillSpacing.space1,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            figure.ltrIsolated,
            style: context.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        Text(
          context.l10n.unitWithTax(TextAmountNoTax.defaultUnit.ltrIsolated),
          style: caption,
          textAlign: TextAlign.center,
        ),
        Text(
          context.l10n.costRenderedNoTax(amount.roundedIn(context).ltrIsolated),
          style: caption?.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
