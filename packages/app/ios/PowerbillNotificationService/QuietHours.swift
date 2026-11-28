import Foundation

/// The part of the day in which alerts arrive silently.
///
/// The app writes it to the shared App Group as minutes since local midnight.
/// A start later than the end wraps midnight, so 22:00 to 07:00 is stored as
/// 1320 and 420. Equal start and end is an empty window.
struct QuietHours: Equatable {
  /// The App Group both the app and this extension read and write.
  static let suite = "group.ni.devotion.powerbill"

  let enabled: Bool
  let start: Int
  let end: Int

  /// Reads the window the app stored, or a disabled one when there is none.
  static func stored(
    in defaults: UserDefaults? = UserDefaults(suiteName: suite)
  ) -> QuietHours {
    guard let defaults else { return QuietHours(enabled: false, start: 0, end: 0) }
    return QuietHours(
      enabled: defaults.bool(forKey: "quiet_hours_enabled"),
      start: defaults.integer(forKey: "quiet_hours_start"),
      end: defaults.integer(forKey: "quiet_hours_end")
    )
  }

  /// Whether the given minute since local midnight falls inside the window.
  func contains(minute: Int) -> Bool {
    guard enabled, start != end else { return false }
    guard start > end else { return minute >= start && minute < end }
    return minute >= start || minute < end
  }

  /// Whether the given moment, read in the calendar's time zone, is quiet.
  func contains(_ date: Date, calendar: Calendar = .current) -> Bool {
    let parts = calendar.dateComponents([.hour, .minute], from: date)
    return contains(minute: (parts.hour ?? 0) * 60 + (parts.minute ?? 0))
  }
}
