import Flutter
import Foundation

/// The `ni.devotion.powerbill/attest` channel: App Attest's proof over the
/// bytes Dart hands over, which is the device-key binding.
enum AppAttestBridge {
  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "ni.devotion.powerbill/attest",
      binaryMessenger: registrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "isSupported":
        result(AppAttestProver.isSupported)
      case "proof":
        guard
          let args = call.arguments as? [String: Any],
          let challenge = (args["challenge"] as? FlutterStandardTypedData)?.data
        else {
          result(FlutterError(code: "bad_args", message: "challenge missing", details: nil))
          return
        }
        AppAttestProver.proof(for: challenge) { proof in
          result(proof.map(payload))
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  private static func payload(_ proof: AppAttestProver.Proof) -> [String: Any] {
    [
      "platform": "ios",
      "key_id": proof.keyId,
      "assertion": proof.blob.base64EncodedString(),
      "is_attestation": proof.isAttestation,
    ]
  }
}
