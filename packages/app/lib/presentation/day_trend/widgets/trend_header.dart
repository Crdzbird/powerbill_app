import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The hourly list's column header: what the list is, and what its two
/// columns of figures are in.
///
/// ## The clearest case of repetition in the app
///
/// Every row used to carry `EUR/kWh (incl. tax)` on its taxed figure and
/// `EUR/kWh (excl. tax)` on the one under it. Twenty-four rows, forty-eight
/// copies of a string longer than the numbers it qualified, none of which
/// changed from one row to the next. The unit belongs to the column, so it is
/// written once at the top of it and the rows carry numbers.
///
/// Not pinned. A pinned sliver needs a fixed extent, and this one is three
/// lines of text whose height moves with the accessibility size, so the
/// extent would be wrong at exactly the setting where being wrong costs most.
/// It sits at the top of the list instead, which on a phone is what the sheet
/// rests on and what is on screen before anybody scrolls.
///
/// A `Wrap` rather than a `Row`. At the accessibility sizes the title and two
/// seventeen-character captions are wider than a phone, and a Row overflows
/// where this puts the captions on a line of their own. Scaling them down
/// instead would be taking back the size that was asked for.
final class TrendHeader extends StatelessWidget {
  const TrendHeader({this.shimmer = false, super.key});

  /// Greyed out, so the list does not jump when the prices arrive.
  final bool shimmer;

  @override
  Widget build(BuildContext context) {
    const unit = TextAmountNoTax.defaultUnit;
    final caption = context.textTheme.labelSmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );

    final content = Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.end,
      spacing: PowerbillSpacing.space3,
      children: [
        Text(
          context.l10n.chronologicalPrice,
          style: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(context.l10n.unitWithTax(unit.ltrIsolated), style: caption),
            Text(context.l10n.unitNoTax(unit.ltrIsolated), style: caption),
          ],
        ),
      ],
    );

    return ColoredBox(
      color: context.colorScheme.surfaceContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          PowerbillSpacing.space4,
          PowerbillSpacing.space3,
          PowerbillSpacing.space4,
          PowerbillSpacing.space2,
        ),
        child: shimmer ? content.shimmer(context) : content,
      ),
    );
  }
}
