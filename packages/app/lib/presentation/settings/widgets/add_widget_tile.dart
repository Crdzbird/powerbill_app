import 'dart:async';

import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/widgets/add_widget_steps.dart';
import 'package:app/presentation/settings/widgets/settings_value_row.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Puts the home-screen widget within reach of Settings.
///
/// The two platforms genuinely differ here, so the row does two things rather
/// than one thing badly. Android can pin the widget through a system dialog;
/// iOS gives an app no way to place its own widget and no URL that opens the
/// gallery, so the only honest offer there is the three steps to do it by hand.
///
/// The alternative — hiding the row on iOS, as the glass setting does — is
/// wrong for this one. That setting would have done nothing; these
/// instructions are actionable, and someone who has never found the widget is
/// exactly who this is for.
class AddWidgetTile extends StatefulWidget {
  /// Creates the row.
  const AddWidgetTile({super.key});

  @override
  State<AddWidgetTile> createState() => _AddWidgetTileState();
}

class _AddWidgetTileState extends State<AddWidgetTile> {
  bool _canPin = false;

  @override
  void initState() {
    super.initState();
    unawaited(_resolve());
  }

  Future<void> _resolve() async {
    final canPin = await WidgetPinning.canPin();
    if (mounted) setState(() => _canPin = canPin);
  }

  @override
  Widget build(BuildContext context) {
    return SettingsValueRow(
      label: context.l10n.addWidget,
      value: Text(
        context.l10n.addWidgetAction,
        style: context.textTheme.bodyMedium?.copyWith(
          color: context.colorScheme.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
      onTap: () => _canPin
          ? unawaited(WidgetPinning.pin())
          : unawaited(
              context.showSheet(
                KeyEnum.addWidgetKey.key,
                isScrollControlled: false,
                child: const AddWidgetSteps(),
              ),
            ),
    );
  }
}
