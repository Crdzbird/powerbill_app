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

  Future<void> init() async {
    try {
      emit(OnesignalLoading());
      _oneSignalNotifyDatasource
        ..init(DartEnvs().onesignalApiKey)
        ..logLevel(OSLogLevel.debug, isDebug: DartEnvs().debug);

      final hasPermission = await _devicePermissionDatasource.checkPermission(
        Permission.notification,
      );
      if (hasPermission) {
        await setNotifications();
        return emit(const OnesignalGranted());
      }
      final status = await _devicePermissionDatasource.requestPermission(
        Permission.notification,
      );
      if (status.hasGranted) {
        await setNotifications();
        return emit(const OnesignalGranted());
      }
      emit(const OnesignalDenied());
    } on Exception catch (e) {
      emit(OnesignalError(e.toString()));
    }
  }

  Future<void> setNotifications() => Future.wait([
    _oneSignalNotifyDatasource.enableRequestPermission(),
    _oneSignalNotifyDatasource.registerLowestTag(),
  ]);
}
