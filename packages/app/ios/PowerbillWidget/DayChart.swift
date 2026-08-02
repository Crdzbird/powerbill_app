import SwiftUI

/// The band's colour. The glyph beside it carries the same meaning on its own,
/// so the widget still reads in greyscale and in the monochrome accessory
/// families — colour is the second channel, never the only one.
///
/// Fixed rather than derived from the app's corrected ColorScheme: an
/// extension runs in its own process, with no Flutter engine to ask.
func bandColour(_ band: String) -> Color {
    switch band {
    case "cheap": return Color(red: 0.10, green: 0.64, blue: 0.38)
    case "above": return Color(red: 0.90, green: 0.55, blue: 0.13)
    case "top": return Color(red: 0.87, green: 0.24, blue: 0.28)
    default: return Color(red: 0.42, green: 0.47, blue: 0.55)
    }
}

func bandGlyph(_ band: String) -> String {
    switch band {
    case "cheap": return "▼"
    case "above": return "▲"
    case "top": return "▲▲"
    default: return "●"
    }
}

/// The day's shape, one bar per interval, with the hour you are in picked out.
///
/// This is the part worth glancing at. A number alone says what power costs
/// now; the shape says whether that is the bottom of a trough or the start of
/// a climb, which is what actually changes when you run the washing machine.
struct DayChart: View {
    let slots: [TariffDay.Slot]
    let currentIndex: Int?

    var body: some View {
        GeometryReader { geometry in
            let count = max(slots.count, 1)
            // The wholesale series publishes ninety-six intervals, where a
            // 1.5pt gap would eat more width than the bars.
            let spacing: CGFloat = count > 30 ? 0.5 : 1.5
            let width = max(
                (geometry.size.width - spacing * CGFloat(count - 1))
                    / CGFloat(count),
                0.5
            )

            HStack(alignment: .bottom, spacing: spacing) {
                ForEach(Array(slots.enumerated()), id: \.offset) { index, slot in
                    let isNow = index == currentIndex
                    RoundedRectangle(cornerRadius: width > 3 ? 1.5 : 0.5)
                        .fill(bandColour(slot.b).opacity(isNow ? 1 : 0.25))
                        .frame(
                            width: width,
                            height: max(
                                geometry.size.height * CGFloat(slot.h) / 100,
                                1
                            )
                        )
                }
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
        }
    }
}
