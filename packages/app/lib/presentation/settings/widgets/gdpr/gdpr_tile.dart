import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/gdpr/gdpr_cubit.dart';

class GdprTile extends StatelessWidget {
  const GdprTile({super.key});

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      title: Text(context.l10n.gdpr, style: context.textTheme.bodyMedium),
      subtitle: Text(
        context.l10n.dataCollection,
        style: context.textTheme.labelMedium,
      ),
      onChanged:
          (bool value) =>
              value
                  ? context.read<GdprCubit>().enableGdpr()
                  : context.read<GdprCubit>().disableGdpr(),
      value: context.select((GdprCubit cubit) => cubit.state),
      applyCupertinoTheme: context.isApple,
    );
  }
}
