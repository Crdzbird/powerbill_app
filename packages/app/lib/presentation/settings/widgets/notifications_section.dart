import 'package:app/presentation/settings/widgets/alerts/price_alerts_tiles.dart';
import 'package:app/presentation/settings/widgets/settings_section.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The price alerts, worked out on the device.
///
/// This used to list the server's push topics. Two of the three never fired,
/// and nothing here could tell which, so the section offered switches that did
/// nothing to people who turned them on. It offers the same three promises
/// now, computed from the day already in the cache.
class NotificationsSection extends StatelessWidget {
  /// Creates the section.
  const NotificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: context.l10n.sectionNotifications,
      children: const [PriceAlertsTiles()],
    );
  }
}
