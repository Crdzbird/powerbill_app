import Flutter
import Foundation

/// The `ni.devotion.powerbill/device_key` channel over the Secure Enclave key.
///
/// Secure Enclave work runs off the main thread, one call at a time, and
/// answers on the main thread.
enum DeviceKeyBridge {
  private static let queue = DispatchQueue(label: "ni.devotion.powerbill.device-key")

  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "ni.devotion.powerbill/device_key",
      binaryMessenger: registrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      guard ["current", "create", "commit", "sign"].contains(call.method) else {
        return result(FlutterMethodNotImplemented)
      }
      let args = call.arguments as? [String: Any]
      queue.async {
        let answer = answer(call.method, args)
        DispatchQueue.main.async { result(answer) }
      }
    }
  }

  private static func answer(_ method: String, _ args: [String: Any]?) -> Any? {
    switch method {
    case "current":
      guard let key = DeviceKey.current() else { return nil }
      var map: [String: Any] = ["public_key": FlutterStandardTypedData(bytes: key.publicKey)]
      if let expires = key.expiresAt { map["expires_at"] = expires }
      return map
    case "create":
      return DeviceKey.create().map {
        ["public_key": FlutterStandardTypedData(bytes: $0), "attestation_chain": [Any]()]
      }
    case "commit":
      guard let expires = (args?["expires_at"] as? NSNumber)?.int64Value else { return false }
      return DeviceKey.commit(expiresAt: expires)
    default:
      guard let message = (args?["message"] as? FlutterStandardTypedData)?.data else { return nil }
      return DeviceKey.sign(message).map { FlutterStandardTypedData(bytes: $0) }
    }
  }
}
