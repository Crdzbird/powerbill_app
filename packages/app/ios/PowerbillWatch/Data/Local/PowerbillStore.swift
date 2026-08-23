import Foundation
import SQLite3

/// The repository, over the watch's own SQLite.
///
/// Every method hops onto `WatchDatabase`, which is an actor, so none of this
/// runs on the main actor and two callers can never be inside the connection
/// at once. `Sendable` because the view model holds it across those hops.
struct PowerbillStore: PowerbillRepository {
    private let database: WatchDatabase

    init(database: WatchDatabase = .shared) {
        self.database = database
    }

    func intervals(on localDate: String) async throws -> [PriceInterval] {
        try await database.open()
        return try await database.query(
            """
            SELECT id, source_code, starts_at, ends_at, amount, amount_label,
                   hour_label, local_date, band
            FROM powerbills WHERE local_date = ?1 ORDER BY starts_at
            """,
            bind: { statement in
                database.bind(localDate, at: 1, to: statement)
            },
            read: Self.interval
        )
    }

    func latestStoredDay() async throws -> String? {
        try await database.open()
        let days = try await database.query(
            "SELECT MAX(local_date) FROM powerbills",
            read: { statement in
                sqlite3_column_text(statement, 0).map { String(cString: $0) }
            }
        )
        return days.first ?? nil
    }

    func replace(_ intervals: [PriceInterval]) async throws {
        guard !intervals.isEmpty else { return }
        try await database.open()

        // One transaction, so a payload is either wholly stored or not at all.
        // A day half-replaced is worse than a day not replaced: the face would
        // show two payloads spliced together and no one could tell.
        let days = Set(intervals.map(\.localDate)).map { "'\(Self.escaped($0))'" }
        let sources = Set(intervals.map(\.sourceCode))
        var sql = "BEGIN IMMEDIATE;\n"
        for code in sources {
            sql += "INSERT OR IGNORE INTO price_sources (code) VALUES ('\(Self.escaped(code))');\n"
        }
        sql += "DELETE FROM powerbills WHERE local_date IN (\(days.joined(separator: ",")));\n"
        for row in intervals { sql += Self.insert(row) }
        sql += "COMMIT;"
        try await database.execute(sql)
    }

    func prune(before localDate: String) async throws {
        try await database.open()
        try await database.execute(
            "DELETE FROM powerbills WHERE local_date < '\(Self.escaped(localDate))';"
        )
    }
}
