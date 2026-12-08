import Foundation

/// One priced interval of today, as the App Clip shows it.
///
/// The price is the one the app leads with: tax included, the server's
/// figure when it sends one and 21% on top of the pre-tax one otherwise. The
/// band is worked out on the pre-tax amount, as everywhere else.
struct ClipHour: Identifiable, Equatable {
    let id: Int
    let start: Date
    let end: Date
    let label: String
    let price: Decimal
    let band: String

    func contains(_ instant: Date) -> Bool {
        start <= instant && instant < end
    }
}

/// What the clip needs from a fetched day at a given moment.
struct ClipDay: Equatable {
    let hours: [ClipHour]

    /// The interval covering `now`, if today has one.
    func current(at now: Date) -> ClipHour? {
        hours.first { $0.contains(now) }
    }

    /// Every interval that has not finished by `now`, in order.
    func ahead(of now: Date) -> [ClipHour] {
        hours.filter { $0.end > now }
    }

    /// The cheapest interval that has not finished by `now`.
    func cheapest(after now: Date) -> ClipHour? {
        ahead(of: now).min { $0.price < $1.price }
    }
}
