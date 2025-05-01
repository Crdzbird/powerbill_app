part of 'local_notification_datasource.dart';

final class LocalNotification extends LocalNotificationDatasource {
  LocalNotification(
    PreferencesDataSource preferencesDatasource,
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin, {
    AndroidInitializationSettings? android,
    DarwinInitializationSettings? iOS,
    DarwinInitializationSettings? macOS,
    LinuxInitializationSettings? linux,
    WindowsInitializationSettings? windows,
    void Function(NotificationResponse)? onDidReceiveNotificationResponse,
    void Function(NotificationResponse)?
    onDidReceiveBackgroundNotificationResponse,
  }) : _preferencesDatasource = preferencesDatasource,
       _flutterLocalNotificationsPlugin = flutterLocalNotificationsPlugin,
       _android = android,
       _iOS = iOS,
       _macOS = macOS,
       _linux = linux,
       _windows = windows,
       _onDidReceiveNotificationResponse = onDidReceiveNotificationResponse,
       _onDidReceiveBackgroundNotificationResponse =
           onDidReceiveBackgroundNotificationResponse;

  final PreferencesDataSource _preferencesDatasource;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;
  final AndroidInitializationSettings? _android;
  final DarwinInitializationSettings? _iOS;
  final DarwinInitializationSettings? _macOS;
  final LinuxInitializationSettings? _linux;
  final WindowsInitializationSettings? _windows;
  final void Function(NotificationResponse)? _onDidReceiveNotificationResponse;
  final void Function(NotificationResponse)?
  _onDidReceiveBackgroundNotificationResponse;

  @override
  Future<bool?> init() => _flutterLocalNotificationsPlugin.initialize(
    InitializationSettings(
      android: _android,
      iOS: _iOS,
      macOS: _macOS,
      linux: _linux,
      windows: _windows,
    ),
    onDidReceiveNotificationResponse: _onDidReceiveNotificationResponse,
    onDidReceiveBackgroundNotificationResponse:
        _onDidReceiveBackgroundNotificationResponse,
  );

  @override
  Future<void> cancel(int id) {
    return _flutterLocalNotificationsPlugin.cancel(id);
  }

  @override
  Future<void> cancelAll() {
    return _flutterLocalNotificationsPlugin.cancelAll();
  }

  @override
  Future<void> periodic({
    required int id,
    required String title,
    required String body,
    required RepeatInterval repeatInterval,
    String? payload,
    NotificationDetails? notificationDetails,
  }) {
    return _flutterLocalNotificationsPlugin.periodicallyShow(
      id,
      title,
      body,
      repeatInterval,
      notificationDetails ?? const NotificationDetails(),
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  @override
  Future<void> show({
    required int id,
    required String title,
    required String body,
    String? payload,
    NotificationDetails? notificationDetails,
  }) {
    return _flutterLocalNotificationsPlugin.show(
      id,
      title,
      body,
      notificationDetails ?? const NotificationDetails(),
      payload: payload,
    );
  }

  @override
  Future<void> disableNotification() => _preferencesDatasource.write<bool>(
    PreferencesEnum.dynamicNotification.cachedName,
    value: false,
  );

  @override
  Future<void> enableNotification() => _preferencesDatasource.write<bool>(
    PreferencesEnum.dynamicNotification.cachedName,
    value: true,
  );

  @override
  Stream<bool> get streamNotificationEnabled => _preferencesDatasource
      .listen<bool>(PreferencesEnum.language.cachedName)
      .mapToFunction((value) => value ?? false);

  @override
  bool get isNotificationEnabled =>
      _preferencesDatasource.read<bool>(
        PreferencesEnum.dynamicNotification.cachedName,
      ) ??
      false;
}
