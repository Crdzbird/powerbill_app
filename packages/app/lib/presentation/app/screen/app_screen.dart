import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_language/local_language.dart';
import 'package:local_package_info/local_package_info.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';
import 'package:power_bill/presentation/app/view/app_view.dart';
import 'package:power_bill/presentation/dashboard/timer/local_timer.dart';
import 'package:power_bill/presentation/settings/cubit/language/bloc/language_cubit.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

class AppScreen extends StatelessWidget {
  const AppScreen({
    required PowerbillApiClientDatasource powerbillApiClientDatasource,
    required PowerbillDao powerbillDao,
    required OneSignalNotifyDatasource oneSignalNotifyDatasource,
    required PowerbillRepository powerbillRepository,
    required DevicePermissionDatasource devicePermissionDatasource,
    required LocalTimerDatasource localTimerDatasource,
    required LocalPackageInfoDatasource localPackageInfoDatasource,
    required PreferencesDataSource preferencesDatasource,
    required LanguageLocalizationDatasource languageLocalizationDatasource,
    required LanguageCubit languageCubit,
    super.key,
  }) : _powerbillApiClientDatasource = powerbillApiClientDatasource,
       _powerbillDao = powerbillDao,
       _oneSignalNotifyDatasource = oneSignalNotifyDatasource,
       _powerbillRepository = powerbillRepository,
       _devicePermissionDatasource = devicePermissionDatasource,
       _localTimerDatasource = localTimerDatasource,
       _localPackageInfoDatasource = localPackageInfoDatasource,
       _preferencesDatasource = preferencesDatasource,
       _languageLocalizationDatasource = languageLocalizationDatasource,
       _languageCubit = languageCubit;

  final PowerbillApiClientDatasource _powerbillApiClientDatasource;
  final PowerbillDao _powerbillDao;
  final OneSignalNotifyDatasource _oneSignalNotifyDatasource;
  final PowerbillRepository _powerbillRepository;
  final DevicePermissionDatasource _devicePermissionDatasource;
  final LocalTimerDatasource _localTimerDatasource;
  final LocalPackageInfoDatasource _localPackageInfoDatasource;
  final PreferencesDataSource _preferencesDatasource;
  final LanguageLocalizationDatasource _languageLocalizationDatasource;
  final LanguageCubit _languageCubit;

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
      ],
      child: BlocProvider.value(value: _languageCubit, child: AppView()),
    );
  }
}
