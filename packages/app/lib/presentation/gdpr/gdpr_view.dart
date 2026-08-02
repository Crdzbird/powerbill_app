import 'dart:async';

import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:app/presentation/widgets/html/webview_builder.dart';
import 'package:app/presentation/widgets/platform_elevated_button.dart';
import 'package:app/presentation/widgets/platform_text_button.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

class GdprView extends StatelessWidget {
  const GdprView({super.key});

  @override
  Widget build(BuildContext context) {
    final gdprStatus = context.select<GdprCubit, bool>((cubit) => cubit.state);
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.gdpr, style: context.textTheme.titleMedium),
      ),
      body: WebviewBuilder.fromUrl(
        width: context.width,
        url: '${DartEnvs().baseUrl}${EndpointsEnum.gdpr.path}',
      ),
      persistentFooterButtons: [
        PlatformElevatedButton(
          onPressed: gdprStatus
              ? null
              : () {
                  unawaited(context.read<GdprCubit>().enableGdpr());
                  Navigator.pop(context);
                },
          child: Text(context.l10n.accept, style: context.textTheme.bodyMedium),
        ),
        PlatformTextButton(
          onPressed: gdprStatus
              ? () {
                  unawaited(context.read<GdprCubit>().disableGdpr());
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
