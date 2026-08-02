import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/gdpr/gdpr_screen.dart';
import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

class GdprTile extends StatelessWidget {
  const GdprTile({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onLongPress:
          () => context.showSheet(
            isScrollControlled: false,
            KeyEnum.gdprKey.key,
            child: GdprScreen(gdprCubit: context.read<GdprCubit>()),
          ),
      child: SwitchListTile.adaptive(
        title: Text(context.l10n.gdpr, style: context.textTheme.bodyMedium),
        subtitle: Text(
          context.l10n.dataCollection,
          style: context.textTheme.labelMedium,
        ),
        onChanged:
            (value) =>
                value
                    ? context.read<GdprCubit>().enableGdpr()
                    : context.read<GdprCubit>().disableGdpr(),
        value: context.select<GdprCubit, bool>((cubit) => cubit.state),
        applyCupertinoTheme: context.isApple,
      ),
    );
  }
}
