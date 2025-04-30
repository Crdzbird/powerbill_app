import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_package_info/local_package_info.dart';
import 'package:power_bill/presentation/settings/cubit/local_package/local_package_cubit.dart';
import 'package:power_bill/presentation/settings/widgets/version_tile/version_tile.dart';

class VersionTileBuilder extends StatelessWidget {
  const VersionTileBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (bpContext) =>
              LocalPackageCubit(bpContext.read<LocalPackageInfoDatasource>()),
      child: const VersionTile(),
    );
  }
}
