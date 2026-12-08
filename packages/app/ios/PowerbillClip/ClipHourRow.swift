import SwiftUI

/// One interval in the list of what is left of today.
struct ClipHourRow: View {
    let hour: ClipHour

    var body: some View {
        HStack {
            Text(hour.label)
                .monospacedDigit()
            Spacer()
            Image(systemName: ClipBands.symbol(hour.band))
                .foregroundStyle(ClipBands.colour(hour.band))
                .accessibilityLabel(Text(ClipBands.word(hour.band)))
            Text(ClipFormat.price(hour.price))
                .monospacedDigit()
        }
        .accessibilityElement(children: .combine)
    }
}
