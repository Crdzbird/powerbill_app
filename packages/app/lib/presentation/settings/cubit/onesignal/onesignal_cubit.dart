import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';

part 'onesignal_state.dart';

final class OnesignalCubit extends Cubit<bool> {
  OnesignalCubit(
    OneSignalNotifyDatasource oneSignalNotifyDatasource,
    DevicePermissionDatasource devicePermissionDatasource,
  ) : _devicePermissionDatasource = devicePermissionDatasource,
      _oneSignalNotifyDatasource = oneSignalNotifyDatasource,
      super(oneSignalNotifyDatasource.hasPermission);

  final OneSignalNotifyDatasource _oneSignalNotifyDatasource;
  final DevicePermissionDatasource _devicePermissionDatasource;

  void init(String appId, {bool isDebug = false}) {
    try {
      _oneSignalNotifyDatasource
        ..init(appId)
        ..logLevel(OSLogLevel.verbose, isDebug: isDebug)
        ..disableLocationDataShare();
      emit(_oneSignalNotifyDatasource.hasPermission);
    } on Exception catch (_) {
      emit(false);
    }
  }

  Future<void> setNotification() async {
    try {
      await _oneSignalNotifyDatasource.enableRequestPermission();
      await _oneSignalNotifyDatasource.registerLowestTag();
    } on Exception catch (_) {
      emit(false);
    }
  }

  Future<bool> hasPermission() async {
    final hasPermission = await _devicePermissionDatasource.checkPermission(
      Permission.notification,
    );
    if (hasPermission) return true;
    final status = await _devicePermissionDatasource.requestPermission(
      Permission.notification,
    );
    return status.hasGranted;
  }

  Future<void> enableNotification() async {
    try {
      final result = await Future.wait<dynamic>([
        hasPermission(),
        _oneSignalNotifyDatasource.disableLocationDataShare(),
      ]);
      if (!(result[0] as bool)) {
        emit(false);
        return;
      }
      await Future.wait([
        _oneSignalNotifyDatasource.enableRequestPermission(),
        _oneSignalNotifyDatasource.registerHighTariff(),
        _oneSignalNotifyDatasource.registerLowestTag(),
      ]);
      emit(true);
    } on Exception catch (_) {
      emit(false);
    }
  }

  Future<void> disableNotification() async {
    try {
      await Future.wait([
        _oneSignalNotifyDatasource.disableRequestPermission(),
        _oneSignalNotifyDatasource.removeHighTariff(),
        _oneSignalNotifyDatasource.removeLowestTag(),
      ]);
      emit(false);
    } on Exception catch (_) {
      emit(true);
    }
  }
}
