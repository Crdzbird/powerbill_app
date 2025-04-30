import 'package:flutter/material.dart';
import 'package:power_bill/models/enums/image_enum.dart';
import 'package:power_bill/models/enums/key_enum.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/language/language.chip.widget.dart';
import 'package:power_bill/presentation/settings/cubit/language/widget/language.bottomsheet.widget.dart';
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
          children: [
            const SizedBox(height: 20),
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
            const Spacer(),
            const VersionTileBuilder(),
          ],
        ),
      ),
    );
  }
}
