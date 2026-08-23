import Foundation

/// Where a price sits in its own day.
///
/// The names are the phone's, sent as strings on the wire, because the band is
/// decided there against the whole day and the watch only ever renders the
/// answer. Parsing into a case here rather than passing the string around is
/// what stops a typo in a payload becoming a silently uncoloured row.
enum PriceBand: String, Codable, Sendable, CaseIterable {
    case cheap
    case average
    case above
    case top

    /// The band for a wire value, or `.average` for anything unrecognised.
    ///
    /// Unrecognised rather than nil: a newer phone build sending a band this
    /// watch has never heard of should render as an ordinary price, not
    /// disappear.
    init(wire: String) {
        self = PriceBand(rawValue: wire) ?? .average
    }
}
