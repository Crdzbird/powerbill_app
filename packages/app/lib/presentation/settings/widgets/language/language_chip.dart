import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/localization_enum_extension.dart';
import 'package:app/presentation/settings/cubit/language/language_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_language/local_language.dart';
import 'package:material_ui/material_ui.dart';

class LanguageChip extends StatelessWidget {
  const LanguageChip({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context
        .select<LanguageCubit, LocalizationEnum>((cubit) => cubit.localeEnum)
        .flagWithIntl(context);
    return RichText(
      text: TextSpan(
        text: locale.$2,
        style: context.textTheme.bodyMedium?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
        children: [
          const WidgetSpan(child: SizedBox(width: 5)),
          TextSpan(text: locale.$1),
        ],
      ),
    );
  }
}
