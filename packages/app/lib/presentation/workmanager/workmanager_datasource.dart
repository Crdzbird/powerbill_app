// import 'package:workmanager/workmanager.dart';

part 'workmanager.dart';

sealed class WorkmanagerDatasource {
  Future<void> init();
  Future<void> startTask(Map<String, dynamic> inputData, {bool isIos = false});
  Future<void> cancelAll();
}
