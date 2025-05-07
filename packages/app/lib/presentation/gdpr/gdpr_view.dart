import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:power_bill/presentation/widgets/html/webview_builder.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

class GdprView extends StatelessWidget {
  const GdprView({super.key});

  @override
  Widget build(BuildContext context) {
    final gdprStatus = context.select((GdprCubit cubit) => cubit.state);
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.gdpr, style: context.textTheme.titleMedium),
      ),
      body: WebviewBuilder.fromUrl(
        width: context.width,
        url: '${DartEnvs().baseUrl}${EndpointsEnum.gdpr.path}',
      ),
      persistentFooterButtons: [
        ElevatedButton(
          onPressed:
              gdprStatus
                  ? null
                  : () {
                    context.read<GdprCubit>().enableGdpr();
                    Navigator.pop(context);
                  },
          child: Text(context.l10n.accept, style: context.textTheme.bodyMedium),
        ),
        TextButton(
          onPressed:
              gdprStatus
                  ? () {
                    context.read<GdprCubit>().disableGdpr();
                    Navigator.pop(context);
                  }
                  : null,
          child: Text(
            context.l10n.decline,
            style: context.textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
