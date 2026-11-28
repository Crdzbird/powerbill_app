import 'package:app/background/evening_prefetch_gate.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/app/push/push_scope.dart';
import 'package:app/presentation/app/utils/api_language_sync.dart';
import 'package:app/presentation/app/utils/locale_resolution.dart';
import 'package:app/presentation/app/utils/platform_scroll_behavior.dart';
import 'package:app/presentation/router/powerbill_router.dart';
import 'package:app/presentation/settings/cubit/glass/glass_cubit.dart';
import 'package:app/presentation/settings/cubit/language/language_cubit.dart';
import 'package:app/presentation/settings/cubit/theme/theme_cubit.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class AppView extends StatelessWidget {
  AppView({super.key, GoRouter? router})
    : pbRouter = router ?? PowerbillRouter().router;
  final GoRouter pbRouter;

  @override
  Widget build(BuildContext context) {
    // Above the router rather than inside it, so the app keeps one prefetch
    // timer for its whole life instead of one per screen — and below the
    // providers, which is what lets it read the repository.
    return EveningPrefetchGate(
      child: MaterialApp.router(
        onGenerateTitle: (titleContext) => titleContext.l10n.powerbill,
        // showPerformanceOverlay: DartEnvs().debug,
        theme: context.themeModes.$1,
        darkTheme: context.themeModes.$2,
        debugShowCheckedModeBanner: DartEnvs().debug,
        themeMode: context.select<ThemeCubit, ThemeMode>(
          (cubit) => cubit.state,
        ),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        localeListResolutionCallback: localeResolution,
        locale: context.select<LanguageCubit, Locale>((cubit) => cubit.state),
        scrollBehavior: const PlatformScrollBehavior(),
        routerConfig: pbRouter,
        // Both need to be inside MaterialApp: the scope reads the theme to
        // know the platform, the sync reads the resolved Localizations.
        builder: (bContext, child) => ApiLanguageSync(
          child: PushScope(
            child: GlassScope(
              enabled: bContext.select<GlassCubit, bool>((c) => c.state),
              child: child ?? const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}
