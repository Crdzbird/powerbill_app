import SwiftUI

/// What power costs now, and when it is next cheap.
struct WatchPriceView: View {
    let day: WatchDay?

    var body: some View {
        let now = Date()
        let current = day?.slot(at: now)

        VStack(alignment: .leading, spacing: 6) {
            if let day, let current {
                header(day: day, slot: current)
                Text("\(current.a) \(day.unit)")
                    .font(.title3.monospacedDigit().weight(.bold))
                    .minimumScaleFactor(0.6)
                    .lineLimit(1)
                Divider()
                next(day: day, now: now)
            } else {
                // The phone's own words for having nothing, or a plain
                // fallback when even those have never arrived.
                Text(day?.empty ?? "No prices yet")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 4)
    }

    /// The hour on screen and what kind of price it is.
    private func header(day: WatchDay, slot: WatchDay.Slot) -> some View {
        HStack(spacing: 4) {
            Text(slot.l)
                .font(.caption2)
                .foregroundStyle(.secondary)
            Spacer(minLength: 2)
            Text(day.labels[slot.b] ?? "")
                .font(.caption2.weight(.semibold))
                .foregroundStyle(WatchBands.colour(slot.b))
                .lineLimit(1)
        }
    }

    /// The cheapest stretch still ahead, which is the reason to look.
    @ViewBuilder
    private func next(day: WatchDay, now: Date) -> some View {
        if let cheapest = day.cheapestSlot(after: now) {
            VStack(alignment: .leading, spacing: 1) {
                Text(day.cheapest ?? "Cheapest today")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                Text("\(cheapest.l)  ·  \(cheapest.a) \(day.unit)")
                    .font(.caption.monospacedDigit())
                    .minimumScaleFactor(0.7)
                    .lineLimit(1)
            }
        }
    }
}

/// The band colours, matching the phone's.
enum WatchBands {
    static func colour(_ band: String) -> Color {
        switch band {
        case "cheap": return .green
        case "average": return .yellow
        case "above": return .orange
        case "top": return .red
        default: return .primary
        }
    }
}
