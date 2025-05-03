import 'dart:io';

import 'package:daltonism/daltonism.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/widgets.dart';
import 'package:google_ads/google_ads.dart';
import 'package:local_font/local_font.dart';
import 'package:local_language/local_language.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_package_info/local_package_info.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:local_theme/local_theme.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';
import 'package:power_bill/bootstrap.dart';
import 'package:power_bill/presentation/app/screen/app_screen.dart';
import 'package:power_bill/presentation/dashboard/timer/local_timer.dart';
import 'package:power_bill/presentation/settings/cubit/daltonism/daltonism_cubit.dart';
import 'package:power_bill/presentation/settings/cubit/font/font_cubit.dart';
import 'package:power_bill/presentation/settings/cubit/language/language_cubit.dart';
import 'package:power_bill/presentation/settings/cubit/local_notification/local_notification_cubit.dart';
import 'package:power_bill/presentation/settings/cubit/theme/theme_cubit.dart';
import 'package:power_bill/presentation/workmanager/workmanager_datasource.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final result = await Future.wait([
    $FloorDatabaseApp.databaseBuilder(DartEnvs().databaseName).build(),
    PackageInfo.fromPlatform(),
    SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(),
    ),
  ]);
  final devicePermissionDatasource = DevicePermission();
  final onesignalNotify = OnesignalNotify();
  final powerbillApiClient = PowerbillApiClient();
  final localPackageInfo = LocalPackageInfo(result[1] as PackageInfo);
  final powerbillUsecase = PowerbillUsecase(
    powerbillApiClient: powerbillApiClient,
    powerbillDao: (result[0] as DatabaseApp).powerbillDao,
  );
  final preferencesDatasource = Preferences(
    result[2] as SharedPreferencesWithCache,
    SharedPreferencesAsync(),
  );
  final languageLocalizationDatasource = LanguageLocalization(
    preferencesDatasource,
  );
  final googleAdsDatasource = GoogleAds(mobileAds: MobileAds.instance);
  final localThemeDatasource = LocalTheme(preferencesDatasource);
  final localFontDatasource = LocalFont(preferencesDatasource);
  final daltonismDatasource = Daltonism(preferencesDatasource);
  final workmanagerDatasource = WorkManagerService();
  final localNotificationDatasource = LocalNotification(
    preferencesDatasource,
    FlutterLocalNotificationsPlugin(),
    android: const AndroidInitializationSettings('@mipmap/ic_launcher'),
    iOS: const DarwinInitializationSettings(),
  );
  final themeCubit = ThemeCubit(localThemeDatasource)..init();
  final fontCubit = FontCubit(localFontDatasource)..init();
  final daltonismCubit = DaltonismCubit(daltonismDatasource);
  final localNotificationCubit = LocalNotificationCubit(
    localNotificationDatasource,
    devicePermissionDatasource,
    workmanagerDatasource,
    onesignalNotify,
  );
  final languageCubit = LanguageCubit(languageLocalizationDatasource)
    ..initLanguage(Platform.localeName.split('_')[0]);
  final localTimer = LocalTimer();
  await bootstrap(
    () => AppScreen(
      googleAdsDatasource: googleAdsDatasource,
      oneSignalNotifyDatasource: onesignalNotify,
      powerbillApiClientDatasource: powerbillApiClient,
      powerbillDao: (result[0] as DatabaseApp).powerbillDao,
      powerbillRepository: powerbillUsecase,
      devicePermissionDatasource: devicePermissionDatasource,
      localTimerDatasource: localTimer,
      localPackageInfoDatasource: localPackageInfo,
      preferencesDatasource: preferencesDatasource,
      localThemeDatasource: localThemeDatasource,
      languageLocalizationDatasource: languageLocalizationDatasource,
      localFontDatasource: localFontDatasource,
      daltonismDatasource: daltonismDatasource,
      localNotificationDatasource: localNotificationDatasource,
      languageCubit: languageCubit,
      themeCubit: themeCubit,
      fontCubit: fontCubit,
      daltonismCubit: daltonismCubit,
      localNotificationCubit: localNotificationCubit..init(),
    ),
  );
}
