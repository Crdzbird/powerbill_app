import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The tabs of the shell, in branch order.
///
/// Kept in one place so the bottom bar and the wide-layout rail can never
/// drift apart, and so the branch order in `PowerbillTabRoute` has a single
/// obvious counterpart.
enum PowerbillDestination {
  /// Today's tariff.
  dashboard(Icons.electric_bolt_outlined, Icons.electric_bolt),

  /// When to run an appliance.
  bestHours(Icons.schedule_outlined, Icons.schedule),

  /// Regulated tariff versus the wholesale market.
  compare(Icons.bar_chart_outlined, Icons.bar_chart);

  const PowerbillDestination(this.icon, this.selectedIcon);

  /// Icon shown when the tab is not selected.
  final IconData icon;

  /// Icon shown when the tab is selected.
  final IconData selectedIcon;

  /// The localised label.
  String label(BuildContext context) => switch (this) {
    PowerbillDestination.dashboard => context.l10n.powerbill,
    PowerbillDestination.bestHours => context.l10n.bestHours,
    PowerbillDestination.compare => context.l10n.compareSources,
  };
}
