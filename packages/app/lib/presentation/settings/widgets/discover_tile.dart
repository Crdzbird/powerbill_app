import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:app/presentation/settings/widgets/settings_value_row.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Opens the tour of what the app can do.
///
/// First row of Settings, above appearance. Someone who opens Settings looking
/// for a feature they half-remember should meet the list of features before
/// the list of preferences.
class DiscoverTile extends StatelessWidget {
  const DiscoverTile({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsValueRow(
      label: context.l10n.discoverEntry,
      value: const SizedBox.shrink(),
      onTap: () => context.push(PowerbillRoutes.discover.path),
    );
  }
}
