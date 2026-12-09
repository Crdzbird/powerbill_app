import UIKit
import Flutter
import UserNotifications

/// The application delegate, under the UIScene life cycle.
///
/// Scenes are what iOS is moving to, and an app that has not adopted them will
/// stop launching on a coming release. Adopting them splits the old delegate in
/// two: the application is still what launches, but the window and everything
/// that happens to it now belongs to a scene, which is why `Info.plist` names
/// `FlutterSceneDelegate`.
///
/// Flutter's own automatic migration does not apply here. It only runs on a
/// delegate it recognises as untouched, and this one registers the App Attest
/// bridge, so the migration was done by hand against the same guide.
///
/// ## Why registration moved
///
/// Plugins used to be registered against `self` in
/// `didFinishLaunchingWithOptions`. Under scenes the implicit engine does not
/// exist by then: it is created when the scene connects and the storyboard's
/// `FlutterViewController` comes up, so registering at launch would be
/// registering against an engine that is not there yet.
/// `didInitializeImplicitFlutterEngine` is the callback that says it now is,
/// and it hands over the registry to use.
///
/// ## Notifications
///
/// Two things have to happen before launch finishes, because a tap on an alert
/// can be what launched the app. This delegate becomes the notification
/// center's delegate, and `FlutterAppDelegate` forwards what it receives to
/// every plugin that registered as an application delegate. That is the
/// arrangement both `firebase_messaging` and `flutter_local_notifications`
/// expect: the former sees a delegate that already forwards and leaves it in
/// place, and each answers only for its own notifications, so foreground
/// presentation and taps reach Dart for pushes and local alerts alike. The
/// alert categories are registered here too; see `AlertCategories`.
@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let center = UNUserNotificationCenter.current()
    center.delegate = self
    AlertCategories.register(on: center)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  /// Called once the implicit engine exists. Anything needing a messenger hangs
  /// off the bridge now rather than off the delegate.
  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "AppAttestBridge") {
      AppAttestBridge.register(with: registrar)
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "DeviceKeyBridge") {
      DeviceKeyBridge.register(with: registrar)
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "LiveActivityBridge") {
      LiveActivityBridge.register(with: registrar)
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "WatchBridge") {
      WatchBridge.register(with: registrar)
    }
  }
}
