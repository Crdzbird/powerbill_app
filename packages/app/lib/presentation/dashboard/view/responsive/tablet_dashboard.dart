import 'package:app/presentation/dashboard/view/responsive/beside_dashboard.dart';
import 'package:app/presentation/dashboard/view/responsive/stacked_dashboard.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The dashboard for a screen with room to spare.
///
/// The price and the day it belongs to, with the room to draw the day large.
/// A tablet showing the same three things at twice the size is a phone layout
/// that has been stretched rather than a tablet layout.
///
/// ## Why this is not simply two columns
///
/// It was, and on a portrait iPad it looked wrong: the pair floated in the
/// middle of a 1180 point screen with a third of it empty above and below. A
/// tall screen wants the day under the price and a wide one wants it
/// alongside, so the split here is by orientation, and each half sizes the
/// chart from the viewport rather than from a constant.
final class TabletDashboard extends StatelessWidget {
  const TabletDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.layout.margin),
      child: context.isPortrait
          ? const StackedDashboard()
          : const BesideDashboard(),
    );
  }
}
