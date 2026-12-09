import Foundation

/// The calendar the tariff is published in: Gregorian, in Europe/Madrid.
///
/// Fixed rather than taken from the device. A phone set to the Buddhist or
/// Japanese calendar would otherwise write a different year, and a phone
/// outside Spain would ask for the wrong day for the hours around midnight.
enum TariffCalendar {
    /// The zone the tariff day turns over in.
    static let timeZone = TimeZone(identifier: "Europe/Madrid") ?? .current

    /// `date` as the tariff day it falls on, `yyyy-MM-dd`.
    static func dayString(for date: Date = Date()) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.timeZone = timeZone
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }
}
