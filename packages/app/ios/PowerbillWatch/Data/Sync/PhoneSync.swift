import Foundation
import WatchConnectivity

/// The watch's end of the link, and the only thing that writes to the store.
///
/// ## Two channels, for two different jobs
///
/// `updateApplicationContext` carries today. Latest state wins, it is
/// delivered in the background, and a watch that was off or out of range gets
/// the newest day when it comes back rather than a queue of stale ones. That
/// is exactly right for "what is the price now" and exactly wrong for history,
/// because each new day overwrites the last before the watch may have seen it.
///
/// `transferUserInfo` carries the days behind it. It is a queue: every payload
/// is delivered, in order, in the background, and it survives the app being
/// asleep. That is what history needs and what today does not.
///
/// ## Why nothing here decodes on the main actor
///
/// WatchConnectivity calls its delegate on its own queue. The work is a JSON
/// decode and a SQLite write, both of which belong off the main actor, so each
/// callback hands straight to a `Task` and returns.
final class PhoneSync: NSObject, WCSessionDelegate {
    static let shared = PhoneSync()

    private let store: PowerbillRepository

    /// Told after every payload that reached the database, so a view can
    /// reload without polling. Called on the main actor.
    @MainActor var onStored: ((String) -> Void)?

    init(store: PowerbillRepository = PowerbillStore()) {
        self.store = store
        super.init()
    }

    /// Starts listening. Safe to call more than once.
    func start() {
        guard WCSession.isSupported() else { return }
        let session = WCSession.default
        session.delegate = self
        session.activate()
        // Whatever the phone last set, in case it was sent while this app was
        // not running: `activate` does not replay it on its own.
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

    func session(_ session: WCSession, didReceiveUserInfo userInfo: [String: Any]) {
        adopt(userInfo)
    }

    /// Stores the payload in a context, if there is one it understands.
    ///
    /// Anything unreadable is ignored rather than surfaced: the watch keeps
    /// the days it already has, which is far better than an error because one
    /// message arrived from a newer build than this one.
    private func adopt(_ context: [String: Any]) {
        guard
            let payload = context[PhoneSync.payloadKey] as? String,
            let envelope = SyncEnvelope.decode(payload),
            let intervals = envelope.intervals()
        else { return }

        // `onStored` is read inside the hop, not captured outside it: it is
        // main-actor isolated and this delegate callback is not, so reaching
        // for it here is the thing Swift 6 refuses.
        Task { [weak self, store] in
            try? await store.replace(intervals)
            await MainActor.run { self?.onStored?(envelope.day) }
        }
    }

    /// The key the phone puts the payload under. Both sides must agree.
    static let payloadKey = "powerbill_day_rows"
}
