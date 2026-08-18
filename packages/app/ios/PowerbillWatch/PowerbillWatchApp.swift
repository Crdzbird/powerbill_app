import SwiftUI

/// PowerBill on the wrist.
///
/// One screen, because a watch is glanced at rather than read: what power
/// costs right now, whether that is cheap, and when the next cheap stretch
/// starts. Anything more belongs on the phone.
@main
struct PowerbillWatchApp: App {
    @StateObject private var link = WatchLink.shared

    var body: some Scene {
        WindowGroup {
            WatchPriceView(day: link.day)
                .onAppear(perform: link.start)
        }
    }
}
