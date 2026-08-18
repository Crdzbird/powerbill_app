import UIKit
import Flutter
// import workmanager

/// The application delegate, under the UIScene life cycle.
///
/// Scenes are what iOS is moving to, and an app that has not adopted them will
/// stop launching on a coming release — the build has been warning about it for
/// a while. Adopting them splits the old delegate in two: the *application* is
/// still what launches, but the window and everything that happens to it now
/// belongs to a scene, which is why `Info.plist` names `FlutterSceneDelegate`.
///
/// Flutter's own automatic migration does not apply here. It only runs on a
/// delegate it recognises as untouched, and this one registers the App Attest
/// bridge, so the migration was done by hand against the same guide.
///
/// ## Why registration moved
///
/// Plugins used to be registered against `self` in
/// `didFinishLaunchingWithOptions`. Under scenes the implicit engine does not
/// exist by then — it is created when the scene connects and the storyboard's
/// `FlutterViewController` comes up — so registering at launch would be
/// registering against an engine that is not there yet.
/// `didInitializeImplicitFlutterEngine` is the callback that says it now is,
/// and it hands over the registry to use.
///
/// Anything that genuinely has to be configured *before* launch finishes stays
/// in `didFinishLaunchingWithOptions`. Nothing here does: OneSignal takes its
/// notification delegate when Dart initialises it, which has always been after
/// launch, so the move changes nothing about when that happens.
@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Register a periodic task with 20 minutes frequency. The frequency is in seconds.
// WorkmanagerPlugin.registerPeriodicTask(withIdentifier: "ni.devotion.powerbillManager.periodic1HourTask", frequency: NSNumber(value: 20 * 60))
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  /// Called once the implicit engine exists. Anything needing a messenger hangs
  /// off the bridge now rather than off the delegate.
  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "AppAttestBridge") {
      AppAttestBridge.register(with: registrar)
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "LiveActivityBridge") {
      LiveActivityBridge.register(with: registrar)
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "WatchBridge") {
      WatchBridge.register(with: registrar)
    }
  }
}
