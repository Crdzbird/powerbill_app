import 'package:dart_envs/dart_envs.dart';
import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:local_notification/local_notification.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:power_bill/presentation/settings/constants_notification.dart';
import 'package:workmanager/workmanager.dart';

part 'workmanager.dart';

sealed class WorkmanagerDatasource {
  Future<void> init();
  Future<void> startTask(bool isIos, Map<String, dynamic> inputData);
  Future<void> cancelAll();
}
