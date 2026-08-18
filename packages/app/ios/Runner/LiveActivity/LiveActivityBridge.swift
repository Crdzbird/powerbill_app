import ActivityKit
import Flutter
import Foundation

/// Starting, moving and ending the cheapest-window Live Activity.
///
/// One activity at a time, deliberately. Somebody planning a wash and then a
/// dishwasher wants the second countdown to replace the first, not to stack
/// two lock-screen cards that both claim to be the cheapest window.
///
/// Nothing here decides anything. Which window, what it is called and what the
/// sentences say are all settled in Dart, where the prices and the language
/// are. This only carries them across.
enum LiveActivityBridge {
    static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "ni.devotion.powerbill/live_activity",
            binaryMessenger: registrar.messenger()
        )
        channel.setMethodCallHandler { call, result in
            switch call.method {
            case "isSupported":
                result(supported)
            case "start":
                start(call.arguments, result: result)
            case "end":
                end(result: result)
            default:
                result(FlutterMethodNotImplemented)
            }
        }
    }

    /// Whether an activity can be shown at all.
    ///
    /// False on iOS 16.1 and earlier, and false whenever somebody has turned
    /// Live Activities off for this app in Settings. Both are answers, not
    /// errors: the button that drives this simply does not appear.
    private static var supported: Bool {
        guard #available(iOS 16.2, *) else { return false }
        return ActivityAuthorizationInfo().areActivitiesEnabled
    }

    private static func start(_ arguments: Any?, result: @escaping FlutterResult) {
        guard #available(iOS 16.2, *), supported else { return result(false) }
        guard
            let args = arguments as? [String: Any],
            let title = args["title"] as? String,
            let appliance = args["appliance"] as? String,
            let unit = args["unit"] as? String,
            let price = args["price"] as? String,
            let waiting = args["waiting"] as? String,
            let running = args["running"] as? String,
            let startsAt = args["startsAt"] as? Int,
            let endsAt = args["endsAt"] as? Int
        else {
            result(FlutterError(code: "bad_args", message: "window missing", details: nil))
            return
        }

        let state = CheapestWindowAttributes.ContentState(
            startsAt: Date(timeIntervalSince1970: Double(startsAt) / 1000),
            endsAt: Date(timeIntervalSince1970: Double(endsAt) / 1000),
            price: price,
            waiting: waiting,
            running: running
        )

        Task {
            await endAll()
            do {
                // Dismissed by the system when the window closes, so a
                // forgotten countdown clears itself off the lock screen
                // rather than sitting there until somebody swipes it away.
                _ = try Activity.request(
                    attributes: CheapestWindowAttributes(
                        title: title,
                        appliance: appliance,
                        unit: unit
                    ),
                    content: ActivityContent(state: state, staleDate: state.endsAt),
                    pushType: nil
                )
                result(true)
            } catch {
                // Refused, usually because too many activities are already on
                // screen across all apps. Nothing to tell the user about: the
                // prices and the alert are unaffected.
                result(false)
            }
        }
    }

    private static func end(result: @escaping FlutterResult) {
        guard #available(iOS 16.2, *) else { return result(false) }
        Task {
            await endAll()
            result(true)
        }
    }

    @available(iOS 16.2, *)
    private static func endAll() async {
        for activity in Activity<CheapestWindowAttributes>.activities {
            await activity.end(nil, dismissalPolicy: .immediate)
        }
    }
}
