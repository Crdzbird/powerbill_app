import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/cubit/daltonism/widget/daltonism_bottomsheet.dart';
import 'package:app/presentation/settings/cubit/daltonism/widget/daltonism_chip.dart';
import 'package:app/presentation/settings/cubit/font/widget/font_bottomsheet.dart';
import 'package:app/presentation/settings/cubit/font/widget/font_chip.dart';
import 'package:app/presentation/settings/widgets/add_widget_tile.dart';
import 'package:app/presentation/settings/widgets/glass/glass_tile.dart';
import 'package:app/presentation/settings/widgets/haptic/haptic_cue_tile.dart';
import 'package:app/presentation/settings/widgets/language/language_bottomsheet.dart';
import 'package:app/presentation/settings/widgets/language/language_chip.dart';
import 'package:app/presentation/settings/widgets/settings_section.dart';
import 'package:app/presentation/settings/widgets/settings_value_row.dart';
import 'package:app/presentation/settings/widgets/theme/theme_bottomsheet.dart';
import 'package:app/presentation/settings/widgets/theme/theme_chip.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Language, theme, colour vision, typeface — and on iOS, translucent bars.
class AppearanceSection extends StatelessWidget {
  /// Creates the section.
  const AppearanceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: context.l10n.sectionAppearance,
      children: [
        SettingsValueRow(
          label: context.l10n.language,
          value: const LanguageChip(),
          onTap: () => context.showSheet(
            isScrollControlled: false,
            KeyEnum.languageKey.key,
            child: const LanguageBottomSheet(),
          ),
        ),
        SettingsValueRow(
          label: context.l10n.theme,
          value: const ThemeChip(),
          onTap: () => context.showSheet(
            isScrollControlled: false,
            KeyEnum.themeKey.key,
            child: const ThemeBottomSheet(),
          ),
        ),
        SettingsValueRow(
          label: context.l10n.colorBlindness,
          value: const DaltonismChip(),
          onTap: () => context.showSheet(
            isScrollControlled: false,
            KeyEnum.daltonismKey.key,
            child: const DaltonismBottomSheet(),
          ),
        ),
        SettingsValueRow(
          label: context.l10n.font,
          value: const FontChip(),
          onTap: () => context.showSheet(
            isScrollControlled: false,
            KeyEnum.themeKey.key,
            child: const FontBottomSheet(),
          ),
        ),
        // Absent off iOS, so it must not leave a gap when it is not there.
        const GlassTile(),
        const HapticCueTile(),
        const AddWidgetTile(),
      ],
    );
  }
}
