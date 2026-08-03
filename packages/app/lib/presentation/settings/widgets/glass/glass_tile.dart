import 'package:app/presentation/settings/cubit/glass/glass_cubit.dart';
import 'package:app/presentation/settings/widgets/settings_segmented.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Picks the material the app's chrome is made of.
///
/// This was a switch called "Translucent bars", which named one surface it
/// happened to affect rather than the thing being chosen. It is a material
/// now — Standard or Liquid Glass — which is what the setting has always
/// actually been, and matches how it reads in the app this was ported from.
///
/// Absent entirely off iOS. A setting that is visible but has no effect is
/// worse than no setting: it invites the user to toggle it, watch nothing
/// happen, and conclude something is broken.
class GlassTile extends StatelessWidget {
  const GlassTile({super.key});

  @override
  Widget build(BuildContext context) {
    if (!GlassScope.isSupportedIn(context)) return const SizedBox.shrink();

    return BlocBuilder<GlassCubit, bool>(
      builder: (bContext, enabled) {
        final cubit = bContext.read<GlassCubit>();
        return SettingsSegmented(
          label: bContext.l10n.sectionMaterial,
          description: bContext.l10n.descriptionLiquidGlass,
          options: [
            (
              bContext.l10n.materialStandard,
              !enabled,
              () => cubit.change(enabled: false),
            ),
            (
              bContext.l10n.liquidGlass,
              enabled,
              () => cubit.change(enabled: true),
            ),
          ],
        );
      },
    );
  }
}
