import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/models/extensions/localization_enum_extension.dart';
import 'package:power_bill/presentation/settings/cubit/language/bloc/language_cubit.dart';

class LanguageChip extends StatelessWidget {
  const LanguageChip({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context
        .select((LanguageCubit cubit) => cubit.localeEnum)
        .flagWithIntl(context);
    return Chip(
      label: RichText(
        text: TextSpan(
          text: locale.$2,
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          children: [
            const WidgetSpan(child: SizedBox(width: 5)),
            TextSpan(
              text: locale.$1,
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
