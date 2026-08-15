import 'package:app/models/enums/image_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:app/presentation/splash/widgets/asset_image_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => context.go(PowerbillRoutes.dashboard.path),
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
