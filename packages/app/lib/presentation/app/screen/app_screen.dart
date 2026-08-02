import 'package:app/presentation/app/view/app_view.dart';
import 'package:app/presentation/dashboard/timer/local_timer.dart';
import 'package:app/presentation/settings/cubit/daltonism/daltonism_cubit.dart';
import 'package:app/presentation/settings/cubit/font/font_cubit.dart';
import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:app/presentation/settings/cubit/glass/glass_cubit.dart';
import 'package:app/presentation/settings/cubit/language/language_cubit.dart';
import 'package:app/presentation/settings/cubit/onesignal/onesignal_cubit.dart';
import 'package:app/presentation/settings/cubit/theme/theme_cubit.dart';
import 'package:daltonism/daltonism.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_ads/google_ads.dart';
import 'package:local_font/local_font.dart';
import 'package:local_gdpr/local_gdpr.dart';
import 'package:local_language/local_language.dart';
import 'package:local_package_info/local_package_info.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:local_theme/local_theme.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

class AppScreen extends StatelessWidget {
  const AppScreen({
    required GoogleAdsDatasource googleAdsDatasource,
    required PowerbillApiClientDatasource powerbillApiClientDatasource,
    required PowerbillDao powerbillDao,
    required OneSignalNotifyDatasource oneSignalNotifyDatasource,
    required PowerbillRepository powerbillRepository,
    required DevicePermissionDatasource devicePermissionDatasource,
    required LocalTimerDatasource localTimerDatasource,
    required LocalPackageInfoDatasource localPackageInfoDatasource,
    required PreferencesDataSource preferencesDatasource,
    required LanguageLocalizationDatasource languageLocalizationDatasource,
    required LocalThemeDatasource localThemeDatasource,
    required LocalFontDatasource localFontDatasource,
    required DaltonismDatasource daltonismDatasource,
    required GdprLocalDatasource gdprLocalDatasource,
    required OnesignalCubit onesignalCubit,
    required LanguageCubit languageCubit,
    required ThemeCubit themeCubit,
    required FontCubit fontCubit,
    required DaltonismCubit daltonismCubit,
    required GdprCubit gdprCubit,
    super.key,
  }) : _googleAdsDatasource = googleAdsDatasource,
       _powerbillApiClientDatasource = powerbillApiClientDatasource,
       _powerbillDao = powerbillDao,
       _oneSignalNotifyDatasource = oneSignalNotifyDatasource,
       _powerbillRepository = powerbillRepository,
       _devicePermissionDatasource = devicePermissionDatasource,
       _localTimerDatasource = localTimerDatasource,
       _localPackageInfoDatasource = localPackageInfoDatasource,
       _preferencesDatasource = preferencesDatasource,
       _languageLocalizationDatasource = languageLocalizationDatasource,
       _localThemeDatasource = localThemeDatasource,
       _localFontDatasource = localFontDatasource,
       _daltonismDatasource = daltonismDatasource,
       _gdprLocalDatasource = gdprLocalDatasource,
       _languageCubit = languageCubit,
       _themeCubit = themeCubit,
       _fontCubit = fontCubit,
       _daltonismCubit = daltonismCubit,
       _onesignalCubit = onesignalCubit,
       _gdprCubit = gdprCubit;

  final GoogleAdsDatasource _googleAdsDatasource;
  final PowerbillApiClientDatasource _powerbillApiClientDatasource;
  final PowerbillDao _powerbillDao;
  final OneSignalNotifyDatasource _oneSignalNotifyDatasource;
  final PowerbillRepository _powerbillRepository;
  final DevicePermissionDatasource _devicePermissionDatasource;
  final LocalTimerDatasource _localTimerDatasource;
  final LocalPackageInfoDatasource _localPackageInfoDatasource;
  final PreferencesDataSource _preferencesDatasource;
  final LanguageLocalizationDatasource _languageLocalizationDatasource;
  final LocalThemeDatasource _localThemeDatasource;
  final LocalFontDatasource _localFontDatasource;
  final DaltonismDatasource _daltonismDatasource;
  final GdprLocalDatasource _gdprLocalDatasource;
  final LanguageCubit _languageCubit;
  final ThemeCubit _themeCubit;
  final FontCubit _fontCubit;
  final DaltonismCubit _daltonismCubit;
  final OnesignalCubit _onesignalCubit;
  final GdprCubit _gdprCubit;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: _googleAdsDatasource),
        RepositoryProvider.value(value: _powerbillApiClientDatasource),
        RepositoryProvider.value(value: _powerbillDao),
        RepositoryProvider.value(value: _oneSignalNotifyDatasource),
        RepositoryProvider.value(value: _powerbillRepository),
        RepositoryProvider.value(value: _devicePermissionDatasource),
        RepositoryProvider.value(value: _localTimerDatasource),
        RepositoryProvider.value(value: _localPackageInfoDatasource),
        RepositoryProvider.value(value: _preferencesDatasource),
        RepositoryProvider.value(value: _languageLocalizationDatasource),
        RepositoryProvider.value(value: _localThemeDatasource),
        RepositoryProvider.value(value: _localFontDatasource),
        RepositoryProvider.value(value: _daltonismDatasource),
        RepositoryProvider.value(value: _gdprLocalDatasource),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: _languageCubit),
          BlocProvider.value(value: _themeCubit),
          BlocProvider.value(value: _fontCubit),
          BlocProvider.value(value: _daltonismCubit),
          BlocProvider.value(value: _onesignalCubit),
          BlocProvider.value(value: _gdprCubit),
          // Built here rather than threaded through all three entrypoints.
          BlocProvider(create: (_) => GlassCubit(_preferencesDatasource)),
        ],
        child: AppView(),
      ),
    );
  }
}
