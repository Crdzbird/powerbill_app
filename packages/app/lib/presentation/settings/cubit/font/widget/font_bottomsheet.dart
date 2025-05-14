import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_font/local_font.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/font/font_cubit.dart';
import 'package:power_bill/presentation/settings/cubit/font/widget/font_listview.dart';
import 'package:power_bill/presentation/widgets/platform_sliver_appbar.dart';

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
                selectedFont: context.select((FontCubit cubit) => cubit.state),
                onFontSelected:
                    (value) => setState(() => currentSelection = value),
              ),
            ],
          ),
        ),
        OutlinedButton(
          onPressed:
              currentSelection != null
                  ? () {
                    context.read<FontCubit>().changeFont(
                      currentSelection?.font,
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
