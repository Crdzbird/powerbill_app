import 'package:app/models/extensions/whole_number.dart';
import 'package:app/presentation/best_hours/models/appliance_store.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The three answers the estimate needs.
///
/// Split from the sheet around it purely for size. Everything here is a field
/// and its label; the sheet owns what they add up to and whether it can be
/// saved.
class ApplianceEditorFields extends StatelessWidget {
  const ApplianceEditorFields({
    required this.name,
    required this.watts,
    required this.minutes,
    required this.onChanged,
    required this.onMinutes,
    required this.runLabel,
    super.key,
  });

  final TextEditingController name;
  final TextEditingController watts;

  /// How long it runs, in minutes, and that same figure written out.
  final double minutes;
  final String runLabel;

  /// Called on every keystroke, so Save can enable itself as soon as what has
  /// been typed is usable.
  final VoidCallback onChanged;
  final ValueChanged<double> onMinutes;

  /// How many quarter hours the slider steps through.
  static int get _quarterHours =>
      (ApplianceStore.maximumRun - ApplianceStore.minimumRun).inMinutes ~/ 15;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: name,
          onChanged: (_) => onChanged(),
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: context.l10n.applianceNameLabel,
          ),
        ),
        const SizedBox(height: PowerbillSpacing.space3),
        TextField(
          controller: watts,
          onChanged: (_) => onChanged(),
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: context.l10n.applianceWattsLabel,
            // The bounds are shown rather than enforced by silently rewriting
            // what was typed, which is how a field ends up fighting the person
            // using it.
            helperText: context.l10n.applianceWattsRange(
              ApplianceStore.minimumWatts.wholeIn(context),
              ApplianceStore.maximumWatts.wholeIn(context),
            ),
          ),
        ),
        const SizedBox(height: PowerbillSpacing.space4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.l10n.applianceRunLabel,
              style: context.textTheme.bodyMedium,
            ),
            Text(runLabel, style: context.textTheme.titleSmall),
          ],
        ),
        Slider.adaptive(
          value: minutes,
          min: ApplianceStore.minimumRun.inMinutes.toDouble(),
          max: ApplianceStore.maximumRun.inMinutes.toDouble(),
          // Quarter hours, because published intervals are quarter hours at
          // their finest and a run measured more precisely than the prices
          // would be false precision.
          divisions: _quarterHours,
          label: runLabel,
          onChanged: onMinutes,
        ),
      ],
    );
  }
}
