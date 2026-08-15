import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:app/presentation/settings/widgets/settings_value_row.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Opens the privacy policy.
///
/// Both stores require the policy to be reachable, and a link buried in a
/// store listing is not much use to someone already inside the app wondering
/// what it does with their data. `push` rather than `go`, so back returns to
/// Settings instead of unwinding to the dashboard.
class PrivacyPolicyTile extends StatelessWidget {
  /// The privacy policy row.
  const PrivacyPolicyTile({super.key}) : _terms = false;

  /// The terms of service row.
  const PrivacyPolicyTile.terms({super.key}) : _terms = true;

  final bool _terms;

  @override
  Widget build(BuildContext context) {
    return SettingsValueRow(
      label: _terms ? context.l10n.termsOfService : context.l10n.privacyPolicy,
      value: const SizedBox.shrink(),
      onTap: () => context.push(
        _terms ? PowerbillRoutes.terms.path : PowerbillRoutes.privacy.path,
      ),
    );
  }
}
