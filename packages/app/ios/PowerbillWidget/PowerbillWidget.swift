import SwiftUI
import WidgetKit

/// The App Group the app and this extension share. Must match
/// `powerbillAppGroupId` on the Dart side and the entitlements on both
/// targets — without it this extension reads its own empty container and the
/// widget renders blank with nothing logged to say why.
private let appGroupId = "group.ni.devotion.powerbill"

/// Must match `HomeWidgetPublisher.payloadKey`.
private let payloadKey = "powerbill_tariff_day"

/// Must match `HomeWidgetPublisher.glassKey`.
///
/// A key of its own rather than a field on the payload: the payload is decoded
/// by `Codable` and one already written by an older build has no such field,
/// so folding it in would make every cached day fail to decode. It also has a
/// different lifetime — the setting changes when the user flips a switch, the
/// prices when the day does.
private let glassKey = "powerbill_glass"

/// Whether the user asked for the glass material, read fresh each timeline.
///
/// `bool(forKey:)` answers false for a key that was never written, which is the
/// right default: an install that has never opened Settings gets the solid
/// widget, exactly as before this existed.
private var glassEnabled: Bool {
    UserDefaults(suiteName: appGroupId)?.bool(forKey: glassKey) ?? false
}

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
        let stored = TariffDay.load(appGroupId: appGroupId, key: payloadKey)
        completion(entries(from: now, in: stored).first ?? .empty(at: now, saying: ""))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<PriceEntry>) -> Void) {
        Task {
            let now = Date()
            let day = await currentDay(at: now)

            // An hour when there is nothing: either the fetch failed or the
            // app has never run, and the widget has to ask again eventually
            // rather than stay blank until something opens the app.
            let reloadAt = day?.endsAt.map { max($0, now.addingTimeInterval(60)) }
                ?? now.addingTimeInterval(3600)

            completion(
                Timeline(entries: entries(from: now, in: day), policy: .after(reloadAt))
            )
        }
    }

    /// The stored day, or a freshly fetched one once the stored day runs out.
    ///
    /// The fetch happens here, in the timeline provider, because this is the
    /// only place iOS reliably gives an extension time to work. Android can
    /// wake Dart in a background isolate and reuse the real client; iOS
    /// cannot, so it does the one GET it needs and nothing more.
    private func currentDay(at now: Date) async -> TariffDay? {
        let stored = TariffDay.load(appGroupId: appGroupId, key: payloadKey)

        // Still covering now: nothing to do, and no budget to spend.
        if let stored, stored.slot(at: now) != nil { return stored }

        // Nothing stored at all means the app has never published, so there is
        // no backend address, no unit and no translated words to render with.
        guard let stored, let api = stored.api, !api.isEmpty else { return stored }

        guard let fetched = await TariffDayFetcher.fetch(baseUrl: api, day: stored)
        else { return stored }

        fetched.save(appGroupId: appGroupId, key: payloadKey)
        return fetched
    }

    private func entries(from now: Date, in day: TariffDay?) -> [PriceEntry] {
        guard let day else { return [.empty(at: now, saying: "")] }

        let upcoming = day.slots.indices.filter { day.slots[$0].endsAt > now }
        guard !upcoming.isEmpty else {
            return [.empty(at: now, saying: day.empty)]
        }

        return upcoming.map { index in
            let slot = day.slots[index]
            return PriceEntry(
                // The first entry renders now; the rest at their own start.
                date: max(slot.startsAt, now),
                label: slot.l,
                amount: slot.a,
                unit: day.unit,
                band: slot.b,
                bandLabel: day.labels[slot.b] ?? "",
                slots: day.slots,
                currentIndex: index,
                emptyLabel: day.empty,
                isEmpty: false
            )
        }
    }
}

@main
struct PowerbillWidget: Widget {
    /// Must match `HomeWidgetPublisher.iOSWidgetName`.
    let kind = "PowerbillWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: PriceProvider()) { entry in
            PowerbillWidgetView(entry: entry)
                .widgetBackground(glass: glassEnabled)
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
