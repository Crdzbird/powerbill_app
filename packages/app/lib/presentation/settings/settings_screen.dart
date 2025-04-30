import 'package:flutter/material.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/widgets/version_tile/builder/version_tile_builder.dart';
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
      body: Column(
        children: [
          const SizedBox(height: 20),
          const VersionTileBuilder(),
          const SizedBox(height: 20),
          PlatformTile(
            onTap: () => showLicensePage(context: context),

            title: Text(
              context.l10n.openSourceLicenses,
              style: context.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
