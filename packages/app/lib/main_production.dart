import 'package:dart_envs/dart_envs.dart';
import 'package:flutter/widgets.dart';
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
  final db =
      await $FloorDatabaseApp.databaseBuilder(DartEnvs().databaseName).build();
  final devicePermissionDatasource = DevicePermission();
  final onesignalNotify = OnesignalNotify();
  final powerbillApiClient = PowerbillApiClient();
  final powerbillUsecase = PowerbillUsecase(
    powerbillApiClient: powerbillApiClient,
    powerbillDao: db.powerbillDao,
  );
  final localTimer = LocalTimer();
  await bootstrap(
    () => AppScreen(
      oneSignalNotifyDatasource: onesignalNotify,
      powerbillApiClientDatasource: powerbillApiClient,
      powerbillDao: db.powerbillDao,
      powerbillRepository: powerbillUsecase,
      devicePermissionDatasource: devicePermissionDatasource,
      localTimerDatasource: localTimer,
    ),
  );
}
