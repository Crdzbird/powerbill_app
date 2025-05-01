import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_notification/local_notification.dart';

class LocalNotificationCubit extends Cubit<bool> {
  LocalNotificationCubit(
    LocalNotificationDatasource localNotificationDatasource,
  ) : _localNotificationDatasource = localNotificationDatasource,
      super(localNotificationDatasource.isNotificationEnabled) {
    listen();
  }
  final LocalNotificationDatasource _localNotificationDatasource;

  void getStatus() => emit(_localNotificationDatasource.isNotificationEnabled);

  Future<void> init() async {
    await _localNotificationDatasource.init();
  }

  void listen() =>
      _localNotificationStream = _localNotificationDatasource
          .streamNotificationEnabled
          .listen(emit);

  late final StreamSubscription<bool?>? _localNotificationStream;

  Future<void> show({
    required int id,
    required String title,
    required String body,
    String? payload,
    NotificationDetails? notificationDetails,
  }) async {
    await _localNotificationDatasource.show(
      id: id,
      title: title,
      body: body,
      payload: payload,
      notificationDetails: notificationDetails,
    );
  }

  Future<void> enableNotification() async {
    await _localNotificationDatasource.enableNotification();
    emit(true);
  }

  Future<void> disableNotification() async {
    await _localNotificationDatasource.disableNotification();
    emit(false);
  }

  @override
  Future<void> close() {
    _localNotificationStream?.cancel();
    return super.close();
  }
}
