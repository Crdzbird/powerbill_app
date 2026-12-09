import AppIntents
import WidgetKit

/// Flips the widget between today and tomorrow, in place.
///
/// The point of it is what does *not* happen: no app launch, no Flutter
/// engine, no network. Both days are already in the App Group container, so
/// the button writes one flag and asks WidgetKit to redraw. That is a thing a
/// web page cannot do at all, and it is on the home screen where somebody
/// actually stands at eight in the evening wondering about tonight.
///
/// iOS 17 and up. Interactive widgets do not exist before it, and this app
/// still installs on 16, where the widget is simply not tappable.
@available(iOS 17.0, *)
struct ToggleDayIntent: AppIntent {
    static var title: LocalizedStringResource = "Show the other day"

    /// Answered in place. Opening the app to turn a page over would be worse
    /// than the page.
    static var openAppWhenRun: Bool = false

    /// Kept out of Shortcuts and Siri.
    ///
    /// It is a control on a specific widget, not something anybody would ask
    /// for by voice, and an intent that does nothing visible unless a widget
    /// is on screen is noise in a Shortcuts library.
    static var isDiscoverable: Bool = false

    func perform() async throws -> some IntentResult {
        // Only where there is a second day. Toggling into nothing would leave
        // the widget on an empty day until somebody pressed it again.
        let stored = PowerbillContainer.today()
        let wanted = !PowerbillContainer.wantsTomorrow
        PowerbillContainer.setWantsTomorrow(
            wanted && stored?.upcomingTomorrow(at: Date()) != nil
        )

        WidgetCenter.shared.reloadTimelines(ofKind: "PowerbillWidget")
        return .result()
    }
}
