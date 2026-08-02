import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/cubit/glass/glass_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The translucent-chrome switch.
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
        return SwitchListTile.adaptive(
          title: Text(
            bContext.l10n.liquidGlass,
            style: bContext.textTheme.bodyMedium,
          ),
          subtitle: Text(
            bContext.l10n.descriptionLiquidGlass,
            style: bContext.textTheme.labelMedium,
          ),
          value: enabled,
          onChanged: (checked) =>
              bContext.read<GlassCubit>().change(enabled: checked),
          applyCupertinoTheme: bContext.isApple,
        );
      },
    );
  }
}
