import SwiftUI
import WidgetKit

/// The App Group both the app and this extension are members of. Must match
/// `HomeWidgetPublisher.iOSAppGroupId` on the Dart side, and must be enabled
/// as a capability on *both* targets — without it this extension reads its
/// own empty container and the widget stays blank with nothing logged.
private let appGroupId = "group.ni.devotion.powerbill"

/// Must match `HomeWidgetPublisher.payloadKey`.
private let payloadKey = "powerbill_tariff_day"

struct PriceEntry: TimelineEntry {
    let date: Date
    let label: String
    let amount: String
    let unit: String
    let band: String
    /// True when there is no published day covering this moment.
    let isEmpty: Bool

    static func empty(at date: Date) -> PriceEntry {
        PriceEntry(
            date: date, label: "", amount: "—", unit: "",
            band: "average", isEmpty: true
        )
    }
}

/// Builds one entry per remaining slot of the day.
///
/// This is why the whole day is published rather than the current hour: the
/// system renders each entry at its own date with no code running, so the
/// price turns over on the hour whether or not the app is alive. The timeline
/// is asked to reload when the day ends, which is what "refresh at midnight"
/// means here — the publisher's midnight, read from the data, not the
/// device's.
struct PriceProvider: TimelineProvider {
    func placeholder(in context: Context) -> PriceEntry {
        PriceEntry(
            date: Date(), label: "12-13h", amount: "0.12",
            unit: "€/kWh", band: "cheap", isEmpty: false
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (PriceEntry) -> Void) {
        completion(entries(from: Date()).first ?? .empty(at: Date()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<PriceEntry>) -> Void) {
        let now = Date()
        let day = TariffDay.load(appGroupId: appGroupId, key: payloadKey)
        let timeline = entries(from: now)

        // Retry in an hour when there is nothing to show: the extension cannot
        // fetch, so it waits for the app to publish a new day. Never asking
        // again would leave the widget blank until something else opened the
        // app.
        let reloadAt = day?.endsAt.map { max($0, now.addingTimeInterval(60)) }
            ?? now.addingTimeInterval(3600)

        completion(Timeline(entries: timeline, policy: .after(reloadAt)))
    }

    private func entries(from now: Date) -> [PriceEntry] {
        guard let day = TariffDay.load(appGroupId: appGroupId, key: payloadKey)
        else { return [.empty(at: now)] }

        let upcoming = day.slots.filter { $0.endsAt > now }
        guard !upcoming.isEmpty else { return [.empty(at: now)] }

        return upcoming.map { slot in
            PriceEntry(
                // The first entry renders now; the rest at their own start.
                date: max(slot.startsAt, now),
                label: slot.l,
                amount: slot.a,
                unit: day.unit,
                band: slot.b,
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
            PriceView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Electricity price")
        .description("The price for the hour you are in, and how it compares to the rest of the day.")
        .supportedFamilies([.systemSmall, .accessoryRectangular])
    }
}
