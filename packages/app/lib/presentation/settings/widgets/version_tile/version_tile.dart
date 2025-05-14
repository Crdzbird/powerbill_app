import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/models/enums/image_enum.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/local_package/local_package_cubit.dart';
import 'package:power_bill/presentation/splash/widgets/asset_image_widget.dart';
import 'package:power_bill/presentation/widgets/platform_tile.dart';

class VersionTile extends StatelessWidget {
  const VersionTile({super.key});

  @override
  Widget build(BuildContext context) {
    final device = context.select((LocalPackageCubit cubit) => cubit.state);
    return PlatformTile(
      title: Text(
        context.l10n.appNameAndVersion(device.version),
        style: context.textTheme.bodyMedium,
      ),
      onTap:
          () => showAdaptiveAboutDialog(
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
