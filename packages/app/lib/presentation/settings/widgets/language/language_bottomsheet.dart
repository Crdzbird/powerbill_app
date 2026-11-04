import 'dart:async';

import 'package:app/models/extensions/locale_extension.dart';
import 'package:app/models/offered_languages.dart';
import 'package:app/presentation/settings/cubit/language/language_cubit.dart';
import 'package:app/presentation/settings/widgets/language/language_listview.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_language/local_language.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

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
                languages: offeredLanguages(
                  device: context.deviceLocales,
                  shipped: AppLocalizations.supportedLocales,
                ),
                selectedLanguage: context.locale.toLocaleEnum,
                onLanguageSelected: (value) =>
                    setState(() => curentSelection = value),
              ),
            ],
          ),
        ),
        PlatformOutlinedButton(
          onPressed: curentSelection != null
              ? () {
                  unawaited(
                    context.read<LanguageCubit>().changeLanguage(
                      curentSelection!.locale.$1,
                    ),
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
