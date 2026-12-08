import 'package:app/presentation/day_trend/widgets/trend_grid_builder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Today's intervals, on a sheet over the dashboard.
///
/// ## Why this is not the day trend screen
///
/// It used to be. Tapping the dashboard's curve replaced the branch with a
/// screen whose first half was the same curve again, larger, with the list
/// under a sheet. Once the curve moved onto the dashboard that screen was
/// showing one new thing and charging a navigation for it.
///
/// So the list comes to the reader instead. The dashboard answers everything
/// about today without leaving, and the day trend route keeps the job it is
/// actually needed for: a day chosen out of the History calendar, which the
/// dashboard is not showing and cannot.
///
/// ## Why the list is solid here
///
/// The sheet is opaque, so glass has nothing behind it to show. What it did
/// show was its own rim a second time, an inch down the list, refracted from
/// a frame captured while the sheet was still sliding up.
final class DayPricesSheet extends StatelessWidget {
  const DayPricesSheet({super.key});

  /// How much of the screen the list takes.
  ///
  /// Enough that a reader can see the shape of the evening without dragging,
  /// and short enough that the band word and the price stay visible above it,
  /// which is what says which day this is a list of.
  static const double _share = 0.78;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: context.height * _share,
    child: const TrendGridBuilder(glass: false),
  );
}
