import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/cubit/daltonism/widget/daltonism_bottomsheet.dart';
import 'package:app/presentation/settings/cubit/daltonism/widget/daltonism_chip.dart';
import 'package:app/presentation/settings/cubit/font/widget/font_bottomsheet.dart';
import 'package:app/presentation/settings/cubit/font/widget/font_chip.dart';
import 'package:app/presentation/settings/widgets/gdpr/gdpr_builder.dart';
import 'package:app/presentation/settings/widgets/glass/glass_tile.dart';
import 'package:app/presentation/settings/widgets/language/language_bottomsheet.dart';
import 'package:app/presentation/settings/widgets/language/language_chip.dart';
import 'package:app/presentation/settings/widgets/license_tile.dart';
import 'package:app/presentation/settings/widgets/onesignal/onesignal_builder.dart';
import 'package:app/presentation/settings/widgets/theme/theme_bottomsheet.dart';
import 'package:app/presentation/settings/widgets/theme/theme_chip.dart';
import 'package:app/presentation/settings/widgets/version_tile/builder/version_tile_builder.dart';
import 'package:app/presentation/widgets/platform_sliver_appbar.dart';
import 'package:app/presentation/widgets/platform_tile.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          spacing: 6,
          children: [
            Flexible(
              child: CustomScrollView(
                slivers: [
                  PlatformSliverAppbar(
                    title: Text(
                      context.l10n.settings,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    centerTitle: true,
                    stretch: true,
                  ),
                  SliverToBoxAdapter(
                    child: PlatformTile(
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
                  ),
                  SliverToBoxAdapter(
                    child: PlatformTile(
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
                  ),
                  SliverToBoxAdapter(
                    child: PlatformTile(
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
                  ),
                  SliverToBoxAdapter(
                    child: PlatformTile(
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
                  ),
                  const SliverToBoxAdapter(child: GlassTile()),
                  const SliverToBoxAdapter(child: OnesignalBuilder()),
                  const SliverToBoxAdapter(child: GdprBuilder()),
                ],
              ),
            ),
            const LicenseTile(),
            const VersionTileBuilder(),
          ],
        ),
      ),
    );
  }
}
