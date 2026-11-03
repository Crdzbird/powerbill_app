import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/widgets/best_window_card.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One of the other slots long enough to run the load in.
///
/// Its own file rather than another private class in the view, which is at the
/// size this repository budgets for a source file and is a list of slivers
/// rather than a place to draw a row.
class AlternativeTile extends StatelessWidget {
  const AlternativeTile({
    required this.window,
    required this.appliance,
    super.key,
  });

  final PriceWindow window;
  final Appliance appliance;

  @override
  Widget build(BuildContext context) {
    return PlatformTile(
      leading: Icon(
        Icons.schedule,
        color: context.colorScheme.onSurfaceVariant,
      ),
      title: Text(
        context.l10n.slotRange(window.startLabel, window.endLabel),
        style: context.textTheme.bodyLarge,
      ),
      subtitle: Text(
        '${formatSpan(context, window.span)}, '
        '${'${window.averagePrice.preciseIn(context)} '
            '${TextAmountNoTax.defaultUnit}'.ltrIsolated}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.labelMedium,
      ),
      trailing: Text(
        context.l10n.estimatedCost(window.costFor(appliance.watts).asPrice),
        style: context.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
