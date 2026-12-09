import SwiftUI
import WidgetKit

/// The price on the watch face.
///
/// The whole point of the watch app, really. A complication is read without
/// deciding to read it, which is exactly right for a number that changes every
/// hour and that somebody only needs to act on for about ten minutes a day.
///
/// It renders in its own process, minutes or hours after anything of ours ran,
/// so it reads the day out of storage rather than asking the phone. That is
/// why `WatchLink` stores every payload it accepts.
///
/// Lives in its own extension target, which is how watchOS ships
/// complications. `WatchDay.swift` is compiled into both it and the watch app,
/// the same way `CheapestWindowAttributes.swift` is shared on the phone.
@main
struct PowerbillComplicationBundle: WidgetBundle {
    var body: some Widget {
        PowerbillComplication()
    }
}

struct PowerbillComplication: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(
            kind: "PowerbillComplication",
            provider: ComplicationProvider()
        ) { entry in
            ComplicationView(entry: entry)
                .containerBackground(.clear, for: .widget)
        }
        .configurationDisplayName("Electricity price")
        .description("What power costs this hour.")
        .supportedFamilies([
            .accessoryCircular,
            .accessoryRectangular,
            .accessoryInline,
        ])
    }
}

/// One hour of the stored day.
struct ComplicationEntry: TimelineEntry {
    let date: Date
    let amount: String
    let unit: String
    let band: String
    let label: String
    let isEmpty: Bool
}

/// Builds one entry per remaining hour of the stored day.
///
/// The same shape as the phone's home-screen widget: the system renders each
/// entry at its own date with nothing of ours running, so the price turns over
/// on the hour whether or not the watch app is alive.
struct ComplicationProvider: TimelineProvider {
    func placeholder(in context: Context) -> ComplicationEntry {
        ComplicationEntry(
            date: Date(), amount: "0.08910", unit: "€/kWh",
            band: "cheap", label: "03-04h", isEmpty: false
        )
    }

    func getSnapshot(
        in context: Context,
        completion: @escaping (ComplicationEntry) -> Void
    ) {
        completion(entries(from: Date()).first ?? placeholder(in: context))
    }

    func getTimeline(
        in context: Context,
        completion: @escaping (Timeline<ComplicationEntry>) -> Void
    ) {
        let now = Date()
        let built = entries(from: now)
        // An hour when there is nothing: the phone has not sent a day yet, and
        // the face has to ask again rather than stay empty forever.
        let reloadAt = dayEnd(of: built, after: now) ?? now.addingTimeInterval(3600)
        completion(Timeline(entries: built, policy: .after(reloadAt)))
    }

    /// When the day in `built` runs out: the date of its closing empty
    /// entry, or nil when it holds nothing still ahead of `now`.
    private func dayEnd(of built: [ComplicationEntry], after now: Date) -> Date? {
        guard let last = built.last, last.isEmpty, last.date > now else {
            return nil
        }
        return last.date
    }

    /// Nothing to show, from `date` on.
    private func emptyEntry(at date: Date) -> ComplicationEntry {
        ComplicationEntry(
            date: date, amount: "", unit: "", band: "",
            label: "", isEmpty: true
        )
    }

    private func entries(from now: Date) -> [ComplicationEntry] {
        guard let day = WatchDay.stored() else {
            return [emptyEntry(at: now)]
        }

        let upcoming = day.slots.filter { $0.endsAt > now }
        guard !upcoming.isEmpty else {
            return [emptyEntry(at: now)]
        }

        let prices = upcoming.map { slot in
            ComplicationEntry(
                date: max(slot.startsAt, now),
                amount: day.amount(of: slot),
                unit: day.unit,
                band: slot.b,
                label: slot.l,
                isEmpty: false
            )
        }
        guard let end = upcoming.map(\.endsAt).max() else { return prices }
        return prices + [emptyEntry(at: end)]
    }
}
