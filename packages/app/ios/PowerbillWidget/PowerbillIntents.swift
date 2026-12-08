import AppIntents
import Foundation

/// "When is electricity cheapest today?", answered without opening the app.
///
/// Everything it needs is already in the shared container, published by the
/// app for the home-screen widget. So this costs one read: no network, no
/// Flutter engine, no launch. That is the point. Answering in Spotlight, on
/// the lock screen and from a Shortcut is a thing a web page cannot do at all.
///
/// The words come from the payload rather than from here, because an
/// extension has no access to the app's localisations and this app is read in
/// seventeen languages.
@available(iOS 16.0, *)
struct CheapestHourIntent: AppIntent {
    static var title: LocalizedStringResource = "Cheapest hour today"

    static var description = IntentDescription(
        "Says which stretch of today is cheapest, from prices already here."
    )

    /// Answered in place. Opening the app to say one sentence would be worse
    /// than the web page this is meant to beat.
    static var openAppWhenRun: Bool = false

    func perform() async throws -> some IntentResult & ProvidesDialog {
        guard
            let day = PowerbillContainer.today(),
            let slot = day.cheapestSlot(after: Date())
        else {
            return .result(dialog: IntentDialog(stringLiteral: Self.nothing))
        }

        let label = day.cheapest ?? "Cheapest today"
        let answer = "\(label): \(slot.l), \(day.amount(of: slot)) \(day.unit)"
        return .result(dialog: IntentDialog(stringLiteral: answer))
    }

    /// Said when there is no day stored, or when the stored one is spent.
    ///
    /// English only, and deliberately: the translated version of this lives in
    /// the payload, and if there is no payload there is no translation either.
    /// A sentence in the wrong language beats no answer at all.
    private static let nothing = "No prices for today yet. Open PowerBill."
}

/// The phrase that needs no setting up.
///
/// Without this the intent is only reachable by building a Shortcut by hand,
/// which almost nobody does. With it, the question works the first time it is
/// asked. Every phrase has to name the app, which is Apple's rule and also
/// what stops "when is electricity cheapest" being a fight between apps.
@available(iOS 16.0, *)
struct PowerbillShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: CheapestHourIntent(),
            phrases: [
                "When is electricity cheapest in \(.applicationName)",
                "Cheapest hour in \(.applicationName)",
                "\(.applicationName) cheapest hour",
            ],
            shortTitle: "Cheapest hour",
            systemImageName: "bolt.fill"
        )
        AppShortcut(
            intent: IsCheapNowIntent(),
            phrases: [
                "Is electricity cheap now in \(.applicationName)",
                "\(.applicationName) is it cheap now",
            ],
            shortTitle: "Cheap right now",
            systemImageName: "bolt.badge.clock"
        )
    }
}
