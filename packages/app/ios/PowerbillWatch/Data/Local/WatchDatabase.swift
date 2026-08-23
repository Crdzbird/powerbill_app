import Foundation
import SQLite3

/// The watch's own copy of the prices, in the phone's schema.
///
/// ## Why SQLite, and why these exact names
///
/// The phone keeps prices in drift, which is SQLite. Mirroring the table and
/// column names means a row means the same thing on both devices, a payload
/// maps to an INSERT without a translation table, and anyone who knows one
/// side already knows the other. `amount` is TEXT here for the same reason it
/// is TEXT there: five decimal places, differences that matter, and prices
/// that go negative.
///
/// ## Why not SwiftData
///
/// SwiftData would model this in Swift and store it however it likes. The
/// requirement is the phone's structure, and the cheapest way to be sure of
/// that is to write the phone's DDL. It also keeps the watch target free of
/// any dependency: `SQLite3` is in the OS.
///
/// ## Why an actor
///
/// One connection, many callers: the view on the main actor, the sync arriving
/// on WatchConnectivity's queue, and a background refresh task. An actor
/// serialises them without a lock anybody has to remember to take, and keeps
/// every query off the main actor under Swift 6 checking.
actor WatchDatabase {
    static let shared = WatchDatabase()

    private var handle: OpaquePointer?

    /// Bound text must be copied: SQLite keeps the pointer past the call
    /// otherwise, and a Swift String's buffer does not outlive the statement.
    private static let transient = unsafeBitCast(
        -1,
        to: sqlite3_destructor_type.self
    )

    private init() {}

    /// Opens the file and creates the schema. Safe to call repeatedly.
    func open() throws {
        guard handle == nil else { return }
        let url = URL.applicationSupportDirectory
            .appending(path: "powerbill.db", directoryHint: .notDirectory)
        try FileManager.default.createDirectory(
            at: url.deletingLastPathComponent(),
            withIntermediateDirectories: true
        )

        var opened: OpaquePointer?
        let flags = SQLITE_OPEN_READWRITE | SQLITE_OPEN_CREATE | SQLITE_OPEN_FULLMUTEX
        guard sqlite3_open_v2(url.path, &opened, flags, nil) == SQLITE_OK else {
            let message = opened.map { String(cString: sqlite3_errmsg($0)) }
            sqlite3_close_v2(opened)
            throw WatchDatabaseError.open(message ?? "unknown")
        }
        handle = opened
        try execute(WatchSchema.ddl)
    }

    /// Runs statements that return nothing.
    func execute(_ sql: String) throws {
        guard let handle else { throw WatchDatabaseError.closed }
        var error: UnsafeMutablePointer<CChar>?
        guard sqlite3_exec(handle, sql, nil, nil, &error) == SQLITE_OK else {
            let message = error.map { String(cString: $0) } ?? "unknown"
            sqlite3_free(error)
            throw WatchDatabaseError.statement(message)
        }
    }

    /// Runs `sql`, handing each statement to `bind` and each row to `read`.
    func query<T>(
        _ sql: String,
        bind: (OpaquePointer?) -> Void = { _ in },
        read: (OpaquePointer?) -> T
    ) throws -> [T] {
        guard let handle else { throw WatchDatabaseError.closed }
        var statement: OpaquePointer?
        guard sqlite3_prepare_v2(handle, sql, -1, &statement, nil) == SQLITE_OK else {
            throw WatchDatabaseError.statement(String(cString: sqlite3_errmsg(handle)))
        }
        defer { sqlite3_finalize(statement) }
        bind(statement)

        var rows: [T] = []
        while sqlite3_step(statement) == SQLITE_ROW { rows.append(read(statement)) }
        return rows
    }

    /// Binds `value` to a one-based parameter, copying it.
    nonisolated func bind(_ value: String, at index: Int32, to statement: OpaquePointer?) {
        sqlite3_bind_text(statement, index, value, -1, Self.transient)
    }
}

enum WatchDatabaseError: Error {
    case open(String)
    case closed
    case statement(String)
}
