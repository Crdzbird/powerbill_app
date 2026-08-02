import Foundation

/// The tariff day as Dart published it.
///
/// Decoded from one JSON string in the shared App Group container. The keys
/// are single characters because the same string is re-read on every timeline
/// build; see `WidgetSlot.toJson` on the Dart side, which must stay in step.
struct TariffDay: Decodable {
    let day: String
    let unit: String
    let slots: [Slot]
    let at: Int
    /// Band names in the user's language; the extension cannot translate.
    let labels: [String: String]
    /// What to say when there is nothing to show, already translated.
    let empty: String

    struct Slot: Decodable {
        /// Start and end as milliseconds since epoch, UTC.
        let s: Int
        let e: Int
        /// The publisher's own label for the range, shown verbatim.
        let l: String
        /// The exact price, never parsed into a number.
        let a: String
        /// cheap · average · above · top
        let b: String
        /// This price's height in the day's chart, 0 to 100, worked out by the
        /// app so nothing here has to parse an exact decimal into a double.
        let h: Int

        var startsAt: Date { Date(timeIntervalSince1970: Double(s) / 1000) }
        var endsAt: Date { Date(timeIntervalSince1970: Double(e) / 1000) }
    }

    /// The slot covering `date`, or nil once the day no longer reaches it.
    func slot(at date: Date) -> Slot? {
        slots.first { $0.startsAt <= date && date < $0.endsAt }
    }

    /// When this day stops applying — the moment the last slot ends.
    var endsAt: Date? { slots.last?.endsAt }

    /// Reads the payload out of the shared container.
    ///
    /// Returns nil rather than throwing when the string is absent or was
    /// written by an older version: a widget that fails here has no way to
    /// tell the user why, so it must fall back to "no prices yet".
    static func load(appGroupId: String, key: String) -> TariffDay? {
        guard
            let defaults = UserDefaults(suiteName: appGroupId),
            let raw = defaults.string(forKey: key),
            let data = raw.data(using: .utf8)
        else { return nil }
        return try? JSONDecoder().decode(TariffDay.self, from: data)
    }
}
