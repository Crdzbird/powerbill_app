import 'package:app/presentation/settings/widgets/settings_value_row.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_package_info/local_package_info.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens a mail draft to the developer, prefilled with the build details.
///
/// The diagnostics are the three things every report needs and nobody thinks
/// to include: which version, which platform, which locale. They are appended
/// to the body rather than the subject so the user can read them before
/// sending — this is their mail app and their message, and nothing leaves the
/// device until they press send.
///
/// Deliberately no device id, no install id and no logs. Those would make a
/// report easier to trace and would also be personal data collected outside
/// the consent the app asks for everywhere else.
class ReportTile extends StatelessWidget {
  const ReportTile({super.key});

  /// From the build, not from here. See `DartEnvs.supportEmail`.
  String get _address => DartEnvs().supportEmail;

  @override
  Widget build(BuildContext context) {
    return SettingsValueRow(
      label: context.l10n.reportProblem,
      value: const SizedBox.shrink(),
      onTap: () => _compose(context),
    );
  }

  Future<void> _compose(BuildContext context) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.maybeOf(context);
    // The datasource rather than LocalPackageCubit: that cubit is created
    // inside the version row and does not exist this far up the tree.
    final device = context.read<LocalPackageInfoDatasource>().localDevice();
    final locale = Localizations.localeOf(context).toLanguageTag();
    // Built now, while the scope is still above us — a bar shown after the
    // await resolves in the overlay, where the scope is not in scope.
    final unavailable = GlassSnackBar.of(
      context,
      content: Text(l10n.reportEmailUnavailable),
    );

    // A build with no address would otherwise open an empty compose window,
    // which looks like the app working and loses the report.
    if (_address.isEmpty) {
      messenger?.showSnackBar(unavailable);
      return;
    }

    final body =
        '${l10n.reportEmailBody}\n'
        'App: ${device.version} (${device.buildNumber})\n'
        'Platform: ${defaultTargetPlatform.name}\n'
        'Locale: $locale';

    // Every part is percent-encoded through Uri rather than concatenated: the
    // body carries newlines and an em dash, and a hand-built mailto string
    // truncates at the first unescaped one.
    final mail = Uri(
      scheme: 'mailto',
      path: _address,
      query: Uri(
        queryParameters: {'subject': l10n.reportEmailSubject, 'body': body},
      ).query,
    );

    if (!await launchUrl(mail)) {
      messenger?.showSnackBar(unavailable);
    }
  }
}
