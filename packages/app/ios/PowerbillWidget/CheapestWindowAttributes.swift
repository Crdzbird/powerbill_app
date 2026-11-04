import ActivityKit
import Foundation

/// What the cheapest-window Live Activity shows.
///
/// Compiled into both the app and the widget extension, which is the whole
/// contract: the app starts and updates the activity, the extension draws it,
/// and ActivityKit matches the two by this type. A copy in each target would
/// be two types with one name, and the activity would simply never appear.
///
/// Every string here arrives already translated. The extension renders in its
/// own process with no reach into the app's localisations, exactly as the
/// home-screen widget does.
@available(iOS 16.2, *)
struct CheapestWindowAttributes: ActivityAttributes {
    /// What the window is called, e.g. "Cheapest stretch".
    let title: String

    /// What it was worked out for, e.g. "Washing machine". Whatever the
    /// appliance selector was showing, including a name somebody typed.
    let appliance: String

    /// The unit shown beside the price.
    let unit: String

    /// The parts that move while the activity is on screen.
    struct ContentState: Codable, Hashable {
        /// When the window opens, and when it closes.
        ///
        /// Both are sent so the countdown can run without the app: iOS renders
        /// `Text(timerInterval:)` itself, with nothing of ours executing, and
        /// keeps counting while the phone is locked and the app is dead.
        let startsAt: Date
        let endsAt: Date

        /// The window's average price, exact, as the string the API sent.
        let price: String

        /// What to say before it opens, and after. Two sentences rather than
        /// one with a placeholder: an extension cannot pluralise or reorder a
        /// sentence in seventeen languages, and the app can.
        let waiting: String
        let running: String
    }
}
