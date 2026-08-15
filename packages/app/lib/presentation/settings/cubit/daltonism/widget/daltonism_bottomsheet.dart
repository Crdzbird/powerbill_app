import 'dart:async';

import 'package:app/presentation/settings/cubit/daltonism/daltonism_cubit.dart';
import 'package:app/presentation/settings/cubit/daltonism/widget/daltonism_listview.dart';
import 'package:daltonism/daltonism.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class DaltonismBottomSheet extends StatefulWidget {
  const DaltonismBottomSheet({super.key});

  @override
  State<DaltonismBottomSheet> createState() => _DaltonismBottomSheetState();
}

class _DaltonismBottomSheetState extends State<DaltonismBottomSheet> {
  DaltonismEnum? currentSelection;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Flexible(
          child: CustomScrollView(
            slivers: [
              PlatformSliverAppbar(
                title: Text(
                  context.l10n.selectColorBlindness,
                  style: context.textTheme.headlineMedium,
                ),
                centerTitle: true,
                stretch: true,
              ),
              DaltonismListView(
                daltonismEnum: DaltonismEnum.values,
                current: context.select<DaltonismCubit, DaltonismEnum>(
                  (cubit) => cubit.state,
                ),
                onBlindnessSelected: (value) =>
                    setState(() => currentSelection = value),
              ),
            ],
          ),
        ),
        PlatformOutlinedButton(
          onPressed: currentSelection != null
              ? () {
                  unawaited(
                    context.read<DaltonismCubit>().change(
                      currentSelection?.type,
                    ),
                  );
                  setState(() => currentSelection = null);
                }
              : null,
          child: Text(context.l10n.changeColorBlindness),
        ),
      ],
    );
  }
}
