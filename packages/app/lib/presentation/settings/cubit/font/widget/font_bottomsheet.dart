import 'dart:async';

import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/cubit/font/font_cubit.dart';
import 'package:app/presentation/settings/cubit/font/widget/font_listview.dart';
import 'package:app/presentation/widgets/platform_outline_button.dart';
import 'package:app/presentation/widgets/platform_sliver_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_font/local_font.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

class FontBottomSheet extends StatefulWidget {
  const FontBottomSheet({super.key});

  @override
  State<FontBottomSheet> createState() => _FontBottomSheetState();
}

class _FontBottomSheetState extends State<FontBottomSheet> {
  FontEnum? currentSelection;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Flexible(
          child: CustomScrollView(
            slivers: [
              PlatformSliverAppbar(
                title: Text(
                  context.l10n.selectFont,
                  style: context.textTheme.headlineMedium,
                ),
                centerTitle: true,
                stretch: true,
              ),
              FontListView(
                fonts: FontEnum.values,
                selectedFont: context.select<FontCubit, FontEnum>(
                  (cubit) => cubit.state,
                ),
                onFontSelected: (value) =>
                    setState(() => currentSelection = value),
              ),
            ],
          ),
        ),
        PlatformOutlinedButton(
          onPressed: currentSelection != null
              ? () {
                  unawaited(
                    context.read<FontCubit>().changeFont(
                      currentSelection?.font,
                    ),
                  );
                  setState(() => currentSelection = null);
                }
              : null,
          child: Text(context.l10n.changeFont),
        ),
      ],
    );
  }
}
