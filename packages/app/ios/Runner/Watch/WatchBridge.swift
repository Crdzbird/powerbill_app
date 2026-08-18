import Flutter
import Foundation
import WatchConnectivity

/// The phone's end of the link to the watch.
///
/// The watch is a separate installation on separate hardware, so it cannot
/// read the App Group the home-screen widget reads. The day has to be sent,
/// and this is what sends it.
///
/// `updateApplicationContext` rather than a message: latest state wins, it is
/// delivered in the background, and a watch that was off or out of range gets
/// the newest day when it comes back rather than a queue of stale ones.
///
/// `WCSession` requires a delegate and calls it on its own queue. Nothing here
/// has to do anything with those callbacks except exist, because the phone
/// only ever writes.
final class WatchBridge: NSObject, WCSessionDelegate {
    static let shared = WatchBridge()

    func session(
        _ session: WCSession,
        activationDidCompleteWith state: WCSessionActivationState,
        error: Error?
    ) {}

    func sessionDidBecomeInactive(_ session: WCSession) {}

    /// Reactivated at once, or the link stays dead after somebody pairs a
    /// different watch.
    func sessionDidDeactivate(_ session: WCSession) {
        WCSession.default.activate()
    }

    static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "ni.devotion.powerbill/watch",
            binaryMessenger: registrar.messenger()
        )
        channel.setMethodCallHandler { call, result in
            switch call.method {
            case "isSupported":
                result(WCSession.isSupported())
            case "publish":
                result(publish(call.arguments))
            default:
                result(FlutterMethodNotImplemented)
            }
        }

        guard WCSession.isSupported() else { return }
        WCSession.default.delegate = shared
        WCSession.default.activate()
    }

    /// Hands the payload to the watch, or says it could not.
    ///
    /// False rather than an error on every ordinary refusal: no watch paired,
    /// the app not installed on it, the session not activated yet. None of
    /// those are worth a message on the phone, and the price screen must not
    /// care whether somebody owns a watch.
    private static func publish(_ arguments: Any?) -> Bool {
        guard
            WCSession.isSupported(),
            let args = arguments as? [String: Any],
            let payload = args["payload"] as? String,
            !payload.isEmpty
        else { return false }

        let session = WCSession.default
        guard session.activationState == .activated else { return false }

        do {
            try session.updateApplicationContext(["powerbill_tariff_day": payload])
            return true
        } catch {
            return false
        }
    }
}
