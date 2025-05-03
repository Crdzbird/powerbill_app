// import 'package:workmanager/workmanager.dart';

part 'workmanager.dart';

sealed class WorkmanagerDatasource {
  Future<void> init();
  Future<void> startTask(bool isIos, Map<String, dynamic> inputData);
  Future<void> cancelAll();
}
