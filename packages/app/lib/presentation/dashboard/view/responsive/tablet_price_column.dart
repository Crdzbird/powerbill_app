import 'package:app/presentation/dashboard/widget_builder/cheapest_today_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/price_hero_builder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The price and the cheapest hour, capped at a readable width.
///
/// Capped at [PowerbillLayout.rowWidth], where the curve beside or below it
/// is not. This block is figures, not prose: left to fill an iPad the band
/// scale became a hairline six hundred points long and the cheapest-hour card
/// put its label against one edge and its figure against the other, which is
/// the complaint the iPad audit opened with about Settings. The reading cap
/// is the wrong one for it, being a measure of line length.
///
/// The curve is the opposite case. It is read left to right and every point
/// of width buys another readable hour, so it keeps the room.
final class TabletPriceColumn extends StatelessWidget {
  const TabletPriceColumn({this.gap = PowerbillSpacing.space5, super.key});

  /// The space between the price and the cheapest hour under it. Landscape
  /// has width to spare and less height, so it sets this wider.
  final double gap;

  @override
  Widget build(BuildContext context) => ReadableWidth(
    maxWidth: PowerbillLayout.rowWidth,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: gap,
      children: const [PriceHeroBuilder(), CheapestTodayBuilder()],
    ),
  );
}
