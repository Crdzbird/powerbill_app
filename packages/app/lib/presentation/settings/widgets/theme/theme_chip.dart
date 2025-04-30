import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/settings/cubit/theme/theme_cubit.dart';

class ThemeChip extends StatelessWidget {
  const ThemeChip({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.select((ThemeCubit cubit) => cubit);
    return Chip(
      label: Text(
        theme.state.name,
        style: context.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
