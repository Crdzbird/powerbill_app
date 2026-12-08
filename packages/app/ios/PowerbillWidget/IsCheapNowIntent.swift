import AppIntents
import Foundation

/// "Is electricity cheap right now?", answered as a yes or a no.
///
/// A boolean rather than a sentence, because this one is not meant to be read.
/// It is meant to sit in the `If` block of a Shortcuts automation: every hour,
/// ask PowerBill, and if the answer is yes turn the HomeKit plug on. That
/// gives the app a place in somebody's house without this app knowing anything
/// about their house, and it is a thing a web page cannot do at all.
///
/// "Cheap" is the app's own band, worked out against the spread of that day
/// rather than against a number written down here. A price is only cheap
/// relative to the day it sits in, and 0.12 is a good hour in one week and a
/// bad one in another.
@available(iOS 16.0, *)
struct IsCheapNowIntent: AppIntent {
    static var title: LocalizedStringResource = "Is electricity cheap now"

    static var description = IntentDescription(
        "Answers yes when this hour is in the cheapest band of today."
    )

    /// Answered in place. An automation that launched an app every hour would
    /// be an automation somebody deletes.
    static var openAppWhenRun: Bool = false

    func perform() async throws -> some IntentResult & ReturnsValue<Bool>
        & ProvidesDialog
    {
        guard
            let day = PowerbillContainer.showing(),
            let slot = day.slot(at: Date())
        else {
            // No, rather than an error. This runs on a timer, and an
            // automation that errors every hour while the phone is offline is
            // one somebody turns off. No is also the safe answer: it leaves
            // the plug alone.
            return .result(value: false, dialog: IntentDialog(stringLiteral: Self.nothing))
        }

        let isCheap = slot.b == "cheap"
        let band = day.labels[slot.b] ?? slot.b
        let answer = "\(slot.l): \(day.amount(of: slot)) \(day.unit) · \(band)"
        return .result(value: isCheap, dialog: IntentDialog(stringLiteral: answer))
    }

    /// Said when there is no day stored, in English only and deliberately: the
    /// translated words live in the payload, and if there is no payload there
    /// is no translation either.
    private static let nothing = "No prices for today yet. Open PowerBill."
}
