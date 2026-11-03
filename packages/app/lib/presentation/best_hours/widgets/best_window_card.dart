import 'package:app/models/day_shape.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/widgets/paid_to_use_note.dart';
import 'package:app/presentation/best_hours/widgets/share_plan_button.dart';
import 'package:app/presentation/best_hours/widgets/window_actions.dart';
import 'package:app/presentation/best_hours/widgets/window_card_surface.dart';
import 'package:app/presentation/best_hours/widgets/window_curve.dart';
import 'package:app/presentation/best_hours/widgets/window_headline.dart';
import 'package:app/presentation/best_hours/widgets/window_worth.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The headline recommendation: when to start, where that sits in the day,
/// and what it is worth.
///
/// Four layers, read top to bottom: the instruction, the day's curve with the
/// slot lit so the reader can see why, the two figures the slot is worth in
/// cents, and the average it rests on. The actions come last because they
/// act on everything above them. Prices here exclude tax, as the screen's
/// intro says, and are set at three decimals like every other figure that is
/// not the hourly list.
final class BestWindowCard extends StatelessWidget {
  const BestWindowCard({
    required this._window,
    required this._day,
    required this._appliance,
    required this._saving,
    required this._showTomorrowBadge,
    super.key,
  });

  final PriceWindow _window;

  /// Every interval of the slot's day, for the curve and for its band.
  final List<PowerbillEntity> _day;
  final Appliance _appliance;
  final Decimal? _saving;
  final bool _showTomorrowBadge;

  PriceBand get _band {
    final shape = dayShapeOf(_day);
    if (shape == null) return PriceBand.cheap;
    return PriceBand.of(
      _window.averagePrice.toDouble(),
      min: shape.min,
      max: shape.max,
      average: shape.average,
    );
  }

  @override
  Widget build(BuildContext context) {
    final prices = PricePositioning.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: windowCardSurface(context, prices(_band)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          WindowHeadline(
            window: _window,
            tomorrow: _showTomorrowBadge,
            trailing: SharePlanButton(
              window: _window,
              appliance: _appliance,
              saving: _saving,
            ),
          ),
          WindowCurve(day: _day, window: _window),
          WindowWorth(
            window: _window,
            appliance: _appliance,
            saving: _saving,
          ),
          if (_window.hasNegativePrice) const PaidToUseNote(),
          WindowActions(
            window: _window,
            appliance: _appliance,
            saving: _saving,
          ),
        ],
      ),
    );
  }
}
