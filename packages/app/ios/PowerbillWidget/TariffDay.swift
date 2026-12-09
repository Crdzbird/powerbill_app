import Foundation

/// Where the app leaves the day, and what it leaves it under.
///
/// One declaration because four places must agree: this, `Runner.entitlements`,
/// `PowerbillWidget.entitlements`, and `powerbillAppGroupId` on the Dart side.
/// A mismatch is silent, and everything reading the container simply finds it
/// empty.
enum PowerbillContainer {
    static let appGroupId = "group.ni.devotion.powerbill"

    /// Must match `HomeWidgetPublisher.payloadKey`.
    static let payloadKey = "powerbill_tariff_day"

    /// Which day the widget is showing.
    ///
    /// Kept beside the payload rather than inside it, because it belongs to
    /// the reader rather than to the data: the app republishes the day several
    /// times a session and must not keep flipping the widget back.
    static let showingTomorrowKey = "powerbill_widget_tomorrow"

    /// The stored day, or nil when nothing has been published yet.
    static func today() -> TariffDay? {
        TariffDay.load(appGroupId: appGroupId, key: payloadKey)
    }

    /// Tomorrow, when it was asked for and none of it has started yet.
    ///
    /// A request for tomorrow outlives the day it was made on: past midnight
    /// yesterday's tomorrow has become today, and drawing it as tomorrow would
    /// offer the wrong button and hold the timeline for a whole day. A
    /// request with no upcoming day behind it is cleared here, so the widget
    /// falls back to today on its own.
    static func tomorrowToShow(at now: Date) -> TariffDay? {
        guard wantsTomorrow else { return nil }
        guard let tomorrow = today()?.upcomingTomorrow(at: now) else {
            setWantsTomorrow(false)
            return nil
        }
        return tomorrow
    }

    /// Whether tomorrow was asked for.
    static var wantsTomorrow: Bool {
        UserDefaults(suiteName: appGroupId)?.bool(forKey: showingTomorrowKey)
            ?? false
    }

    /// Records which day to draw.
    static func setWantsTomorrow(_ wanted: Bool) {
        UserDefaults(suiteName: appGroupId)?
            .set(wanted, forKey: showingTomorrowKey)
    }
}

/// The tariff day as Dart published it.
///
/// Decoded from one JSON string in the shared App Group container. The keys
/// are single characters because the same string is re-read on every timeline
/// build; see `WidgetSlot.toJson` on the Dart side, which must stay in step.
struct TariffDay: Codable {
    let day: String
    let unit: String
    let slots: [Slot]
    let at: Int
    /// Band names in the user's language; the extension cannot translate.
    let labels: [String: String]
    /// What to say when there is nothing to show, already translated.
    let empty: String
    /// What to call the cheapest stretch, already translated. Absent on a day
    /// published before this existed, which is why it decodes to nil rather
    /// than failing the whole payload.
    let cheapest: String?
    /// Where to fetch a new day from. Published by the app, which is the only
    /// side that knows which backend this build talks to.
    let api: String?
    /// The decimal separator of the reader's language. Absent on a payload
    /// written before this existed, which shows the point as before.
    let dec: String?

    /// Tomorrow, once the day-ahead prices are published, and the day it is.
    ///
    /// Absent on a payload written before this existed, which is why both
    /// decode to nil rather than failing the whole thing.
    let tomorrow: [Slot]?
    let tomorrowDay: String?

    /// The keys the Dart codec writes. Every one is spelled as it is on the
    /// Dart side, which is why `tomorrowDay` is the only one renamed.
    private enum CodingKeys: String, CodingKey {
        case day, unit, slots, at, labels, empty, cheapest, api, dec, tomorrow
        case tomorrowDay = "tomorrow_day"
    }

    /// Tomorrow as a day of its own while none of it has started, or nil.
    func upcomingTomorrow(at now: Date) -> TariffDay? {
        guard
            let next = showingTomorrow(),
            let startsAt = next.startsAt,
            startsAt > now
        else { return nil }
        return next
    }

    /// Tomorrow as today, once it covers `now`, or nil.
    ///
    /// For the hours after midnight when nothing has republished: the day
    /// stored as tomorrow is the one that applies now.
    func rolledOver(at now: Date) -> TariffDay? {
        guard let next = showingTomorrow(), next.slot(at: now) != nil else {
            return nil
        }
        return next
    }

    /// This day again, with tomorrow's slots in front, or nil when there is no
    /// tomorrow to show.
    ///
    /// The words and the origin are kept: they belong to the payload, not to
    /// either day inside it.
    func showingTomorrow() -> TariffDay? {
        guard let slots = tomorrow, !slots.isEmpty else { return nil }
        return TariffDay(
            day: tomorrowDay ?? day,
            unit: unit,
            slots: slots,
            at: at,
            labels: labels,
            empty: empty,
            cheapest: cheapest,
            api: api,
            dec: dec,
            tomorrow: nil,
            tomorrowDay: nil
        )
    }

    struct Slot: Codable {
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

    /// The price of `slot` as the reader writes numbers.
    ///
    /// Only the separator changes. The digits are still the exact string the
    /// publisher sent.
    func amount(of slot: Slot) -> String {
        slot.a.replacingOccurrences(of: ".", with: dec ?? ".")
    }

    /// The slot covering `date`, or nil once the day no longer reaches it.
    func slot(at date: Date) -> Slot? {
        slots.first { $0.startsAt <= date && date < $0.endsAt }
    }

    /// The cheapest slot still ahead of `date`, or nil when the day is spent.
    ///
    /// Still ahead, because the answer is meant to be acted on: being told at
    /// nine in the evening that three in the morning was cheapest is a fact
    /// about a moment nobody can reach.
    ///
    /// Compared as `Double`, which is the one place this extension turns an
    /// exact decimal into a floating point number. It is choosing between
    /// slots, not showing a price: whichever it picks, the price displayed is
    /// still the exact string the publisher sent.
    func cheapestSlot(after date: Date) -> Slot? {
        slots
            .filter { $0.endsAt > date }
            .min { (Double($0.a) ?? .infinity) < (Double($1.a) ?? .infinity) }
    }

    /// When this day starts applying: the moment the first slot starts.
    var startsAt: Date? { slots.map(\.startsAt).min() }

    /// When this day stops applying — the moment the last slot ends.
    var endsAt: Date? { slots.last?.endsAt }

    /// Writes this day back where the app and later renders will find it.
    ///
    /// A fetched day is stored, not merely rendered: the next timeline build
    /// happens in a fresh process minutes or hours later, and re-fetching what
    /// was already known would spend the extension's budget on nothing.
    func save(appGroupId: String, key: String) {
        guard
            let defaults = UserDefaults(suiteName: appGroupId),
            let encoded = try? JSONEncoder().encode(self),
            let text = String(data: encoded, encoding: .utf8)
        else { return }
        defaults.set(text, forKey: key)
    }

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
