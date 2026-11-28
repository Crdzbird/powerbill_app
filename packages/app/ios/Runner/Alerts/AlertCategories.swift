import UserNotifications

/// The notification categories every alert is posted under.
///
/// Each kind has its own category, `alerts_<kind>`, which the backend names in
/// `aps.category` and the app names when it schedules a local alert. Each one
/// carries a single foreground action, `show`, that opens the app.
///
/// They are registered at launch so that a push arriving before Dart has run
/// still finds its category. `flutter_local_notifications` may register the
/// same six again later with the title in the language chosen inside the app;
/// that replaces this set, which is why it has to list all six too.
enum AlertCategories {
  /// Every alert kind: the four the backend broadcasts, then the two the phone
  /// schedules for itself.
  static let kinds = [
    "cheapest_hour",
    "cheapest_window",
    "price_spike",
    "tomorrow_cheapest",
    "below_price",
    "weekly",
  ]

  /// The identifier of the one action every category carries.
  static let show = "show"

  /// The categories, with the action title in the device language.
  static func all(bundle: Bundle = .main) -> Set<UNNotificationCategory> {
    let title = NSLocalizedString(
      "alert_action_show",
      bundle: bundle,
      comment: "The button on a price alert that opens the app"
    )
    let action = UNNotificationAction(identifier: show, title: title, options: [.foreground])
    return Set(kinds.map { kind in
      UNNotificationCategory(
        identifier: "alerts_\(kind)",
        actions: [action],
        intentIdentifiers: [],
        options: []
      )
    })
  }

  /// Registers every category, replacing whatever was registered before.
  static func register(on center: UNUserNotificationCenter = .current()) {
    center.setNotificationCategories(all())
  }
}
