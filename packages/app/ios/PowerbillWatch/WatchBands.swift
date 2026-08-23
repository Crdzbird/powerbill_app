import SwiftUI

/// The band colours, matching the phone's.
///
/// Its own file because both targets draw a band: the app and the
/// complication, which is a separate process and links its own copy. It used
/// to sit at the foot of `WatchPriceView`, which the complication does not
/// compile, so the complication did not build at all.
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
