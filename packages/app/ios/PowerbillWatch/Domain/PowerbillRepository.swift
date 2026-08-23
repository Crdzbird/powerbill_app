import Foundation

/// What the watch can ask for, without saying where it comes from.
///
/// The presentation layer talks to this and nothing else, so the store can be
/// a real database on a watch and an in-memory list in a test without either
/// of them knowing about the other.
///
/// Every member is `async`: the live implementation is an actor over SQLite,
/// and reads must not happen on the main actor while a face is being drawn.
protocol PowerbillRepository: Sendable {
    /// Every interval of `localDate`, in time order.
    func intervals(on localDate: String) async throws -> [PriceInterval]

    /// The most recent day the watch holds anything for, or nil when empty.
    func latestStoredDay() async throws -> String?

    /// Replaces everything held for the days these intervals belong to.
    ///
    /// Replace rather than merge: a day is published once and arrives whole,
    /// so a partial overlay could only ever leave a day half from one payload
    /// and half from another.
    func replace(_ intervals: [PriceInterval]) async throws

    /// Drops days older than `localDate`, which is how the watch stays small.
    func prune(before localDate: String) async throws
}

/// The interval playing now, and the cheapest one still ahead.
///
/// A use case rather than a repository method, because neither answer is
/// storage: both are decisions about a list, and putting them here keeps them
/// testable without a database.
struct DayReading: Sendable {
    let now: PriceInterval?
    let cheapestAhead: PriceInterval?

    init(intervals: [PriceInterval], at date: Date) {
        now = intervals.first { $0.covers(date) }
        // Still ahead, because a watch is glanced at to decide something now.
        // Being told at nine in the evening that three in the morning was
        // cheapest is a fact about a moment nobody can reach.
        cheapestAhead = intervals
            .filter { $0.endsAt > date }
            .min { $0.comparable < $1.comparable }
    }
}
