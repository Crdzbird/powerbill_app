import SwiftUI

/// One interval, large: what it costs with tax, when, and its band.
struct ClipPriceCard: View {
    let title: LocalizedStringKey
    let hour: ClipHour
    let prominent: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(title)
                Spacer()
                Text(hour.label)
                    .monospacedDigit()
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)

            Text(ClipFormat.price(hour.price))
                .font(prominent ? .largeTitle.bold() : .title2.bold())
                .monospacedDigit()
                .minimumScaleFactor(0.6)
                .lineLimit(1)

            HStack {
                ClipBandLabel(band: hour.band)
                Spacer()
                Text("incl. tax")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
    }
}
