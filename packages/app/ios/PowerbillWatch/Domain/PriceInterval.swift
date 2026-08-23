import Foundation

/// One priced interval of a day, as the phone stores it.
///
/// The field names are drift's, not new ones: this is the same row the phone
/// keeps in `powerbills`, and giving it different names on this side would
/// mean two vocabularies for one thing and a translation layer nobody asked
/// for.
///
/// `amount` is a string for the reason the phone's column is TEXT. Prices run
/// to five decimal places, small differences matter, and they can be negative.
/// A `Double` would quietly round the fifth decimal away, and the watch shows
/// the figure rather than computing with it.
struct PriceInterval: Sendable, Equatable, Identifiable {
    let id: Int64
    let sourceCode: String
    let startsAt: Date
    let endsAt: Date
    let amount: String
    /// Already rendered by the server for a language the watch cannot know.
    let amountLabel: String
    /// The publisher's own label for the range, shown verbatim.
    let hourLabel: String
    /// The calendar day in the publication zone, `yyyy-MM-dd`.
    let localDate: String
    let band: PriceBand

    /// Whether this interval is the one playing at `date`.
    ///
    /// Half-open, so two adjacent intervals can never both match.
    func covers(_ date: Date) -> Bool {
        startsAt <= date && date < endsAt
    }

    /// The price as a number, for choosing between intervals only.
    ///
    /// Never for display. This is the one place an exact decimal becomes a
    /// floating point value, and it exists so "which of these is cheapest" can
    /// be answered; whichever wins, what gets drawn is `amount`.
    var comparable: Double { Double(amount) ?? .infinity }
}
