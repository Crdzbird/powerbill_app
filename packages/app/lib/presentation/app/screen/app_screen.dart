import 'package:app/background/price_alert_scheduler.dart';
import 'package:app/presentation/app/view/app_view.dart';
import 'package:app/presentation/dashboard/timer/local_timer.dart';
import 'package:app/presentation/settings/cubit/alerts/price_alerts_cubit.dart';
import 'package:app/presentation/settings/cubit/daltonism/daltonism_cubit.dart';
import 'package:app/presentation/settings/cubit/font/font_cubit.dart';
import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:app/presentation/settings/cubit/glass/glass_cubit.dart';
import 'package:app/presentation/settings/cubit/haptic/haptic_cues_cubit.dart';
import 'package:app/presentation/settings/cubit/language/language_cubit.dart';
import 'package:app/presentation/settings/cubit/onesignal/onesignal_cubit.dart';
import 'package:app/presentation/settings/cubit/series/price_series_cubit.dart';
import 'package:app/presentation/settings/cubit/theme/theme_cubit.dart';
import 'package:daltonism/daltonism.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_font/local_font.dart';
import 'package:local_gdpr/local_gdpr.dart';
import 'package:local_language/local_language.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_package_info/local_package_info.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:local_theme/local_theme.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

class AppScreen extends StatelessWidget {
  const AppScreen({
    required this._powerbillApiClientDatasource,
    required this._powerbillDao,
    required this._oneSignalNotifyDatasource,
    required this._powerbillRepository,
    required this._devicePermissionDatasource,
    required this._localTimerDatasource,
    required this._localPackageInfoDatasource,
    required this._preferencesDatasource,
    required this._languageLocalizationDatasource,
    required this._localThemeDatasource,
    required this._localFontDatasource,
    required this._daltonismDatasource,
    required this._gdprLocalDatasource,
    required this._onesignalCubit,
    required this._languageCubit,
    required this._themeCubit,
    required this._fontCubit,
    required this._daltonismCubit,
    required this._gdprCubit,
    super.key,
  });

  final PowerbillApiClientDatasource _powerbillApiClientDatasource;
  final PowerbillDao _powerbillDao;
  final OneSignalNotifyDatasource _oneSignalNotifyDatasource;
  final PowerbillRepository _powerbillRepository;
  final DevicePermissionDatasource _devicePermissionDatasource;
  final LocalTimerDatasource _localTimerDatasource;
  final LocalPackageInfoDatasource _localPackageInfoDatasource;
  final PreferencesDataSource _preferencesDatasource;

  /// Books the day's price alerts with the system. A getter rather than a
  /// field: it is derived from what this already holds, and nothing outside
  /// this tree needs it.
  PriceAlertScheduler get _alertScheduler => PriceAlertScheduler(
    notifications: LocalNotification(
      _preferencesDatasource,
      FlutterLocalNotificationsPlugin(),
    ),
    preferences: _preferencesDatasource,
  );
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
          // Built here, not threaded through the entrypoints.
          BlocProvider(create: (_) => GlassCubit(_preferencesDatasource)),
          BlocProvider(create: (_) => HapticCuesCubit(_preferencesDatasource)),
          // Built here for the same reason: threading a notification plugin
          // through three mains to reach one Settings section is more wiring
          // than the feature is worth. The repository is how the switches find
          // the day, since the dashboard's cubit is not above this route.
          BlocProvider(
            create: (_) =>
                PriceAlertsCubit(_alertScheduler, _powerbillRepository),
          ),
          BlocProvider(
            create: (_) =>
                PriceSeriesCubit(_preferencesDatasource, _powerbillRepository)
                  ..load(),
          ),
        ],
        child: AppView(),
      ),
    );
  }
}
