// import 'package:workmanager/workmanager.dart';

part 'workmanager.dart';

sealed class WorkmanagerDatasource {
  String get notificationChannelId;
  Future<void> init();
  Future<void> startTask(Map<String, dynamic> inputData, {bool isIos = false});
  Future<void> cancelAll();
}


//privado nancy: 633351833