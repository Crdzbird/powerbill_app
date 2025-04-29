import 'package:flutter/material.dart';
import 'package:power_bill/presentation/app/utils/locale_resolution.dart';
import 'package:power_bill/presentation/app/utils/platform_scroll_behavior.dart';
import 'package:power_bill/presentation/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/l10n/arb/app_localizations.dart';
import 'package:power_bill/presentation/router/powerbill_router.dart';

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: context.themeModes.$1,
      darkTheme: context.themeModes.$2,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: localeResolution,
      scrollBehavior: PlatformScrollBehavior(),
      routerConfig: PowerbillRouter().router,
    );
  }
}
