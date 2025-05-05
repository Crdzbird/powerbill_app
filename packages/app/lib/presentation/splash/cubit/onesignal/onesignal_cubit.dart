import 'package:dart_envs/dart_envs.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';

part 'onesignal_state.dart';

final class OnesignalCubit extends Cubit<OnesignalState> {
  OnesignalCubit(
    OneSignalNotifyDatasource oneSignalNotifyDatasource,
    DevicePermissionDatasource devicePermissionDatasource,
  ) : _devicePermissionDatasource = devicePermissionDatasource,
      _oneSignalNotifyDatasource = oneSignalNotifyDatasource,
      super(OnesignalLoading());

  final OneSignalNotifyDatasource _oneSignalNotifyDatasource;
  final DevicePermissionDatasource _devicePermissionDatasource;

  void init() {
    emit(OnesignalLoading());
    try {
      _oneSignalNotifyDatasource
        ..init(DartEnvs().onesignalApiKey)
        ..logLevel(OSLogLevel.debug, isDebug: DartEnvs().debug);

      emit(const OnesignalGranted());
    } on Exception catch (e) {
      emit(OnesignalError(e.toString()));
    }
  }

  Future<void> setNotification() async {
    try {
      await _oneSignalNotifyDatasource.enableRequestPermission();
      await _oneSignalNotifyDatasource.registerLowestTag();
    } on Exception catch (e) {
      emit(OnesignalError(e.toString()));
    }
  }

  Future<void> setNotifications() => Future.wait([
    _oneSignalNotifyDatasource.enableRequestPermission(),
    _oneSignalNotifyDatasource.registerLowestTag(),
  ]);
}
