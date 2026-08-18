import SwiftUI
import WidgetKit

/// The control that turns the widget over to tomorrow, and back.
///
/// Absent unless there is a second day to show and the system can run a button
/// inside a widget. Interactive widgets arrive in iOS 17 and this app still
/// installs on 16, where the widget stays a picture.
///
/// The label is the day itself rather than a word. It needs no translation, it
/// is unambiguous at a glance, and the extension has no way to look a word up.
struct DayToggleButton: View {
    let entry: PriceEntry

    var body: some View {
        if entry.hasTomorrow, #available(iOS 17.0, *) {
            Button(intent: ToggleDayIntent()) {
                HStack(spacing: 3) {
                    Image(systemName: entry.showingTomorrow
                        ? "arrow.uturn.backward"
                        : "arrow.right")
                        .font(.system(size: 8, weight: .bold))
                    Text(shortDay)
                        .font(.system(size: 9, weight: .semibold))
                }
                .padding(.horizontal, 6)
                .padding(.vertical, 3)
                .background(Capsule().fill(.quaternary))
            }
            .buttonStyle(.plain)
        }
    }

    /// The day as `dd/MM`, cut from the `yyyy-MM-dd` the publisher sent.
    ///
    /// Sliced rather than parsed and reformatted: parsing it would put it
    /// through the device's calendar, and this string is the publisher's own
    /// day in its own zone.
    private var shortDay: String {
        let parts = entry.dayLabel.split(separator: "-")
        guard parts.count == 3 else { return entry.dayLabel }
        return "\(parts[2])/\(parts[1])"
    }
}
