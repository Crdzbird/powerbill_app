import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/models/extensions/fonts.enum.extension.dart';
import 'package:power_bill/presentation/settings/cubit/font/font_cubit.dart';

class FontChip extends StatelessWidget {
  const FontChip({super.key});

  @override
  Widget build(BuildContext context) {
    final fontEnum = context.select((FontCubit cubit) => cubit.state);
    return Chip(
      label: Text(
        fontEnum.toIntl(context),
        style: context.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w700,
          fontFamily: fontEnum.font,
        ),
      ),
    );
  }
}
