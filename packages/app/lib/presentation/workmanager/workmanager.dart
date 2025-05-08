part of 'workmanager_datasource.dart';

// @pragma('vm:entry-point')
// void callbackDispatcher() {
//   Workmanager().executeTask((task, inputData) async {
//     // await loading instances
//     final result = await Future.wait([
//       $FloorDatabaseApp.databaseBuilder(DartEnvs().databaseName).build(),
//       SharedPreferencesWithCache.create(
//         cacheOptions: const SharedPreferencesWithCacheOptions(),
//       ),
//     ]);

//     // variables declaration
//     final db = result[0] as DatabaseApp;
//     final preferences = Preferences(
//       result[1] as SharedPreferencesWithCache,
//       SharedPreferencesAsync(),
//     );

//     // check if the user has enabled dynamic notifications
//     final dynamicNotification =
//         preferences.read<bool>(
//           PreferencesEnum.dynamicNotification.cachedName,
//         ) ??
//         false;

//     // if the user has not enabled dynamic notifications, return false
//     // and do not execute the task
//     if (!dynamicNotification) return Future.value(false);

//     final localNotifications = LocalNotification(
//       preferences,
//       FlutterLocalNotificationsPlugin(),
//       android: const AndroidInitializationSettings('@mipmap/ic_launcher'),
//       iOS: const DarwinInitializationSettings(),
//     );

//     final powerbills = await db.powerbillDao.getPowerbillByDate(
//       DateTime.now().toUtcNoTime(),
//     );
//     final powerbillsAvg = powerbills.filterAboveAverage();
//     if (powerbillsAvg.isEmpty) return Future.value(false);
//     if (powerbillsAvg.filterAboveAverage().isStart(
//       DateTime.now().toUtcTime(),
//     )) {
//       await localNotifications.show(
//         id: 4745,
//         title: inputData?['title'] as String? ?? 'Powerbill',
//         body: inputData?['body'] as String? ?? 'Powerbill',
//         payload: inputData?['payload'] as String?,
//         notificationDetails: NotificationDetails(
//           android: ConstantsNotification.androidNotificationDetails(
//             DartEnvs().notificationId,
//             DartEnvs().notificationChannel,
//             DartEnvs().notificationChannelDescription,
//           ),
//         ),
//       );
//     }

//     return Future.value(true);
//   });
// }

final class WorkManagerService extends WorkmanagerDatasource {
  WorkManagerService();

  @override
  Future<void> init() {
    return Future.value();
    // return Workmanager().initialize(
    //   callbackDispatcher,
    //   isInDebugMode: DartEnvs().debug,
    // );
  }

  @override
  Future<void> cancelAll() {
    return Future.value();
    // return Workmanager().cancelAll();
  }

  @override
  Future<void> startTask(Map<String, dynamic> inputData, {bool isIos = false}) {
    return Future.value();
    // if (isIos) {
    //   return Workmanager().registerPeriodicTask(
    //     'ni.devotion.powerbillManager.periodic1HourTask',
    //     'ni.devotion.powerbillManager.periodic1HourTask',
    //     initialDelay: const Duration(seconds: 10),
    //     frequency: const Duration(minutes: 20),
    //     inputData: inputData,
    //   );
    // }
    // return Workmanager().registerPeriodicTask(
    //   'ni.devotion.powerbillManager.periodic1HourTask',
    //   'periodicTask',
    //   initialDelay: const Duration(seconds: 10),
    //   frequency: const Duration(minutes: 20),
    //   inputData: inputData,
    // );
  }
}
