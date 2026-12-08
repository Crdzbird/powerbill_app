import Foundation

/// The tariff day as the phone sent it.
///
/// A copy of the shape the home-screen widget reads, decoded from the same
/// JSON the app publishes. It is a copy rather than a shared file because the
/// two live on different operating systems with different SDKs, and the widget
/// extension's version is compiled for iOS only.
///
/// ## Why the phone does not write into the App Group
///
/// It cannot. App Groups are shared between an app and its extensions on one
/// device, and a watch app is a separate installation on separate hardware.
/// The phone sends the day over, which is what `WatchLink` does.
///
/// ## Why the watch does
///
/// The watch app and its complication are two processes on the same watch,
/// and each has its own standard defaults. The day is stored in the watch's
/// App Group so the complication, rendering in its own process, reads what
/// the app received.
struct WatchDay: Codable {
    let day: String
    let unit: String
    let slots: [Slot]
    /// Band names in the reader's language; the watch cannot translate either.
    let labels: [String: String]
    /// What to say when there is nothing, already translated.
    let empty: String
    /// What to call the cheapest stretch, already translated.
    let cheapest: String?
    /// The decimal separator of the reader's language, or nil on a payload
    /// sent before this existed.
    let dec: String?

    struct Slot: Codable {
        /// Start and end as milliseconds since epoch, UTC.
        let s: Int
        let e: Int
        /// The publisher's own label for the range, shown verbatim.
        let l: String
        /// The exact price, never parsed into a number for display.
        let a: String
        /// cheap · average · above · top
        let b: String

        var startsAt: Date { Date(timeIntervalSince1970: Double(s) / 1000) }
        var endsAt: Date { Date(timeIntervalSince1970: Double(e) / 1000) }
    }

    /// The price of `slot` as the reader writes numbers. Only the separator
    /// changes; the digits are the exact string the phone sent.
    func amount(of slot: Slot) -> String {
        slot.a.replacingOccurrences(of: ".", with: dec ?? ".")
    }

    /// The slot covering `date`, or nil once the day no longer reaches it.
    func slot(at date: Date) -> Slot? {
        slots.first { $0.startsAt <= date && date < $0.endsAt }
    }

    /// The cheapest slot still ahead of `date`.
    ///
    /// Still ahead, because a watch is glanced at to decide something now.
    /// Being told at nine in the evening that three in the morning was
    /// cheapest is a fact about a moment nobody can reach.
    ///
    /// Compared as `Double`, the one place this target turns an exact decimal
    /// into a floating point number. It is choosing between slots, not showing
    /// a price: whichever it picks, the price displayed is the exact string.
    func cheapestSlot(after date: Date) -> Slot? {
        slots
            .filter { $0.endsAt > date }
            .min { (Double($0.a) ?? .infinity) < (Double($1.a) ?? .infinity) }
    }

    /// Reads back what was stored, or nil.
    ///
    /// Falls back to the app's own defaults, where builds before the App Group
    /// kept the day, so an update does not blank the watch until the phone
    /// next sends one.
    static func stored() -> WatchDay? {
        guard
            let raw = shared.string(forKey: storageKey)
                ?? UserDefaults.standard.string(forKey: storageKey),
            let data = raw.data(using: .utf8)
        else { return nil }
        return try? JSONDecoder().decode(WatchDay.self, from: data)
    }

    /// Keeps `payload` for the next launch, and for the complication.
    ///
    /// Stored rather than held in memory: a watch app is killed aggressively,
    /// and a face complication renders in its own process minutes later with
    /// no chance to ask the phone for anything.
    static func store(_ payload: String) {
        shared.set(payload, forKey: storageKey)
    }

    /// The defaults the watch app and the complication both read.
    static var shared: UserDefaults {
        UserDefaults(suiteName: appGroup) ?? .standard
    }

    static let storageKey = "powerbill_watch_day"
    static let appGroup = "group.ni.devotion.powerbill"
}
