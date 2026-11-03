import 'package:app/background/release_lookup.dart';
import 'package:app/background/store_lookup.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_package_info/local_package_info.dart';
import 'package:material_ui/material_ui.dart';

/// The release lookup for this build, on this platform.
///
/// The version it compares against is the one compiled into the binary, not a
/// number written down beside it, so it cannot disagree with the build that is
/// running. The store id comes from the environment, and a build without one
/// looks nowhere.
ReleaseLookup launchLookup(BuildContext context) => storeLookup(
  platform: Theme.of(context).platform,
  installed: context.read<LocalPackageInfoDatasource>().localDevice().version,
  appStoreId: DartEnvs().appStoreId,
);
