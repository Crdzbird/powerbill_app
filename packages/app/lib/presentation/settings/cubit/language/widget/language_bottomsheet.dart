import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_language/local_language.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/models/extensions/locale_list_extension.dart';
import 'package:power_bill/presentation/l10n/arb/app_localizations.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/language/bloc/language_cubit.dart';
import 'package:power_bill/presentation/settings/cubit/language/language.listview.widget.dart';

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
              SliverAppBar(
                title: Text(context.l10n.selectLanguage),
                centerTitle: true,
                floating: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                snap: true,
              ),
              LanguageListViewWidget(
                languages: AppLocalizations.supportedLocales.toLocaleEnumList,
                selectedLanguage: LocalizationEnum.completeId(
                  context.locale.languageCode,
                ),
                onLanguageSelected:
                    (value) => setState(() => curentSelection = value),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: () {
            context.read<LanguageCubit>().changeLanguage(
              curentSelection!.locale.$1,
            );
          },
          child: Text(context.l10n.changeLanguage),
        ),
      ],
    );
  }
}
