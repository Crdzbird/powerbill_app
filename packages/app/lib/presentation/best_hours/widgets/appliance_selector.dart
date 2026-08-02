import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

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
class ApplianceSelector extends StatelessWidget {
  const ApplianceSelector({
    required AppliancePreset selected,
    required ValueChanged<AppliancePreset> onSelected,
    super.key,
  }) : _selected = selected,
       _onSelected = onSelected;

  final AppliancePreset _selected;
  final ValueChanged<AppliancePreset> _onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: AppliancePreset.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (chipContext, index) {
          final preset = AppliancePreset.values[index];
          final isSelected = preset == _selected;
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
            onSelected: (_) => _onSelected(preset),
          );
        },
      ),
    );
  }
}
