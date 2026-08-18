import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The way through to the charge planner.
///
/// Only under the electric car, because it is the only load that does not need
/// its hours in a row. A washing machine stopped halfway through a cycle has
/// not washed anything; a car stopped halfway through a charge is halfway
/// charged, and that changes what "cheapest" means.
class ChargeLink extends StatelessWidget {
  const ChargeLink({required this.appliance, super.key});

  final Appliance appliance;

  @override
  Widget build(BuildContext context) {
    if (appliance.preset != AppliancePreset.electricCar) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: PlatformFilledButton(
        onPressed: () => context.push(PowerbillRoutes.charge.path),
        child: Text(context.l10n.chargeOpen),
      ),
    );
  }
}
