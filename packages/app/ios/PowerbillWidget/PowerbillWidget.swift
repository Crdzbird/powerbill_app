import SwiftUI
import WidgetKit


struct PriceEntry: TimelineEntry {
    let date: Date
    let label: String
    let amount: String
    let unit: String
    let band: String
    /// The band's name in the user's language, translated by the app.
    let bandLabel: String
    /// The whole day, so the chart can show where this hour sits in it.
    let slots: [TariffDay.Slot]
    /// Which of [slots] this entry is showing.
    let currentIndex: Int?
    let emptyLabel: String
    let isEmpty: Bool
    /// Whether a second day exists to flip to, and whether it is the one being
    /// shown. Both come from the payload rather than from a clock: the button
    /// must not offer a day that was never published.
    var hasTomorrow: Bool = false
    var showingTomorrow: Bool = false
    /// The day being drawn, e.g. "2026-08-19", for the button's label.
    var dayLabel: String = ""

    static func empty(at date: Date, saying message: String) -> PriceEntry {
        PriceEntry(
            date: date, label: "", amount: "—", unit: "", band: "average",
            bandLabel: "", slots: [], currentIndex: nil,
            emptyLabel: message.isEmpty ? "No prices yet" : message,
            isEmpty: true
        )
    }
}

/// Builds one entry per remaining interval of the day.
///
/// This is why the whole day is published rather than the current hour: the
/// system renders each entry at its own date with no code running, so the
/// price turns over on the hour whether or not the app is alive. The timeline
/// reloads when the day ends — the publisher's midnight, read from the data.
struct PriceProvider: TimelineProvider {
    func placeholder(in context: Context) -> PriceEntry {
        PriceEntry(
            date: Date(), label: "03-04h", amount: "0.0891", unit: "€/kWh",
            band: "cheap", bandLabel: "Low",
            slots: (0..<24).map { hour in
                TariffDay.Slot(
                    s: 0, e: 0, l: "", a: "", b: hour < 8 ? "cheap" : "above",
                    h: hour < 8 ? 20 + hour * 3 : 90 - abs(14 - hour) * 5
                )
            },
            currentIndex: 3, emptyLabel: "", isEmpty: false
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (PriceEntry) -> Void) {
        // Snapshots render the gallery preview and must be quick, so this
        // shows what is stored rather than going to the network.
        let now = Date()
        let stored = PowerbillContainer.today()
        completion(entries(from: now, in: stored).first ?? .empty(at: now, saying: ""))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<PriceEntry>) -> Void) {
        Task {
            let now = Date()
            if let tomorrow = PowerbillContainer.tomorrowToShow(at: now) {
                completion(
                    Timeline(
                        entries: [tomorrowEntry(at: now, in: tomorrow)],
                        policy: .after(tomorrow.startsAt ?? now.addingTimeInterval(3600))
                    )
                )
                return
            }

            let day = await currentDay(at: now)

            completion(
                Timeline(
                    entries: entries(from: now, in: day),
                    policy: .after(reloadDate(after: now, for: day))
                )
            )
        }
    }

    /// How long to wait before trying again once the stored day is over and
    /// fetching a new one failed.
    static let retryAfterEndedDay: TimeInterval = 15 * 60

    /// When the timeline should be rebuilt.
    ///
    /// At the end of a day that is still running. Once the day is over the
    /// fetch has already failed, so the next try waits a quarter of an hour
    /// rather than spending the extension's budget every minute. An hour
    /// when there is nothing at all: the app has never run, and the widget
    /// has to ask again eventually rather than stay blank until it does.
    private func reloadDate(after now: Date, for day: TariffDay?) -> Date {
        guard let day else { return now.addingTimeInterval(3600) }
        guard let endsAt = day.endsAt, endsAt > now else {
            return now.addingTimeInterval(Self.retryAfterEndedDay)
        }
        return endsAt
    }

    /// The stored day, or a freshly fetched one once the stored day runs out.
    ///
    /// The fetch happens here, in the timeline provider, because this is the
    /// only place iOS reliably gives an extension time to work. Android can
    /// wake Dart in a background isolate and reuse the real client; iOS
    /// cannot, so it does the one GET it needs and nothing more.
    ///
    /// Past midnight with nothing republished, yesterday's tomorrow already
    /// covers now. It is used as it is, which needs no network and keeps the
    /// prices on screen when the phone is offline.
    private func currentDay(at now: Date) async -> TariffDay? {
        let stored = PowerbillContainer.today()

        // Still covering now: nothing to do, and no budget to spend.
        if let stored, stored.slot(at: now) != nil { return stored }
        if let rolled = stored?.rolledOver(at: now) { return rolled }

        // Nothing stored at all means the app has never published, so there is
        // no backend address, no unit and no translated words to render with.
        guard let stored, let api = stored.api, !api.isEmpty else { return stored }

        guard let fetched = await TariffDayFetcher.fetch(baseUrl: api, day: stored)
        else { return stored }

        fetched.save(
            appGroupId: PowerbillContainer.appGroupId,
            key: PowerbillContainer.payloadKey
        )
        return fetched
    }

    /// One entry per remaining slot of today.
    private func entries(from now: Date, in day: TariffDay?) -> [PriceEntry] {
        guard let day else { return [.empty(at: now, saying: "")] }

        let hasTomorrow = day.upcomingTomorrow(at: now) != nil
        let upcoming = day.slots.indices.filter { day.slots[$0].endsAt > now }
        guard !upcoming.isEmpty else {
            return [.empty(at: now, saying: day.empty)]
        }

        let prices = upcoming.map { index in
            // The first entry renders now; the rest at their own start.
            entry(
                at: max(day.slots[index].startsAt, now), slot: index, of: day,
                hasTomorrow: hasTomorrow, showingTomorrow: false
            )
        }
        return prices + closing(day, after: now)
    }

    /// The empty entry that takes over when the last slot ends.
    ///
    /// The timeline reloads at that moment too, but a reload is only ever
    /// a request: until it runs, this keeps the last price of the day from
    /// standing in for one that no longer applies.
    private func closing(_ day: TariffDay, after now: Date) -> [PriceEntry] {
        guard let endsAt = day.endsAt, endsAt > now else { return [] }
        return [.empty(at: endsAt, saying: day.empty)]
    }

    /// Tomorrow, drawn whole in one entry that holds until it starts.
    ///
    /// Every hour of it is still ahead, and dropping the ones before this
    /// moment would leave it half a day. The timeline ends when tomorrow
    /// begins, which is when the request for it stops making sense.
    private func tomorrowEntry(at now: Date, in tomorrow: TariffDay) -> PriceEntry {
        guard let first = tomorrow.slots.indices.first else {
            return .empty(at: now, saying: tomorrow.empty)
        }
        return entry(
            at: now, slot: first, of: tomorrow,
            hasTomorrow: true, showingTomorrow: true
        )
    }

    private func entry(
        at date: Date,
        slot index: Int,
        of day: TariffDay,
        hasTomorrow: Bool,
        showingTomorrow: Bool
    ) -> PriceEntry {
        let slot = day.slots[index]
        return PriceEntry(
            date: date,
            label: slot.l,
            amount: day.amount(of: slot),
            unit: day.unit,
            band: slot.b,
            bandLabel: day.labels[slot.b] ?? "",
            slots: day.slots,
            currentIndex: index,
            emptyLabel: day.empty,
            isEmpty: false,
            hasTomorrow: hasTomorrow,
            showingTomorrow: showingTomorrow,
            dayLabel: day.day
        )
    }
}

/// Everything this extension offers.
///
/// A bundle rather than a single `@main` widget, because the extension now
/// draws two unrelated things: the home-screen timeline, and the Live Activity
/// counting down to the cheapest window. The activity is behind an
/// availability check rather than a raised deployment target, so the widget
/// still installs on iOS 16.0 and 16.1.
@main
struct PowerbillWidgets: WidgetBundle {
    var body: some Widget {
        PowerbillWidget()
        if #available(iOS 16.2, *) {
            CheapestWindowActivity()
        }
    }
}

struct PowerbillWidget: Widget {
    /// Must match `HomeWidgetPublisher.iOSWidgetName`.
    let kind = "PowerbillWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: PriceProvider()) { entry in
            PowerbillWidgetView(entry: entry).widgetBackground()
        }
        .configurationDisplayName("Electricity price")
        .description("What power costs this hour, and how that compares to the rest of the day.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryRectangular])
    }
}

/// Picks the layout for the family the system asked for.
struct PowerbillWidgetView: View {
    @Environment(\.widgetFamily) private var family
    let entry: PriceEntry

    var body: some View {
        switch family {
        case .accessoryRectangular:
            PriceAccessoryView(entry: entry)
        default:
            PriceEntryView(entry: entry)
        }
    }
}
