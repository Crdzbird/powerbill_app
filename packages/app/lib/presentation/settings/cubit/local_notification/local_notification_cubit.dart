import 'dart:async';

import 'package:dart_envs/dart_envs.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_notification/local_notification.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';
import 'package:power_bill/presentation/workmanager/workmanager_datasource.dart';

class LocalNotificationCubit extends Cubit<bool> {
  LocalNotificationCubit(
    LocalNotificationDatasource localNotificationDatasource,
    DevicePermissionDatasource devicePermissionDatasource,
    WorkmanagerDatasource workmanagerDatasource,
    OneSignalNotifyDatasource oneSignalNotifyDatasource,
  ) : _localNotificationDatasource = localNotificationDatasource,
      _devicePermissionDatasource = devicePermissionDatasource,
      _workmanagerDatasource = workmanagerDatasource,
      _oneSignalNotifyDatasource = oneSignalNotifyDatasource,
      super(localNotificationDatasource.isNotificationEnabled) {
    listen();
  }
  final LocalNotificationDatasource _localNotificationDatasource;
  final DevicePermissionDatasource _devicePermissionDatasource;
  final WorkmanagerDatasource _workmanagerDatasource;
  final OneSignalNotifyDatasource _oneSignalNotifyDatasource;

  void getStatus() => emit(_localNotificationDatasource.isNotificationEnabled);

  Future<void> init() async {
    await _localNotificationDatasource.init();
  }

  void listen() =>
      _localNotificationStream = _localNotificationDatasource
          .streamNotificationEnabled
          .listen(emit);

  late final StreamSubscription<bool?>? _localNotificationStream;

  Future<bool> hasPermission(bool isIos) async {
    if (!isIos) return true;
    final hasPermissions = await _devicePermissionDatasource.checkPermissions([
      Permission.backgroundRefresh,
      Permission.notification,
    ]);
    if (hasPermissions.every((element) => element)) return true;
    await _devicePermissionDatasource.requestPermissions(
      kPermissions: [Permission.backgroundRefresh, Permission.notification],
    );
    return hasPermission(isIos);
  }

  Future<void> enableNotification({
    bool isIos = false,
    Map<String, dynamic> inputData = const {},
  }) async {
    try {
      _oneSignalNotifyDatasource.init(DartEnvs().onesignalApiKey);
      final result = await hasPermission(isIos);
      if (!result) {
        emit(false);
        return;
      }
      await Future.wait([
        // _workmanagerDatasource.init(),
        _oneSignalNotifyDatasource.enableRequestPermission(),
        _oneSignalNotifyDatasource.registerLowestTag(),
        _oneSignalNotifyDatasource.registerHighTariff(),
        _localNotificationDatasource.enableNotification(),
      ]);
      // await _workmanagerDatasource.startTask(isIos, inputData);
      emit(true);
    } on Exception catch (e) {
      print('Error enabling notification: $e');
      emit(false);
    }
  }

  Future<void> disableNotification() async {
    await Future.wait([
      _localNotificationDatasource.disableNotification(),
      _oneSignalNotifyDatasource.disableRequestPermission(),
      _oneSignalNotifyDatasource.removeHighTariff(),
      _oneSignalNotifyDatasource.removeLowestTag(),

      // _workmanagerDatasource.cancelAll(),
    ]);
    emit(false);
  }

  @override
  Future<void> close() {
    _localNotificationStream?.cancel();
    return super.close();
  }
}
