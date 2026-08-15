import 'package:app/models/enums/image_enum.dart';
import 'package:app/presentation/settings/cubit/local_package/local_package_cubit.dart';
import 'package:app/presentation/splash/widgets/asset_image_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_package_info/local_package_info.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class VersionTile extends StatelessWidget {
  const VersionTile({super.key});

  @override
  Widget build(BuildContext context) {
    final device = context.select<LocalPackageCubit, LocalDevice>(
      (cubit) => cubit.state,
    );
    return PlatformTile(
      title: Text(
        context.l10n.appNameAndVersion(device.version),
        style: context.textTheme.bodyMedium,
      ),
      onTap: () => showAdaptiveAboutDialog(
        context: context,
        applicationName: context.l10n.powerbill,
        applicationVersion: device.version,
        applicationIcon: AssetImageWidget(
          ImageEnum.powerbill,
          width: context.width * .1,
          semanticsLabel: context.l10n.powerbill,
        ),
        applicationLegalese: context.l10n.authors,
        children: <Widget>[
          Text(
            context.l10n.appNameAndVersion(device.version),
            style: context.textTheme.labelLarge,
          ),
          const SizedBox(height: 20),
          Text(
            context.l10n.detailBrief,
            style: context.textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}
