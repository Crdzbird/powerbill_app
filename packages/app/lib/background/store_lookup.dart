import 'package:app/background/app_store_lookup.dart';
import 'package:app/background/no_release_lookup.dart';
import 'package:app/background/play_update_lookup.dart';
import 'package:app/background/release_lookup.dart';
import 'package:material_ui/material_ui.dart';

/// The lookup this platform can actually answer with.
///
/// [platform] is passed in rather than read from `Platform`, so the choice is
/// the one the app is themed as and a test can ask for either.
ReleaseLookup storeLookup({
  required TargetPlatform platform,
  required String installed,
  required String appStoreId,
}) => switch (platform) {
  TargetPlatform.iOS => AppStoreLookup(
    appStoreId: appStoreId,
    installed: installed,
  ),
  TargetPlatform.android => const PlayUpdateLookup(),
  _ => const NoReleaseLookup(),
};
