import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/cubit/glass/glass_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Turns the liquid glass material on.
///
/// This was briefly a two-option segmented control naming both materials, on
/// the theory that "which of these two" is a different question from "on or
/// off". It is not, here: the alternative to glass is simply the app without
/// it, so naming "Standard" gave a plain iOS app a brand name and spent two
/// rows saying what one switch says. It also read as redundant next to the
/// other toggles in the same list.
///
/// Absent entirely off iOS, where the app is always Material and there is
/// nothing to pick between. A setting that is visible but has no effect is
/// worse than no setting: it invites the user to toggle it, watch nothing
/// happen, and conclude something is broken.
class GlassTile extends StatelessWidget {
  const GlassTile({super.key});

  /// Stores the choice, then tells the home-screen widget about it.
  ///
  /// The widget is a separate process reading a shared container, so it cannot
  /// see the preference the app just wrote — it has to be told. Done here
  /// rather than inside the cubit because this switch is the only thing that
  /// changes the setting, and the cubit has no business knowing a widget
  /// exists.
  Future<void> _change(BuildContext context, {required bool enabled}) async {
    await context.read<GlassCubit>().change(enabled: enabled);
    await const HomeWidgetPublisher(
      iOSAppGroupId: powerbillAppGroupId,
    ).publishGlass(enabled: enabled);
  }

  @override
  Widget build(BuildContext context) {
    if (!GlassScope.isSupportedIn(context)) return const SizedBox.shrink();

    return BlocBuilder<GlassCubit, bool>(
      builder: (bContext, enabled) => SwitchListTile.adaptive(
        title: Text(
          bContext.l10n.liquidGlass,
          style: bContext.textTheme.bodyMedium,
        ),
        subtitle: Text(
          bContext.l10n.descriptionLiquidGlass,
          style: bContext.textTheme.labelMedium,
        ),
        value: enabled,
        onChanged: (value) => _change(bContext, enabled: value),
        applyCupertinoTheme: bContext.isApple,
      ),
    );
  }
}
