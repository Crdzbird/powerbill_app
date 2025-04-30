import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/local_package_cubit.dart';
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
      onTap: () {},
    );
  }
}
