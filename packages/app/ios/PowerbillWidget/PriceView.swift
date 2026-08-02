import SwiftUI
import WidgetKit

/// The band's glyph and colour.
///
/// The glyph carries the whole meaning, so the widget still reads in
/// greyscale, in the accessory families that render monochrome, and for every
/// kind of colour vision. Colour is the second channel and never the only one.
///
/// These are fixed rather than derived from the app's corrected ColorScheme:
/// the extension runs in its own process with no Flutter engine, so it has no
/// access to it.
private func glyph(for band: String) -> String {
    switch band {
    case "cheap": return "▼"
    case "above": return "▲"
    case "top": return "▲▲"
    default: return "●"
    }
}

private func colour(for band: String) -> Color {
    switch band {
    case "cheap": return Color(red: 0.11, green: 0.42, blue: 0.23)
    case "above": return Color(red: 0.54, green: 0.29, blue: 0.07)
    case "top": return Color(red: 0.64, green: 0.09, blue: 0.11)
    default: return .primary
    }
}

struct PriceView: View {
    let entry: PriceEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            if entry.isEmpty {
                Text("No prices yet")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } else {
                Text(entry.label)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                HStack(spacing: 4) {
                    Text(glyph(for: entry.band))
                        .font(.headline)
                    Text(entry.amount)
                        // Tabular figures so the price does not jitter as the
                        // digits change from one hour to the next.
                        .font(.title3.weight(.bold).monospacedDigit())
                        .minimumScaleFactor(0.6)
                        .lineLimit(1)
                }
                .foregroundStyle(colour(for: entry.band))
                Text(entry.unit)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

extension View {
    /// iOS 17 requires a widget to declare its background through
    /// `containerBackground`, and renders it wrong without one. Earlier
    /// versions have no such API, so they get ordinary padding.
    @ViewBuilder
    func widgetBackground() -> some View {
        if #available(iOS 17.0, *) {
            containerBackground(.fill.tertiary, for: .widget)
        } else {
            padding()
        }
    }
}
