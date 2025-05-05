import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/onesignal/onesignal_cubit.dart';

class OnesignalTile extends StatelessWidget {
  const OnesignalTile({super.key});

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      title: Text(
        context.l10n.dynamicNotification,
        style: context.textTheme.bodyMedium,
      ),
      subtitle: Text(
        context.l10n.descriptionDynamicNotification,
        style: context.textTheme.labelMedium,
      ),
      onChanged:
          (bool value) =>
              value
                  ? context.read<OnesignalCubit>().enableNotification()
                  : context.read<OnesignalCubit>().disableNotification(),
      value: context.select((OnesignalCubit cubit) => cubit.state),
      applyCupertinoTheme: context.isApple,
    );
  }
}
