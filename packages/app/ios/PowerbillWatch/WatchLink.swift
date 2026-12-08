import Foundation
import WatchConnectivity
import WidgetKit

/// The watch's end of the link to the phone.
///
/// The phone pushes the whole day whenever it publishes one, using
/// `updateApplicationContext`: latest state wins, it is delivered in the
/// background, and a watch that was off or out of range gets the newest one
/// when it comes back rather than a queue of stale days.
///
/// Everything arrives already translated and already rendered, exactly as it
/// does for the home-screen widget. A watch app has no more reach into the
/// phone's localisations than an extension does.
final class WatchLink: NSObject, ObservableObject, WCSessionDelegate {
    static let shared = WatchLink()

    /// The day on screen, or nil until one arrives.
    @Published private(set) var day: WatchDay?

    private override init() {
        day = WatchDay.stored()
        super.init()
    }

    /// Starts listening. Safe to call more than once.
    func start() {
        guard WCSession.isSupported() else { return }
        let session = WCSession.default
        session.delegate = self
        session.activate()
        // Whatever the phone last set, in case it was sent while this app was
        // not running. `activate` does not replay it on its own.
        adopt(session.receivedApplicationContext)
    }

    func session(
        _ session: WCSession,
        activationDidCompleteWith state: WCSessionActivationState,
        error: Error?
    ) {
        adopt(session.receivedApplicationContext)
    }

    func session(
        _ session: WCSession,
        didReceiveApplicationContext context: [String: Any]
    ) {
        adopt(context)
    }

    /// Takes the payload out of a context, if there is one in it.
    ///
    /// Anything unreadable is ignored rather than shown as an error: the watch
    /// keeps the last day it understood, which is far better than a blank face
    /// because one message arrived from a newer build than this one.
    private func adopt(_ context: [String: Any]) {
        guard
            let payload = context[WatchLink.payloadKey] as? String,
            let data = payload.data(using: .utf8),
            let decoded = try? JSONDecoder().decode(WatchDay.self, from: data)
        else { return }

        WatchDay.store(payload)
        WidgetCenter.shared.reloadAllTimelines()
        DispatchQueue.main.async { self.day = decoded }
    }

    /// The key the phone puts the payload under. Both sides must agree.
    static let payloadKey = "powerbill_tariff_day"
}
