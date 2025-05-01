part of 'workmanager_datasource.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    // await loading instances
    final result = await Future.wait([
      $FloorDatabaseApp.databaseBuilder(DartEnvs().databaseName).build(),
      SharedPreferencesWithCache.create(
        cacheOptions: const SharedPreferencesWithCacheOptions(),
      ),
    ]);

    // variables declaration
    final db = result[0] as DatabaseApp;
    final preferences = Preferences(
      result[1] as SharedPreferencesWithCache,
      SharedPreferencesAsync(),
    );

    // check if the user has enabled dynamic notifications
    final dynamicNotification =
        preferences.read<bool>(
          PreferencesEnum.dynamicNotification.cachedName,
        ) ??
        false;

    // if the user has not enabled dynamic notifications, return false
    // and do not execute the task
    if (!dynamicNotification) return Future.value(false);

    final localNotifications = LocalNotification(
      preferences,
      FlutterLocalNotificationsPlugin(),
      android: const AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: const DarwinInitializationSettings(),
    );

    final powerbills = await db.powerbillDao.getPowerbillByDate(
        DateTime.now().toUtcNoTime(),
      )
      ..filterAboveMean();
    if (powerbills.isEmpty) return Future.value(false);
    if (powerbills.isStart(DateTime.now().toUtcTime())) {
      await localNotifications.show(
        id: DateTime.now().millisecondsSinceEpoch,
        title: inputData?['title'] as String? ?? 'Powerbill',
        body: inputData?['body'] as String? ?? 'Powerbill',
        payload: inputData?['payload'] as String?,
        notificationDetails: NotificationDetails(
          android: ConstantsNotification.androidNotificationDetails(
            DartEnvs().notificationId,
            DartEnvs().notificationChannel,
            DartEnvs().notificationChannelDescription,
          ),
        ),
      );
    }

    return Future.value(true);
  });
}

// final class WorkManagerService extends WorkmanagerDatasource {
//   factory WorkManagerService() => _instance;

//   WorkManagerService._internal();
//   static final WorkManagerService _instance = WorkManagerService._internal();

//   @override
//   Future<void> init() async {
//     await Workmanager().initialize(
//       callbackDispatcher,
//       isInDebugMode: DartEnvs().debug,
//     );
//     if (defaultTargetPlatform == TargetPlatform.android) {
//       await Workmanager().registerPeriodicTask(
//         'ni.devotion.powerbillManager.periodic1HourTask',
//         'periodicTask',
//         initialDelay: const Duration(seconds: 10),
//         frequency: const Duration(minutes: 20),
//       );
//     }
//     if (defaultTargetPlatform == TargetPlatform.iOS) {
//       await Workmanager().registerPeriodicTask(
//         'ni.devotion.powerbillManager.periodic1HourTask',
//         'ni.devotion.powerbillManager.periodic1HourTask',
//         initialDelay: const Duration(seconds: 10),
//         inputData: <String, dynamic>{}, //ignored on iOS
//       );
//     }
//   }

//   @override
//   Future<void> cancelAll() {
//     // TODO: implement cancelAll
//     throw UnimplementedError();
//   }

//   @override
//   Future<void> startTask(BuildContext context) {
//     // TODO: implement startTask
//     throw UnimplementedError();
//   }
// }

final class WorkManagerService extends WorkmanagerDatasource {
  WorkManagerService();

  @override
  Future<void> init() {
    return Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: DartEnvs().debug,
    );
  }

  @override
  Future<void> cancelAll() {
    return Workmanager().cancelAll();
  }

  @override
  Future<void> startTask(bool isIos, Map<String, dynamic> inputData) {
    if (isIos) {
      return Workmanager().registerPeriodicTask(
        'ni.devotion.powerbillManager.periodic1HourTask',
        'ni.devotion.powerbillManager.periodic1HourTask',
        initialDelay: const Duration(seconds: 10),
        frequency: const Duration(minutes: 20),
        inputData: inputData,
      );
    }
    return Workmanager().registerPeriodicTask(
      'ni.devotion.powerbillManager.periodic1HourTask',
      'periodicTask',
      initialDelay: const Duration(seconds: 10),
      frequency: const Duration(minutes: 20),
      inputData: inputData,
    );
  }
}
