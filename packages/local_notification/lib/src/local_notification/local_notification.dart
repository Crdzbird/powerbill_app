part of 'local_notification_datasource.dart';

final class LocalNotification extends LocalNotificationDatasource {
  LocalNotification(
    PreferencesDataSource preferencesDatasource,
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin, {
    this._android,
    this._iOS,
    this._macOS,
    this._linux,
    this._windows,
    this._onDidReceiveNotificationResponse,
    this._onDidReceiveBackgroundNotificationResponse,
  }) : _preferencesDatasource = preferencesDatasource,
       _flutterLocalNotificationsPlugin = flutterLocalNotificationsPlugin;

  final PreferencesDataSource _preferencesDatasource;

  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;

  /// The set-up and the consent the OS wants before it takes a booking.
  late final _permit = NotificationPermit(_flutterLocalNotificationsPlugin);
  final AndroidInitializationSettings? _android;
  final DarwinInitializationSettings? _iOS;
  final DarwinInitializationSettings? _macOS;
  final LinuxInitializationSettings? _linux;
  final WindowsInitializationSettings? _windows;
  final void Function(NotificationResponse)? _onDidReceiveNotificationResponse;
  final void Function(NotificationResponse)?
  _onDidReceiveBackgroundNotificationResponse;

  @override
  // flutter_local_notifications 22 moved every plugin entry point to named
  // parameters; the positional forms below are gone.
  Future<bool?> init() => _flutterLocalNotificationsPlugin.initialize(
    settings: InitializationSettings(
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
  Future<bool> ensurePermitted() => _permit.ensure();

  @override
  Future<List<PendingNotificationRequest>> pending() =>
      _flutterLocalNotificationsPlugin.pendingNotificationRequests();

  @override
  Future<void> cancel(int id) =>
      _flutterLocalNotificationsPlugin.cancel(id: id);

  @override
  Future<void> cancelAll() => _flutterLocalNotificationsPlugin.cancelAll();

  @override
  Future<void> periodic({
    required int id,
    required String title,
    required String body,
    required RepeatInterval repeatInterval,
    String? payload,
    NotificationDetails? notificationDetails,
  }) => _flutterLocalNotificationsPlugin.periodicallyShow(
    id: id,
    title: title,
    body: body,
    repeatInterval: repeatInterval,
    notificationDetails: notificationDetails ?? const NotificationDetails(),
    payload: payload,
    androidScheduleMode: AndroidScheduleMode.exact,
  );

  @override
  Future<void> scheduleAt({
    required int id,
    required String title,
    required String body,
    required DateTime when,
    String? payload,
    NotificationDetails? notificationDetails,
  }) async {
    await _permit.prepare();
    return _flutterLocalNotificationsPlugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: tz.TZDateTime.from(when, tz.local),
      notificationDetails: notificationDetails ?? const NotificationDetails(),
      payload: payload,
      // Inexact would let Android slide this by minutes to save battery, and a
      // notification that the cheapest hour has started is worth nothing once
      // the hour is under way.
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  @override
  Future<void> show({
    required int id,
    required String title,
    required String body,
    String? payload,
    NotificationDetails? notificationDetails,
  }) => _flutterLocalNotificationsPlugin.show(
    id: id,
    title: title,
    body: body,
    notificationDetails: notificationDetails ?? const NotificationDetails(),
    payload: payload,
  );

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
      .listen<bool>(PreferencesEnum.dynamicNotification.cachedName)
      .mapToFunction((value) => value ?? false);

  @override
  bool get isNotificationEnabled =>
      _preferencesDatasource.read<bool>(
        PreferencesEnum.dynamicNotification.cachedName,
      ) ??
      false;
}
