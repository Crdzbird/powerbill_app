import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:power_bill/models/enums/image_enum.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/router/powerbill_screen_enum.dart';
import 'package:power_bill/presentation/splash/widgets/asset_image_widget.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => context.go(PowerbillScreenEnum.dashboard.path),
    );
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AssetImageWidget(
              ImageEnum.powerbillSplash,
              semanticsLabel: context.l10n.powerbill,
            ),
          ],
        ),
      ),
    );
  }
}
