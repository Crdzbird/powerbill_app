import 'package:app/presentation/best_hours/cubit/appliances/appliances_cubit.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/widgets/appliance_chip.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The horizontal row of loads: the five the app ships, then the ones
/// somebody added, then the way to add another.
///
/// Selecting one only changes the requested duration, so the re-rank is
/// instant and offline and no request leaves the device.
///
/// Stays a [ListView] rather than becoming a sliver: it scrolls on the cross
/// axis inside a fixed-height box, which is the one case a sliver in the
/// surrounding vertical viewport cannot express.
///
/// The trailing edge fades. There was never room for five chips, let alone
/// five plus a household's own, so one is always cut by the right edge:
/// correct for a scroller, but a chip sliced down the middle against a hard
/// edge reads as a rendering fault rather than as an invitation to swipe. It
/// was noticed on a store screenshot, which is the least useful place to find
/// out.
///
/// The fade spans half the fraction given, so 0.26 is about fifty points,
/// roughly the sliced part of a chip. At 0.12 it was twenty-four and barely
/// visible on device.
///
/// `FadingEdgeScrollView` watches the controller to know which edges still
/// have something beyond them, so it has to be the same one the list uses,
/// and the last item in that list is the way to add an appliance rather than
/// an appliance.
class ApplianceSelector extends StatefulWidget {
  const ApplianceSelector({
    required this._selected,
    required this._onSelected,
    super.key,
  });

  final Appliance _selected;
  final ValueChanged<Appliance> _onSelected;

  @override
  State<ApplianceSelector> createState() => _ApplianceSelectorState();
}

class _ApplianceSelectorState extends State<ApplianceSelector> {
  final _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: BlocBuilder<AppliancesCubit, List<Appliance>>(
        builder: (bContext, custom) {
          final appliances = [...Appliance.presets, ...custom];
          return FadingEdgeScrollView.fromScrollView(
            gradientFractionOnStart: 0.12,
            gradientFractionOnEnd: 0.26,
            child: ListView.separated(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: appliances.length + 1,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (chipContext, index) => index == appliances.length
                  ? AddApplianceChip(
                      full: bContext.read<AppliancesCubit>().isFull,
                    )
                  : ApplianceChip(
                      appliance: appliances[index],
                      selected: appliances[index] == widget._selected,
                      onSelected: widget._onSelected,
                    ),
            ),
          );
        },
      ),
    );
  }
}
