import SwiftUI

/// The App Clip: today's price and the cheapest hours, without installing
/// anything, and a way to get the full app from there.
@main
struct PowerbillClipApp: App {
    var body: some Scene {
        WindowGroup {
            ClipView()
        }
    }
}
