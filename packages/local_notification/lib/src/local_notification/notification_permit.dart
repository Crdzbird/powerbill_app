part of 'local_notification_datasource.dart';

/// The set-up and the consent the OS wants before it will deliver anything.
///
/// Both were missing. Nothing in the app had ever called `initialize`, and
/// nothing had ever asked iOS for permission, so every scheduled alert was
/// dropped on the floor without an error: `zonedSchedule` returns normally and
/// the notification simply never arrives.
final class NotificationPermit {
  NotificationPermit(this._plugin, [this._onResponse]);

  final FlutterLocalNotificationsPlugin _plugin;

  /// Handed every tap on a notification, including its action buttons.
  final void Function(NotificationResponse)? _onResponse;

  /// Whether the set-up has run for this instance.
  ///
  /// Per instance rather than per process. The app builds one of these, and
  /// `initialize` is idempotent anyway, so the narrower scope costs nothing
  /// and keeps one test from deciding what the next one sees.
  bool _prepared = false;

  /// Apple's settings for the set-up, which ask for nothing.
  ///
  /// Initialising and asking are different moments. The defaults request alert,
  /// badge and sound the instant `initialize` runs, which would put the system
  /// prompt on screen during the first launch, before there is anything on
  /// screen to explain it. [ensure] asks instead, when an alert is actually
  /// about to be booked.
  static const darwin = DarwinInitializationSettings(
    requestAlertPermission: false,
    requestBadgePermission: false,
    requestSoundPermission: false,
  );

  /// Android's, with the status bar silhouette as the default small icon.
  static const android = AndroidInitializationSettings(
    '@drawable/ic_notification',
  );

  /// Hands the plugin its platform settings, once per process.
  ///
  /// Lazily rather than at start-up: most launches never schedule anything,
  /// and this reads the timezone database, which costs more than the check.
  Future<void> prepare() async {
    if (_prepared) return;
    tz.initializeTimeZones();
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: android,
        iOS: darwin,
        macOS: darwin,
      ),
      onDidReceiveNotificationResponse: _onResponse,
    );
    _prepared = true;
  }

  /// Whether the OS will deliver what is booked, asking if it has not asked.
  ///
  /// Safe to call on every reschedule. The prompt is shown once per install;
  /// after that the platform answers from what it already recorded, so this
  /// costs a channel round trip and interrupts nobody.
  Future<bool> ensure() async {
    await prepare();
    final apple =
        _plugin
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >()
            ?.requestPermissions(alert: true, badge: true, sound: true) ??
        _plugin
            .resolvePlatformSpecificImplementation<
              MacOSFlutterLocalNotificationsPlugin
            >()
            ?.requestPermissions(alert: true, badge: true, sound: true);
    if (apple != null) return await apple ?? false;
    // True where there is nothing to ask: the desktops, and Android before 13,
    // which grants notifications at install time.
    return await _plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >()
            ?.requestNotificationsPermission() ??
        true;
  }
}
