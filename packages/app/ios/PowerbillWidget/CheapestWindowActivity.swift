import ActivityKit
import SwiftUI
import WidgetKit

/// The cheapest window, counting down on the lock screen.
///
/// A price on a screen is a web page. A countdown that keeps running with the
/// phone locked and the app closed is not, and it is the one moment somebody
/// actually needs this app: the ten minutes before the cheap stretch opens.
///
/// Nothing here runs on a clock. `Text(timerInterval:)` is rendered by the
/// system, so the numbers keep moving with no process of ours alive.
@available(iOS 16.2, *)
struct CheapestWindowActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: CheapestWindowAttributes.self) { context in
            LockScreenWindow(context: context)
                .activityBackgroundTint(Color.black.opacity(0.55))
                .activitySystemActionForegroundColor(.white)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Label(context.attributes.appliance, systemImage: "bolt.fill")
                        .font(.caption)
                        .lineLimit(1)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("\(context.state.price) \(context.attributes.unit)")
                        .font(.caption.monospacedDigit())
                        .lineLimit(1)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    WindowCountdown(state: context.state)
                        .font(.title2.monospacedDigit())
                }
            } compactLeading: {
                Image(systemName: "bolt.fill")
            } compactTrailing: {
                WindowCountdown(state: context.state)
                    .font(.caption2.monospacedDigit())
            } minimal: {
                Image(systemName: "bolt.fill")
            }
        }
    }
}

/// The countdown itself: to the opening while it is ahead, to the close once
/// it is running.
///
/// The switch is on `Date()` at render time rather than on anything pushed,
/// because the app is not necessarily alive at the moment the window opens.
@available(iOS 16.2, *)
struct WindowCountdown: View {
    let state: CheapestWindowAttributes.ContentState

    var body: some View {
        let now = Date()
        let target = now < state.startsAt ? state.startsAt : state.endsAt
        Text(timerInterval: now...max(target, now.addingTimeInterval(1)))
            .multilineTextAlignment(.center)
    }
}

/// What the lock screen shows.
@available(iOS 16.2, *)
struct LockScreenWindow: View {
    let context: ActivityViewContext<CheapestWindowAttributes>

    var body: some View {
        let running = Date() >= context.state.startsAt

        HStack(alignment: .center, spacing: 14) {
            VStack(alignment: .leading, spacing: 2) {
                Text(context.attributes.title)
                    .font(.caption)
                    .opacity(0.8)
                Text(running ? context.state.running : context.state.waiting)
                    .font(.headline)
                    .lineLimit(2)
                Text("\(context.state.price) \(context.attributes.unit)")
                    .font(.caption.monospacedDigit())
                    .opacity(0.8)
            }
            Spacer(minLength: 0)
            WindowCountdown(state: context.state)
                .font(.title.monospacedDigit())
        }
        .padding(16)
    }
}
