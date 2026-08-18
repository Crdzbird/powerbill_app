import 'package:app/presentation/best_hours/cubit/appliances/appliances_cubit.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_store.dart';
import 'package:app/presentation/best_hours/widgets/appliance_editor_fields.dart';
import 'package:app/presentation/best_hours/widgets/best_window_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Where somebody describes something they own.
///
/// Three answers, because three is what the estimate needs: a name, a draw in
/// watts, and how long it runs. The five the app ships assume a typical
/// machine, and a typical machine is nobody's.
class ApplianceEditorSheet extends StatefulWidget {
  const ApplianceEditorSheet({super.key});

  @override
  State<ApplianceEditorSheet> createState() => _ApplianceEditorSheetState();
}

class _ApplianceEditorSheetState extends State<ApplianceEditorSheet> {
  final _name = TextEditingController();
  final _watts = TextEditingController(text: '800');

  /// In minutes, so the slider steps in quarters of an hour.
  double _minutes = 120;

  @override
  void dispose() {
    _name.dispose();
    _watts.dispose();
    super.dispose();
  }

  /// What is typed, or null while it is not yet a usable appliance. Null is
  /// also what disables Save, so one rule decides both.
  Appliance? get _draft {
    final name = _name.text.trim();
    final watts = int.tryParse(_watts.text.trim());
    if (name.isEmpty || watts == null) return null;
    if (watts < ApplianceStore.minimumWatts) return null;
    if (watts > ApplianceStore.maximumWatts) return null;
    return Appliance(
      name: name,
      duration: Duration(minutes: _minutes.round()),
      watts: watts,
    );
  }

  @override
  Widget build(BuildContext context) {
    final draft = _draft;

    // Scrollable, because the sheet sizes itself to its content and its
    // content plus a keyboard is taller than a small phone.
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        PowerbillSpacing.space4,
        PowerbillSpacing.space4,
        PowerbillSpacing.space4,
        // Above the keyboard, which covers the Save button without it.
        PowerbillSpacing.space4 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.applianceNewTitle,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: PowerbillSpacing.space4),
          ApplianceEditorFields(
            name: _name,
            watts: _watts,
            minutes: _minutes,
            onChanged: () => setState(() {}),
            onMinutes: (value) => setState(() => _minutes = value),
            runLabel: formatSpan(context, Duration(minutes: _minutes.round())),
          ),
          const SizedBox(height: PowerbillSpacing.space4),
          PlatformFilledButton(
            onPressed: draft == null ? null : () => _save(context, draft),
            child: Text(context.l10n.applianceSave),
          ),
        ],
      ),
    );
  }

  void _save(BuildContext context, Appliance appliance) {
    context.read<AppliancesCubit>().add(appliance).ignore();
    Navigator.of(context).pop();
  }
}
