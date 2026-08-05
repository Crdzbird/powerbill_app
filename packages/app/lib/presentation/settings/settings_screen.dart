import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/widgets/appearance_section.dart';
import 'package:app/presentation/settings/widgets/discover_tile.dart';
import 'package:app/presentation/settings/widgets/environment_tile.dart';
import 'package:app/presentation/settings/widgets/gdpr/gdpr_builder.dart';
import 'package:app/presentation/settings/widgets/license_tile.dart';
import 'package:app/presentation/settings/widgets/notifications_section.dart';
import 'package:app/presentation/settings/widgets/privacy_policy_tile.dart';
import 'package:app/presentation/settings/widgets/settings_section.dart';
import 'package:app/presentation/settings/widgets/support/rate_tile.dart';
import 'package:app/presentation/settings/widgets/support/report_tile.dart';
import 'package:app/presentation/settings/widgets/version_tile/builder/version_tile_builder.dart';
import 'package:app/presentation/widgets/platform_sliver_appbar.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Settings, grouped by what each thing is for.
///
/// Everything used to sit in one flat list: labelled chips, switches with
/// paragraphs under them and bare text, with nothing marking where one concern
/// ended and the next began — and the notification error floating above the
/// switches it was about. Sections are what make a screen like this scannable,
/// because you look for the heading rather than reading every row.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            PlatformSliverAppbar(
              title: Text(
                context.l10n.settings,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              centerTitle: true,
              stretch: true,
            ),
            SliverToBoxAdapter(
              child: SettingsSection(
                title: context.l10n.discoverTitle,
                children: const [DiscoverTile()],
              ),
            ),
            const SliverToBoxAdapter(child: AppearanceSection()),
            const SliverToBoxAdapter(child: NotificationsSection()),
            SliverToBoxAdapter(
              child: SettingsSection(
                title: context.l10n.sectionPrivacy,
                children: const [GdprBuilder()],
              ),
            ),
            SliverToBoxAdapter(
              child: SettingsSection(
                title: context.l10n.sectionSupport,
                children: const [RateTile(), ReportTile()],
              ),
            ),
            SliverToBoxAdapter(
              child: SettingsSection(
                title: context.l10n.sectionAbout,
                children: const [
                  // Debug and profile only; compiled out of release.
                  EnvironmentTile(),
                  PrivacyPolicyTile(),
                  PrivacyPolicyTile.terms(),
                  LicenseTile(),
                  VersionTileBuilder(),
                ],
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: PowerbillSpacing.space8),
            ),
          ],
        ),
      ),
    );
  }
}
