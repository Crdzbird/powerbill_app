import 'dart:io';
import 'package:app/bootstrap.dart';
import 'package:app/models/adapters/preferences_storage_adapter.dart';
import 'package:app/models/price_series.dart';
import 'package:app/presentation/app/screen/app_screen.dart';
import 'package:app/presentation/dashboard/timer/local_timer.dart';
import 'package:app/presentation/settings/cubit/daltonism/daltonism_cubit.dart';
import 'package:app/presentation/settings/cubit/font/font_cubit.dart';
import 'package:app/presentation/settings/cubit/gdpr/gdpr_cubit.dart';
import 'package:app/presentation/settings/cubit/language/language_cubit.dart';
import 'package:app/presentation/settings/cubit/onesignal/onesignal_cubit.dart';
import 'package:app/presentation/settings/cubit/theme/theme_cubit.dart';
import 'package:app/start_attestation.dart';
import 'package:daltonism/daltonism.dart';
import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/widgets.dart';
import 'package:local_firebase/local_firebase.dart';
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

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Drift opens lazily on first query, so unlike Floor there is nothing
  // to await here.
  final database = PowerbillDatabase();
  final result = await Future.wait([
    SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(),
    ),
    Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
  ]);
  final firebaseAnalitics = FirebaseAnalytics.instanceFor(
    app: result[1] as FirebaseApp,
  );
  final devicePermissionDatasource = DevicePermission();
  final onesignalNotify = OnesignalNotify();
  final powerbillApiClient = PowerbillApiClient();
  startAttestation(powerbillApiClient);
  final localPackageInfo = LocalPackageInfo();
  final preferencesDatasource = Preferences(
    result[0] as SharedPreferencesWithCache,
    SharedPreferencesAsync(),
  );
  final powerbillUsecase = PowerbillUsecase(
    powerbillApiClient: powerbillApiClient,
    powerbillDao: database.powerbillDao,
    // Which PVPC this household is on, applied to every read and fetch.
    selection: StoredSourceSelection(preferencesDatasource),
  );
  final languageLocalizationDatasource = LanguageLocalization(
    preferencesDatasource,
  );
  final localThemeDatasource = LocalTheme(preferencesDatasource);
  final localFontDatasource = LocalFont(preferencesDatasource);
  final daltonismDatasource = Daltonism(
    PreferencesStorageAdapter(preferencesDatasource),
  );
  final analyticDatasource = Analytic(firebaseAnalitics);
  final gdprLocalDatasource = Gdpr(analyticDatasource);
  final themeCubit = ThemeCubit(localThemeDatasource)..init();
  final fontCubit = FontCubit(localFontDatasource)..init();
  final daltonismCubit = DaltonismCubit(daltonismDatasource);
  final onesignalCubit = OnesignalCubit(
    onesignalNotify,
    devicePermissionDatasource,
    powerbillUsecase,
  )..init(DartEnvs().onesignalApiKey, isDebug: DartEnvs().debug);
  final languageCubit = LanguageCubit(languageLocalizationDatasource)
    ..initLanguage(Platform.localeName.split('_')[0]);
  final gdprCubit = GdprCubit(gdprLocalDatasource, preferencesDatasource);
  await gdprCubit.applyStored();
  final localTimer = LocalTimer();
  await bootstrap(
    () => AppScreen(
      oneSignalNotifyDatasource: onesignalNotify,
      powerbillApiClientDatasource: powerbillApiClient,
      powerbillDao: database.powerbillDao,
      powerbillRepository: powerbillUsecase,
      devicePermissionDatasource: devicePermissionDatasource,
      localTimerDatasource: localTimer,
      localPackageInfoDatasource: localPackageInfo,
      preferencesDatasource: preferencesDatasource,
      localThemeDatasource: localThemeDatasource,
      languageLocalizationDatasource: languageLocalizationDatasource,
      localFontDatasource: localFontDatasource,
      daltonismDatasource: daltonismDatasource,
      gdprLocalDatasource: gdprLocalDatasource,
      languageCubit: languageCubit,
      themeCubit: themeCubit,
      fontCubit: fontCubit,
      daltonismCubit: daltonismCubit,
      onesignalCubit: onesignalCubit,
      gdprCubit: gdprCubit,
    ),
  );
}
