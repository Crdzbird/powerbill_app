import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_theme/local_theme.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/theme/theme_cubit.dart';
import 'package:power_bill/presentation/settings/widgets/theme/theme_listview.dart';
import 'package:power_bill/presentation/widgets/platform_sliver_appbar.dart';

class ThemeBottomSheet extends StatefulWidget {
  const ThemeBottomSheet({super.key});

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  ThemeEnum? currentSelection;
  @override
  Widget build(BuildContext context) {
    final theme = context.select((ThemeCubit cubit) => cubit.themeEnum);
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
                    onThemeSelected:
                        (value) => setState(() => currentSelection = value),
                  ),
                ],
              ),
            ),
            OutlinedButton(
              onPressed:
                  currentSelection != null
                      ? () {
                        bContext.read<ThemeCubit>().changeTheme(
                          currentSelection?.theme,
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
