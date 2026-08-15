import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/cubit/haptic/haptic_cues_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Turns the haptic price cue on and off after the first run.
///
/// The sheet is offered once and never again; this row is what makes that
/// safe. A first-run prompt that is the only route to a feature is a worse
/// trap than no prompt at all — someone who dismisses it while still finding
/// their feet has locked themselves out of an accessibility aid.
class HapticCueTile extends StatelessWidget {
  const HapticCueTile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HapticCuesCubit, bool>(
      builder: (bContext, enabled) => SwitchListTile.adaptive(
        title: Text(
          bContext.l10n.hapticSetting,
          style: bContext.textTheme.bodyMedium,
        ),
        subtitle: Text(
          bContext.l10n.hapticWhat,
          style: bContext.textTheme.labelMedium,
        ),
        value: enabled,
        onChanged: (value) =>
            bContext.read<HapticCuesCubit>().change(enabled: value),
        applyCupertinoTheme: bContext.isApple,
      ),
    );
  }
}
