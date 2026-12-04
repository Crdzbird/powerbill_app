import 'dart:async';

import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/sheet_extension.dart';
import 'package:app/presentation/best_hours/cubit/appliances/appliances_cubit.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_labels.dart';
import 'package:app/presentation/best_hours/widgets/appliance_editor_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One load in the selector. Long press removes it, if it is somebody's own.
class ApplianceChip extends StatelessWidget {
  const ApplianceChip({
    required this.appliance,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final Appliance appliance;
  final bool selected;
  final ValueChanged<Appliance> onSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Long press rather than a delete button on every chip: a row of crosses
      // is a row of ways to lose something by mistake. The five the app ships
      // cannot be removed at all, so they get no gesture.
      onLongPress: appliance.isCustom
          ? () => context.read<AppliancesCubit>().remove(appliance).ignore()
          : null,
      child: ChoiceChip(
        avatar: Icon(
          appliance.icon,
          size: 18,
          color: selected
              ? context.colorScheme.onSecondaryContainer
              : context.colorScheme.onSurfaceVariant,
        ),
        label: Text(appliance.label(context)),
        selected: selected,
        showCheckmark: false,
        onSelected: (_) => onSelected(appliance),
      ),
    );
  }
}

/// The way to add one.
///
/// Present but inert once the list is full, so the limit is something you can
/// see rather than a chip that quietly stopped being there.
class AddApplianceChip extends StatelessWidget {
  const AddApplianceChip({required this.full, super.key});

  final bool full;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: const Icon(Icons.add, size: 18),
      label: Text(context.l10n.applianceAdd),
      onPressed: full ? null : () => _open(context),
    );
  }

  /// The sheet is built in the root overlay, above wherever this tab installed
  /// its providers, so the cubit travels with it. Without this the Save button
  /// throws `ProviderNotFoundException` the moment it is pressed.
  void _open(BuildContext context) {
    unawaited(
      context.showSheet(
        KeyEnum.applianceEditorKey.key,
        child: BlocProvider.value(
          value: context.read<AppliancesCubit>(),
          child: const ApplianceEditorSheet(),
        ),
      ),
    );
  }
}
