import 'package:flutter/material.dart';
import 'package:power_bill/models/enums/image_enum.dart';
import 'package:power_bill/models/enums/key_enum.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/daltonism/widget/daltonism_bottomsheet.dart';
import 'package:power_bill/presentation/settings/cubit/daltonism/widget/daltonism_chip.dart';
import 'package:power_bill/presentation/settings/cubit/font/widget/font_bottomsheet.dart';
import 'package:power_bill/presentation/settings/cubit/font/widget/font_chip.dart';
import 'package:power_bill/presentation/settings/widgets/language/language_bottomsheet.dart';
import 'package:power_bill/presentation/settings/widgets/language/language_chip.dart';
import 'package:power_bill/presentation/settings/widgets/theme/theme_bottomsheet.dart';
import 'package:power_bill/presentation/settings/widgets/theme/theme_chip.dart';
import 'package:power_bill/presentation/settings/widgets/version_tile/builder/version_tile_builder.dart';
import 'package:power_bill/presentation/splash/widgets/asset_image_widget.dart';
import 'package:power_bill/presentation/widgets/platform_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          context.l10n.settings,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          spacing: 6,
          children: [
            PlatformTile(
              onTap:
                  () => showLicensePage(
                    context: context,
                    applicationName: context.l10n.powerbill,
                    applicationIcon: AssetImageWidget(
                      ImageEnum.powerbill,
                      width: context.width * .1,
                      semanticsLabel: context.l10n.powerbill,
                    ),
                    applicationLegalese: context.l10n.authors,
                  ),

              title: Text(
                context.l10n.openSourceLicenses,
                style: context.textTheme.bodyMedium,
              ),
            ),
            PlatformTile(
              title: Text(
                context.l10n.language,
                style: context.textTheme.bodyMedium,
              ),
              trailing: const LanguageChip(),
              onTap:
                  () => context.showSheet(
                    isScrollControlled: false,
                    KeyEnum.languageKey.key,
                    child: const LanguageBottomSheet(),
                  ),
            ),
            PlatformTile(
              title: Text(
                context.l10n.theme,
                style: context.textTheme.bodyMedium,
              ),
              trailing: const ThemeChip(),
              onTap:
                  () => context.showSheet(
                    isScrollControlled: false,
                    KeyEnum.themeKey.key,
                    child: const ThemeBottomSheet(),
                  ),
            ),
            PlatformTile(
              title: Text(
                context.l10n.colorBlindness,
                style: context.textTheme.bodyMedium,
              ),
              trailing: const DaltonismChip(),
              onTap:
                  () => context.showSheet(
                    isScrollControlled: false,
                    KeyEnum.daltonismKey.key,
                    child: const DaltonismBottomSheet(),
                  ),
            ),
            PlatformTile(
              title: Text(
                context.l10n.font,
                style: context.textTheme.bodyMedium,
              ),
              trailing: const FontChip(),
              onTap:
                  () => context.showSheet(
                    isScrollControlled: false,
                    KeyEnum.themeKey.key,
                    child: const FontBottomSheet(),
                  ),
            ),
            const Spacer(),
            const VersionTileBuilder(),
          ],
        ),
      ),
    );
  }
}
