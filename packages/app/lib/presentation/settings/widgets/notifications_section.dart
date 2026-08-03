import 'package:app/presentation/settings/widgets/onesignal/onesignal_builder.dart';
import 'package:app/presentation/settings/widgets/settings_section.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The push topics, with the error about them kept inside the section rather
/// than floating above it.
class NotificationsSection extends StatelessWidget {
  /// Creates the section.
  const NotificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: context.l10n.sectionNotifications,
      children: const [OnesignalBuilder()],
    );
  }
}
