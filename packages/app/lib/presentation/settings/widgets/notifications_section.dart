import 'package:app/presentation/settings/widgets/alerts/price_alerts_tiles.dart';
import 'package:app/presentation/settings/widgets/quiet/quiet_hours_tiles.dart';
import 'package:app/presentation/settings/widgets/settings_section.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The price alerts, and the quiet hours they respect.
///
/// Four of the alerts are pushed by the server to topics, so they arrive with
/// the app closed. The threshold one and the weekly summary are worked out on
/// the device, from prices and runs only this install has.
class NotificationsSection extends StatelessWidget {
  /// Creates the section.
  const NotificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: context.l10n.sectionNotifications,
      children: const [PriceAlertsTiles(), QuietHoursTiles()],
    );
  }
}
