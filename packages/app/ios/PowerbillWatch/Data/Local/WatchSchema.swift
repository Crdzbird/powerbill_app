import Foundation

/// The phone's schema, written out for the watch.
///
/// Table and column names are drift's, verbatim, so the two devices describe a
/// price the same way. Kept as one string rather than assembled from Swift
/// types because there is nothing to abstract: it is a copy of something that
/// lives elsewhere, and it should read like one.
///
/// ## What is deliberately not here
///
/// The phone's `powerbills` has `taxed_amount`, `local_start_time`,
/// `local_end_time` and `cheapest`. The watch never draws them: it shows the
/// price, the range label and the band, and it has one line to do it in. They
/// are left out rather than stored empty, so nothing here pretends to hold a
/// value the sync does not send.
///
/// `price_sources` is here in full, because the foreign key is what keeps a
/// row from naming a series the watch has never heard of, and that guarantee
/// is the reason to mirror a schema rather than invent one.
enum WatchSchema {
    /// Bumped when the statements below change. The watch has no migrations:
    /// it holds a cache of something the phone can resend, so an upgrade drops
    /// the tables and asks for the day again. That is a sound trade here and
    /// would not be on the phone, where the cache is the only copy of days the
    /// server has since dropped.
    static let version = 1

    static let ddl = """
    PRAGMA foreign_keys = ON;

    CREATE TABLE IF NOT EXISTS price_sources (
      code TEXT NOT NULL PRIMARY KEY,
      name TEXT NOT NULL DEFAULT '',
      kind TEXT NOT NULL DEFAULT '',
      unit TEXT NOT NULL DEFAULT 'EUR/kWh',
      is_default INTEGER NOT NULL DEFAULT 0,
      is_selectable INTEGER NOT NULL DEFAULT 1
    );

    CREATE TABLE IF NOT EXISTS powerbills (
      id INTEGER NOT NULL PRIMARY KEY,
      source_code TEXT NOT NULL REFERENCES price_sources (code) ON DELETE CASCADE,
      starts_at INTEGER NOT NULL,
      ends_at INTEGER NOT NULL,
      amount TEXT NOT NULL,
      amount_label TEXT NOT NULL DEFAULT '',
      hour_label TEXT NOT NULL DEFAULT '',
      local_date TEXT NOT NULL,
      band TEXT NOT NULL DEFAULT 'average'
    );

    CREATE INDEX IF NOT EXISTS idx_powerbills_source_day
      ON powerbills (source_code, local_date);
    CREATE INDEX IF NOT EXISTS idx_powerbills_starts_at
      ON powerbills (starts_at);
    """
}
