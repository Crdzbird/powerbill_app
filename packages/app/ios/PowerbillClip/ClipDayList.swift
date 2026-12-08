import SwiftUI

/// The price now, the cheapest still to come and the rest of today.
struct ClipDayList: View {
    let day: ClipDay
    let now: Date
    let refresh: () async -> Void
    let getApp: () -> Void

    var body: some View {
        List {
            if let current = day.current(at: now) {
                Section {
                    ClipPriceCard(title: "Now", hour: current, prominent: true)
                }
            }
            if let cheapest = day.cheapest(after: now) {
                Section {
                    ClipPriceCard(title: "Cheapest still to come", hour: cheapest, prominent: false)
                }
            }
            Section("Rest of today") {
                ForEach(day.ahead(of: now)) { hour in
                    ClipHourRow(hour: hour)
                }
            }
            Section {
                Button(action: getApp) {
                    Label("Get the full app", systemImage: "arrow.down.app")
                }
            } footer: {
                Text("Alerts, the best hours for the washer and the car, history and a widget.")
            }
        }
        .refreshable { await refresh() }
    }
}
