import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/font_enum_extension.dart';
import 'package:app/presentation/settings/cubit/font/font_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_font/local_font.dart';

class FontChip extends StatelessWidget {
  const FontChip({super.key});

  @override
  Widget build(BuildContext context) {
    final fontEnum = context.select<FontCubit, FontEnum>(
      (cubit) => cubit.state,
    );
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
