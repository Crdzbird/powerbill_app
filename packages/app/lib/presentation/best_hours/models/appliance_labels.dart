import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// What an appliance is called, and what it looks like.
///
/// The five the app ships are named by the language the app is being read in.
/// One somebody added is named by whoever added it, and is left exactly as
/// they typed it: translating a household's own word for a thing would be
/// presumptuous and, in most cases, wrong.
extension ApplianceLabels on Appliance {
  /// The name to show on a chip.
  String label(BuildContext context) => switch (preset) {
    AppliancePreset.washingMachine => context.l10n.washingMachine,
    AppliancePreset.dishwasher => context.l10n.dishwasher,
    AppliancePreset.tumbleDryer => context.l10n.tumbleDryer,
    AppliancePreset.waterHeater => context.l10n.waterHeater,
    AppliancePreset.electricCar => context.l10n.electricCar,
    null => name,
  };

  /// A glyph for the chip.
  ///
  /// One shared glyph for everything added, because guessing an icon from a
  /// typed word gets it wrong often enough to be worse than not trying.
  IconData get icon => switch (preset) {
    AppliancePreset.washingMachine => Icons.local_laundry_service,
    AppliancePreset.dishwasher => Icons.countertops,
    AppliancePreset.tumbleDryer => Icons.dry_cleaning,
    AppliancePreset.waterHeater => Icons.water_drop,
    AppliancePreset.electricCar => Icons.electric_car,
    null => Icons.bolt,
  };
}
