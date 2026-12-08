import Foundation

/// A day of prices as the phone sends it.
///
/// The wire format is defined once, on the phone, in `watch_payload.dart`.
/// This is the other half of that contract and the two have to be changed
/// together: `version` is what lets an older watch notice it cannot and stop,
/// rather than store a payload it half understands.
///
/// The day and the series are hoisted out of the rows because both are
/// constant for a payload and a wholesale day is 96 of them.
struct SyncEnvelope: Codable, Sendable {
    let v: Int
    let day: String
    let source: String
    let rows: [Row]

    struct Row: Codable, Sendable {
        let i: Int64
        /// Start and end as milliseconds since epoch, UTC.
        let s: Int64
        let e: Int64
        /// The exact decimal string, never parsed for display.
        let a: String
        /// The server's own rendering, in whatever language the phone fetched.
        let al: String
        /// The publisher's label for the range, shown verbatim.
        let h: String
        /// cheap · average · above · top, decided on the phone.
        let b: String
    }

    /// The highest version this build knows how to read.
    static let supportedVersion = 1

    /// The rows as entities, or nil when the payload is from a newer phone.
    ///
    /// Nil rather than a partial decode: a watch that stored the fields it
    /// recognised from a format it does not know would be holding a day that
    /// looks complete and is not.
    func intervals() -> [PriceInterval]? {
        guard v <= Self.supportedVersion else { return nil }
        return rows.map { row in
            PriceInterval(
                id: row.i,
                sourceCode: source,
                startsAt: Date(timeIntervalSince1970: Double(row.s) / 1000),
                endsAt: Date(timeIntervalSince1970: Double(row.e) / 1000),
                amount: row.a,
                amountLabel: row.al,
                hourLabel: row.h,
                localDate: day,
                band: PriceBand(wire: row.b)
            )
        }
    }

    /// Decodes a payload, or nil for anything unreadable.
    static func decode(_ payload: String) -> SyncEnvelope? {
        guard let data = payload.data(using: .utf8) else { return nil }
        return try? JSONDecoder().decode(SyncEnvelope.self, from: data)
    }
}
