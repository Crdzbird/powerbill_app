import 'dart:async';

import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/cubit/theme/theme_cubit.dart';
import 'package:app/presentation/settings/widgets/theme/theme_listview.dart';
import 'package:app/presentation/widgets/platform_outline_button.dart';
import 'package:app/presentation/widgets/platform_sliver_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_theme/local_theme.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

class ThemeBottomSheet extends StatefulWidget {
  const ThemeBottomSheet({super.key});

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  ThemeEnum? currentSelection;
  @override
  Widget build(BuildContext context) {
    final theme = context.select<ThemeCubit, ThemeEnum>(
      (cubit) => cubit.themeEnum,
    );
    return Builder(
      builder: (bContext) {
        return Column(
          children: [
            Flexible(
              child: CustomScrollView(
                slivers: [
                  PlatformSliverAppbar(
                    title: Text(
                      bContext.l10n.selectTheme,
                      style: context.textTheme.headlineMedium,
                    ),
                    centerTitle: true,
                    stretch: true,
                  ),
                  ThemeListView(
                    themes: ThemeEnum.values,
                    selectedTheme: theme,
                    onThemeSelected: (value) =>
                        setState(() => currentSelection = value),
                  ),
                ],
              ),
            ),
            PlatformOutlinedButton(
              onPressed: currentSelection != null
                  ? () {
                      unawaited(
                        bContext.read<ThemeCubit>().changeTheme(
                          currentSelection?.theme,
                        ),
                      );
                      setState(() => currentSelection = null);
                    }
                  : null,
              child: Text(bContext.l10n.changeTheme),
            ),
          ],
        );
      },
    );
  }
}
