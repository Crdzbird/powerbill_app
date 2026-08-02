import 'package:app/models/enums/image_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/l10n/l10n.dart';
import 'package:app/presentation/router/powerbill_screen_enum.dart';
import 'package:app/presentation/splash/widgets/asset_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => context.go(PowerbillScreenEnum.dashboardTab.path),
    );
    return Scaffold(
      body: AssetImageWidget(
        ImageEnum.roundedPowerbill,
        width: context.width,
        height: context.height,
        semanticsLabel: context.l10n.powerbill,
      ),
    );
  }
}
