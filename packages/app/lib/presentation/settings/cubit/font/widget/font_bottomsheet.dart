import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_font/local_font.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/font/font_cubit.dart';
import 'package:power_bill/presentation/settings/cubit/font/widget/font_listview.dart';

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
              SliverAppBar(
                title: Text(context.l10n.selectFont),
                centerTitle: true,
                floating: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                snap: true,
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
        TextButton(
          onPressed:
              currentSelection != null
                  ? () {
                    context.read<FontCubit>().changeFont(
                      currentSelection?.font,
                    );
                  }
                  : null,
          child: Text(context.l10n.changeFont),
        ),
      ],
    );
  }
}
