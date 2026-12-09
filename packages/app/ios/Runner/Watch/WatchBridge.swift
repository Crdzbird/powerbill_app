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
/// `WCSession` requires a delegate and calls it on its own queue. The phone
/// only ever writes, so the one callback that does anything is activation:
/// a day published before the session was ready is sent from there.
final class WatchBridge: NSObject, WCSessionDelegate {
    static let shared = WatchBridge()

    private let lock = NSLock()
    private var lastPayload: String?

    /// Sends the last published day once the session is usable, which covers
    /// a day published during launch and a newly paired watch.
    func session(
        _ session: WCSession,
        activationDidCompleteWith state: WCSessionActivationState,
        error: Error?
    ) {
        guard state == .activated, let payload = remembered() else { return }
        Self.send(payload, over: session)
    }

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
    ///
    /// The payload is kept either way, so a session that finishes activating
    /// afterwards still delivers the latest day.
    private static func publish(_ arguments: Any?) -> Bool {
        guard
            WCSession.isSupported(),
            let args = arguments as? [String: Any],
            let payload = args["payload"] as? String,
            !payload.isEmpty
        else { return false }

        shared.remember(payload)
        let session = WCSession.default
        guard session.activationState == .activated else { return false }
        return send(payload, over: session)
    }

    @discardableResult
    private static func send(_ payload: String, over session: WCSession) -> Bool {
        do {
            try session.updateApplicationContext(["powerbill_tariff_day": payload])
            return true
        } catch {
            return false
        }
    }

    private func remember(_ payload: String) {
        lock.lock()
        defer { lock.unlock() }
        lastPayload = payload
    }

    private func remembered() -> String? {
        lock.lock()
        defer { lock.unlock() }
        return lastPayload
    }
}
