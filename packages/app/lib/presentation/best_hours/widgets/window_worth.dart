import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/extensions/taxed_window.dart';
import 'package:app/models/extensions/whole_number.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/widgets/window_figure.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What the recommended slot is worth: its cost and its saving side by side,
/// and the average price they rest on.
///
/// The saving only appears when there is one. A flat day has no better slot
/// to recommend over a worse one, and "saves 0.00 EUR" is a figure that makes
/// the whole screen look pointless on the one day it has nothing to say.
final class WindowWorth extends StatelessWidget {
  /// Creates the figures for running [appliance] in [window].
  const WindowWorth({
    required this.window,
    required this.appliance,
    required this.saving,
    super.key,
  });

  final PriceWindow window;
  final Appliance appliance;
  final Decimal? saving;

  @override
  Widget build(BuildContext context) {
    final saving = this.saving;
    final caption = context.textTheme.labelMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Expanded(
              child: WindowFigure(
                label: context.l10n.windowCostLabel,
                amount: window.costWithTaxFor(appliance.watts).moneyIn(context),
                caption: context.l10n.assumesPower(
                  appliance.watts.wholeIn(context),
                ),
              ),
            ),
            if (saving != null && saving > Decimal.zero)
              Expanded(
                child: WindowFigure(
                  label: context.l10n.windowSavingLabel,
                  amount: saving.moneyIn(context),
                  caption: context.l10n.windowSavingDetail,
                  colour: PricePositioning.of(context).cheap,
                ),
              ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(context.l10n.averagePriceLabel, style: caption),
            ),
            Flexible(
              child: Text(
                '${window.averageWithTax.roundedIn(context)} '
                        '${TextAmountNoTax.defaultUnit}'
                    .ltrIsolated,
                textAlign: TextAlign.end,
                style: caption?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
