import UIKit
import Flutter
// import workmanager

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    if let registrar = self.registrar(forPlugin: "AppAttestBridge") {
      AppAttestBridge.register(with: registrar)
    }
    // Register a periodic task with 20 minutes frequency. The frequency is in seconds.
// WorkmanagerPlugin.registerPeriodicTask(withIdentifier: "ni.devotion.powerbillManager.periodic1HourTask", frequency: NSNumber(value: 20 * 60))
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
