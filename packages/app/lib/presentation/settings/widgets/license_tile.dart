import 'package:flutter/material.dart';
import 'package:power_bill/models/enums/image_enum.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/splash/widgets/asset_image_widget.dart';
import 'package:power_bill/presentation/widgets/platform_tile.dart';

class LicenseTile extends StatelessWidget {
  const LicenseTile({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformTile(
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
    );
  }
}
