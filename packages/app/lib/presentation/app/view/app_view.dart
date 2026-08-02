import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/app/utils/locale_resolution.dart';
import 'package:app/presentation/app/utils/platform_scroll_behavior.dart';
import 'package:app/presentation/l10n/arb/app_localizations.dart';
import 'package:app/presentation/l10n/l10n.dart';
import 'package:app/presentation/router/powerbill_router.dart';
import 'package:app/presentation/settings/cubit/language/language_cubit.dart';
import 'package:app/presentation/settings/cubit/theme/theme_cubit.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppView extends StatelessWidget {
  AppView({super.key, GoRouter? router})
    : pbRouter = router ?? PowerbillRouter().router;
  final GoRouter pbRouter;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle: (titleContext) =>
          titleContext.l10n.powerbill,
      // showPerformanceOverlay: DartEnvs().debug,
      theme: context.themeModes.$1,
      darkTheme: context.themeModes.$2,
      debugShowCheckedModeBanner: DartEnvs().debug,
      themeMode: context.select<ThemeCubit, ThemeMode>((cubit) => cubit.state),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: localeResolution,
      locale: context.select<LanguageCubit, Locale>((cubit) => cubit.state),
      scrollBehavior: PlatformScrollBehavior(),
      routerConfig: pbRouter,
    );
  }
}
