import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/widgets.dart';
import 'package:local_package_info/local_package_info.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';
import 'package:power_bill/bootstrap.dart';
import 'package:power_bill/presentation/app/screen/app_screen.dart';
import 'package:power_bill/presentation/dashboard/timer/local_timer.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final result = await Future.wait([
    $FloorDatabaseApp.databaseBuilder(DartEnvs().databaseName).build(),
    PackageInfo.fromPlatform(),
  ]);
  final devicePermissionDatasource = DevicePermission();
  final onesignalNotify = OnesignalNotify();
  final powerbillApiClient = PowerbillApiClient();
  final localPackageInfo = LocalPackageInfo(result[1] as PackageInfo);
  final powerbillUsecase = PowerbillUsecase(
    powerbillApiClient: powerbillApiClient,
    powerbillDao: (result[0] as DatabaseApp).powerbillDao,
  );
  final localTimer = LocalTimer();
  await bootstrap(
    () => AppScreen(
      oneSignalNotifyDatasource: onesignalNotify,
      powerbillApiClientDatasource: powerbillApiClient,
      powerbillDao: (result[0] as DatabaseApp).powerbillDao,
      powerbillRepository: powerbillUsecase,
      devicePermissionDatasource: devicePermissionDatasource,
      localTimerDatasource: localTimer,
      localPackageInfoDatasource: localPackageInfo,
    ),
  );
}
