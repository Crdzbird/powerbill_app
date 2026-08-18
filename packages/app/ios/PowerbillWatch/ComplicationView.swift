import SwiftUI
import WidgetKit

/// The price, drawn for whichever face slot asked for it.
///
/// Three shapes, because a watch face has three shapes of hole and a
/// complication that only fits one of them is a complication most people
/// cannot place.
struct ComplicationView: View {
    @Environment(\.widgetFamily) private var family
    let entry: ComplicationEntry

    var body: some View {
        if entry.isEmpty {
            Image(systemName: "bolt.slash")
                .foregroundStyle(.secondary)
        } else {
            switch family {
            case .accessoryInline:
                // One line of text, no colour: the system draws inline
                // complications in the face's own tint whatever is asked for.
                Text("\(entry.amount) \(entry.unit)")
            case .accessoryRectangular:
                VStack(alignment: .leading, spacing: 1) {
                    Text(entry.label)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    Text("\(entry.amount) \(entry.unit)")
                        .font(.headline.monospacedDigit())
                        .minimumScaleFactor(0.6)
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            default:
                // Circular, and the fallback for anything new. The price loses
                // its unit here: there is room for about five characters, and
                // the digits are the part that means something.
                VStack(spacing: 0) {
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 10))
                    Text(entry.amount)
                        .font(.system(size: 13, weight: .semibold))
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                }
                .foregroundStyle(WatchBands.colour(entry.band))
            }
        }
    }
}
