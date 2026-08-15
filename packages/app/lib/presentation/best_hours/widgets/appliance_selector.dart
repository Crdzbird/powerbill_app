import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Localised label and icon for each preset.
extension AppliancePresetX on AppliancePreset {
  /// The user-facing name.
  String label(BuildContext context) => switch (this) {
    AppliancePreset.washingMachine => context.l10n.washingMachine,
    AppliancePreset.dishwasher => context.l10n.dishwasher,
    AppliancePreset.tumbleDryer => context.l10n.tumbleDryer,
    AppliancePreset.waterHeater => context.l10n.waterHeater,
    AppliancePreset.electricCar => context.l10n.electricCar,
  };

  /// A glyph for the chip.
  IconData get icon => switch (this) {
    AppliancePreset.washingMachine => Icons.local_laundry_service,
    AppliancePreset.dishwasher => Icons.countertops,
    AppliancePreset.tumbleDryer => Icons.dry_cleaning,
    AppliancePreset.waterHeater => Icons.water_drop,
    AppliancePreset.electricCar => Icons.electric_car,
  };
}

/// The horizontal row of load presets.
///
/// Selecting one only changes the requested duration, so the re-rank is
/// instant and offline — no request leaves the device.
///
/// Stays a [ListView] rather than becoming a sliver: it scrolls on the cross
/// axis inside a fixed-height box, which is the one case a sliver in the
/// surrounding vertical viewport cannot express.
///
/// The trailing edge fades. There are five presets and never room for five, so
/// one chip is always cut by the right edge — correct for a scroller, but a
/// chip sliced down the middle against a hard edge reads as a rendering fault
/// rather than as an invitation to swipe. It was noticed on a store
/// screenshot, which is the least useful place to find out.
class ApplianceSelector extends StatefulWidget {
  const ApplianceSelector({
    required this._selected,
    required this._onSelected,
    super.key,
  });

  final AppliancePreset _selected;
  final ValueChanged<AppliancePreset> _onSelected;

  @override
  State<ApplianceSelector> createState() => _ApplianceSelectorState();
}

class _ApplianceSelectorState extends State<ApplianceSelector> {
  // FadingEdgeScrollView watches the controller to know which edges still have
  // something beyond them, so it has to be the same one the list uses.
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
      child: FadingEdgeScrollView.fromScrollView(
        gradientFractionOnStart: 0.06,
        gradientFractionOnEnd: 0.12,
        child: ListView.separated(
          controller: _controller,
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: AppliancePreset.values.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (chipContext, index) {
            final preset = AppliancePreset.values[index];
            final isSelected = preset == widget._selected;
            return ChoiceChip(
              avatar: Icon(
                preset.icon,
                size: 18,
                color: isSelected
                    ? chipContext.colorScheme.onSecondaryContainer
                    : chipContext.colorScheme.onSurfaceVariant,
              ),
              label: Text(preset.label(chipContext)),
              selected: isSelected,
              onSelected: (_) => widget._onSelected(preset),
            );
          },
        ),
      ),
    );
  }
}
