import 'package:app/presentation/settings/widgets/appearance_section.dart';
import 'package:app/presentation/settings/widgets/discover_tile.dart';
import 'package:app/presentation/settings/widgets/environment_tile.dart';
import 'package:app/presentation/settings/widgets/gdpr/gdpr_builder.dart';
import 'package:app/presentation/settings/widgets/license_tile.dart';
import 'package:app/presentation/settings/widgets/notifications_section.dart';
import 'package:app/presentation/settings/widgets/prices_section.dart';
import 'package:app/presentation/settings/widgets/privacy_policy_tile.dart';
import 'package:app/presentation/settings/widgets/settings_section.dart';
import 'package:app/presentation/settings/widgets/support/rate_tile.dart';
import 'package:app/presentation/settings/widgets/support/report_tile.dart';
import 'package:app/presentation/settings/widgets/version_tile/builder/version_tile_builder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Every section of Settings, in one column or two.
///
/// The screen it came out of was already at the size this repository budgets
/// for a file, and it was the worst screen in the app on a tablet: no width
/// cap at all, so a row put its label against the left edge and its switch
/// against the right, about seven hundred points apart. Confirming you
/// toggled the thing you meant to was a journey.
///
/// Two columns fix that by making each one about a phone wide, which is the
/// width these rows were drawn for.
class SettingsBody extends StatelessWidget {
  const SettingsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        // Past this the two columns stop being readable rows and start being
        // two very wide ones, which is the problem this came to solve.
        constraints: BoxConstraints(
          maxWidth: SplitBody.capFor(context) ?? double.infinity,
        ),
        child: SplitBody(
          primary: [
            SettingsSection(
              title: context.l10n.powerbill,
              children: const [DiscoverTile()],
            ),
            const AppearanceSection(),
            const PricesSection(),
          ],
          secondary: [
            const NotificationsSection(),
            SettingsSection(
              title: context.l10n.sectionPrivacy,
              children: const [GdprBuilder()],
            ),
            SettingsSection(
              title: context.l10n.sectionSupport,
              children: const [RateTile(), ReportTile()],
            ),
            SettingsSection(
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
          ],
        ),
      ),
    );
  }
}
