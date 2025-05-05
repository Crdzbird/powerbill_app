import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/app/utils/locale_resolution.dart';
import 'package:power_bill/presentation/app/utils/platform_scroll_behavior.dart';
import 'package:power_bill/presentation/l10n/arb/app_localizations.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/router/powerbill_router.dart';
import 'package:power_bill/presentation/settings/cubit/language/language_cubit.dart';
import 'package:power_bill/presentation/settings/cubit/theme/theme_cubit.dart';

class AppView extends StatelessWidget {
  AppView({super.key, GoRouter? router})
    : pbRouter = router ?? PowerbillRouter().router;
  final GoRouter pbRouter;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle:
          (BuildContext titleContext) => titleContext.l10n.powerbill,
      theme: context.themeModes.$1,
      darkTheme: context.themeModes.$2,
      debugShowCheckedModeBanner: DartEnvs().debug,
      themeMode: context.select((ThemeCubit cubit) => cubit.state),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: localeResolution,
      locale: context.select((LanguageCubit cubit) => cubit.state),
      scrollBehavior: PlatformScrollBehavior(),
      routerConfig: pbRouter,
    );
  }
}
