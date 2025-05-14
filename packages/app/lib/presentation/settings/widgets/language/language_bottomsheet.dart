import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_language/local_language.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/models/extensions/locale_extension.dart';
import 'package:power_bill/models/extensions/locale_list_extension.dart';
import 'package:power_bill/models/extensions/localization_enum_list_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/language/language_cubit.dart';
import 'package:power_bill/presentation/settings/widgets/language/language_listview.dart';
import 'package:power_bill/presentation/widgets/platform_sliver_appbar.dart';

class LanguageBottomSheet extends StatefulWidget {
  const LanguageBottomSheet({super.key});

  @override
  State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
  LocalizationEnum? curentSelection;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Flexible(
          child: CustomScrollView(
            slivers: [
              PlatformSliverAppbar(
                title: Text(
                  context.l10n.selectLanguage,
                  style: context.textTheme.headlineMedium,
                ),
                centerTitle: true,
                stretch: true,
              ),
              LanguageListViewWidget(
                languages: context.deviceLocales.toLocaleEnumList.noDuplicates,
                selectedLanguage: context.locale.toLocaleEnum,
                onLanguageSelected:
                    (value) => setState(() => curentSelection = value),
              ),
            ],
          ),
        ),
        OutlinedButton(
          onPressed:
              curentSelection != null
                  ? () {
                    context.read<LanguageCubit>().changeLanguage(
                      curentSelection!.locale.$1,
                    );
                    setState(() => curentSelection = null);
                  }
                  : null,
          child: Text(context.l10n.changeLanguage),
        ),
      ],
    );
  }
}
