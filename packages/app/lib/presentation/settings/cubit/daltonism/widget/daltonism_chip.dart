import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/daltonism_enum_extension.dart';
import 'package:app/presentation/settings/cubit/daltonism/daltonism_cubit.dart';
import 'package:daltonism/daltonism.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DaltonismChip extends StatelessWidget {
  const DaltonismChip({super.key});

  @override
  Widget build(BuildContext context) {
    final type = context.select<DaltonismCubit, DaltonismEnum>(
      (cubit) => cubit.state,
    );
    return Chip(
      label: Text(
        type.toIntl(context),
        style: context.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
