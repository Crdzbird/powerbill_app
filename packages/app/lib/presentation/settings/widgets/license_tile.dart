import 'package:app/models/enums/image_enum.dart';
import 'package:app/presentation/splash/widgets/asset_image_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class LicenseTile extends StatelessWidget {
  const LicenseTile({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformTile(
      onTap: () => showLicensePage(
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
