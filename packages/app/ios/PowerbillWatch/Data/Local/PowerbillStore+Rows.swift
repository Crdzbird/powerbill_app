import Foundation
import SQLite3

/// Turning rows into entities and entities into statements.
///
/// Separated from the queries so the SQL reads as SQL. Nothing here is
/// isolated: it is pure translation, called from inside the database actor.
extension PowerbillStore {
    /// One row of the SELECT in `intervals(on:)`, in that column order.
    static func interval(_ statement: OpaquePointer?) -> PriceInterval {
        func text(_ column: Int32) -> String {
            sqlite3_column_text(statement, column).map { String(cString: $0) } ?? ""
        }
        return PriceInterval(
            id: sqlite3_column_int64(statement, 0),
            sourceCode: text(1),
            // Milliseconds since epoch, which is what drift's converter stores.
            startsAt: Date(timeIntervalSince1970: Double(sqlite3_column_int64(statement, 2)) / 1000),
            endsAt: Date(timeIntervalSince1970: Double(sqlite3_column_int64(statement, 3)) / 1000),
            amount: text(4),
            amountLabel: text(5),
            hourLabel: text(6),
            localDate: text(7),
            band: PriceBand(wire: text(8))
        )
    }

    /// A single INSERT for `row`.
    ///
    /// Built as text rather than bound, because `replace` sends one script for
    /// the whole payload inside a transaction and `sqlite3_exec` takes no
    /// parameters. Every string goes through `escaped`, and the only strings
    /// here arrived as JSON from the paired phone.
    static func insert(_ row: PriceInterval) -> String {
        let values = [
            "\(row.id)",
            "'\(escaped(row.sourceCode))'",
            "\(Int64(row.startsAt.timeIntervalSince1970 * 1000))",
            "\(Int64(row.endsAt.timeIntervalSince1970 * 1000))",
            "'\(escaped(row.amount))'",
            "'\(escaped(row.amountLabel))'",
            "'\(escaped(row.hourLabel))'",
            "'\(escaped(row.localDate))'",
            "'\(escaped(row.band.rawValue))'",
        ]
        return """
        INSERT OR REPLACE INTO powerbills
          (id, source_code, starts_at, ends_at, amount, amount_label,
           hour_label, local_date, band)
        VALUES (\(values.joined(separator: ", ")));

        """
    }

    /// SQLite's own escaping: a quote is doubled, and there is nothing else.
    static func escaped(_ value: String) -> String {
        value.replacingOccurrences(of: "'", with: "''")
    }
}
