import 'package:app/models/day_shape.dart';
import 'package:app/models/extensions/clock_label.dart';
import 'package:app/models/extensions/ltr_isolate.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/extensions/taxed_window.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/widgets/window_span.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One of the other slots long enough to run the load in.
///
/// Led by the band glyph of the slot's average rather than a clock icon, so
/// the list speaks the same language as the curve above it: three alarm
/// clocks said only that these were times, which the times already said.
class AlternativeTile extends StatelessWidget {
  const AlternativeTile({
    required this.window,
    required this.appliance,
    this.day = const [],
    super.key,
  });

  final PriceWindow window;
  final Appliance appliance;

  /// The slot's day, to band its average against. Without one the glyph is
  /// left out rather than guessed.
  final List<PowerbillEntity> day;

  PriceBand? get _band {
    final shape = dayShapeOf(day);
    if (shape == null) return null;
    return PriceBand.of(
      window.averagePrice.toDouble(),
      min: shape.min,
      max: shape.max,
      average: shape.average,
    );
  }

  @override
  Widget build(BuildContext context) {
    final band = _band;
    return PlatformTile(
      leading: band == null
          ? null
          : Text(
              band.glyph,
              semanticsLabel: '',
              style: context.textTheme.titleMedium?.copyWith(
                color: PricePositioning.of(context)(band),
              ),
            ),
      title: Text(
        context.l10n.slotRange(
          window.startLabel.clockIn(context),
          window.endLabel.clockIn(context),
        ),
        style: context.textTheme.bodyLarge,
      ),
      subtitle: Text(
        '${formatSpan(context, window.span)}, '
        '${'${window.averageWithTax.roundedIn(context)} '
            '${TextAmountNoTax.defaultUnit}'.ltrIsolated}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.labelMedium,
      ),
      trailing: Text(
        context.l10n.estimatedCost(
          window.costWithTaxFor(appliance.watts).moneyIn(context),
        ),
        style: context.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
