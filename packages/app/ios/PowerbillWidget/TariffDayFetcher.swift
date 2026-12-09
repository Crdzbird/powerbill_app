import Foundation

/// Fetches a tariff day straight from the API, for when the stored one has
/// run out and there is no app running to do it.
///
/// The extension is not a second client. It performs exactly one GET and
/// understands exactly the `{data, meta}` envelope that call returns — no
/// error taxonomy, no retries, no sources, no stats. Anything it cannot make
/// sense of leaves the widget showing what it already had.
enum TariffDayFetcher {

    /// One priced interval, as the API sends it.
    private struct Row: Decodable {
        let starts_at: String
        let ends_at: String
        let amount: String
        let amount_with_tax: String?
        let local_date: String?
        let local_start_time: String?
        let local_end_time: String?
        let hour_label: String?
    }

    private struct Envelope: Decodable {
        let data: [Row]
    }

    /// Fetches the day covering now from `baseUrl`, or nil.
    ///
    /// `nil` on anything unexpected: no network, a 503, a body in a shape this
    /// does not recognise. The caller keeps the previous day rather than
    /// blanking the widget over a backend hiccup.
    static func fetch(baseUrl: String, day: TariffDay) async -> TariffDay? {
        guard
            !baseUrl.isEmpty,
            var components = URLComponents(string: baseUrl + "/api/powerbills")
        else { return nil }

        components.queryItems = [
            URLQueryItem(name: "date", value: TariffCalendar.dayString()),
        ]
        guard let url = components.url else { return nil }

        var request = URLRequest(url: url)
        // The system gives an extension a short budget; a request that hangs
        // costs the whole timeline refresh.
        request.timeoutInterval = 15
        RequestSigner.sign(&request)

        guard
            let (body, response) = try? await URLSession.shared.data(for: request),
            let http = response as? HTTPURLResponse,
            (200..<300).contains(http.statusCode),
            let envelope = try? JSONDecoder().decode(Envelope.self, from: body),
            !envelope.data.isEmpty
        else { return nil }

        return assemble(envelope.data, like: day)
    }

    /// Turns API rows into a day, banded the same way Dart bands them.
    ///
    /// The words and the origin are carried over from `like` — the extension
    /// cannot translate and does not know which backend built the app.
    /// The price shown for `row`, as the app publishes it: with tax, the
    /// server's figure first and 21% on top of the pre-tax one otherwise, at
    /// three decimals. Banding stays on the pre-tax amount, as in the app.
    private static func shownWithTax(_ row: Row) -> String {
        let taxed = row.amount_with_tax.flatMap { $0.isEmpty ? nil : Decimal(string: $0) }
            ?? Decimal(string: row.amount).map { $0 * Decimal(string: "1.21")! }
        guard let taxed else { return row.amount }
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.minimumFractionDigits = 3
        formatter.maximumFractionDigits = 3
        formatter.minimumIntegerDigits = 1
        formatter.roundingMode = .halfUp
        return formatter.string(from: taxed as NSDecimalNumber) ?? row.amount
    }

    private static func assemble(_ rows: [Row], like previous: TariffDay) -> TariffDay? {
        let parser = ISO8601DateFormatter()
        parser.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        let plain = ISO8601DateFormatter()
        plain.formatOptions = [.withInternetDateTime]

        func instant(_ text: String) -> Date? {
            parser.date(from: text) ?? plain.date(from: text)
        }

        let amounts = rows.compactMap { Double($0.amount) }
        guard amounts.count == rows.count, let range = DayBanding.range(of: amounts)
        else { return nil }

        var slots: [TariffDay.Slot] = []
        for (index, row) in rows.enumerated() {
            guard
                let starts = instant(row.starts_at),
                let ends = instant(row.ends_at)
            else { return nil }

            let label = (row.hour_label?.isEmpty == false)
                ? row.hour_label!
                : "\(row.local_start_time ?? "")-\(row.local_end_time ?? "")"

            slots.append(
                TariffDay.Slot(
                    s: Int(starts.timeIntervalSince1970 * 1000),
                    e: Int(ends.timeIntervalSince1970 * 1000),
                    l: label,
                    a: shownWithTax(row),
                    b: DayBanding.band(for: amounts[index], in: range),
                    h: DayBanding.height(for: amounts[index], in: range)
                )
            )
        }
        slots.sort { $0.s < $1.s }

        let keepsTomorrow = startsAfter(previous.tomorrow, end: slots.last?.e)

        return TariffDay(
            day: rows.first?.local_date ?? previous.day,
            unit: previous.unit,
            slots: slots,
            at: Int(Date().timeIntervalSince1970 * 1000),
            labels: previous.labels,
            empty: previous.empty,
            cheapest: previous.cheapest,
            api: previous.api,
            dec: previous.dec,
            tomorrow: keepsTomorrow ? previous.tomorrow : nil,
            tomorrowDay: keepsTomorrow ? previous.tomorrowDay : nil
        )
    }

    /// Whether `tomorrow` starts at or after `end`.
    ///
    /// A fetched day replaces today only, and the tomorrow the app last
    /// published is carried over rather than guessed at, but only while it is
    /// still the day after. Once midnight has passed it is the fetched day
    /// itself, and keeping it would offer to flip to a day already showing.
    private static func startsAfter(_ tomorrow: [TariffDay.Slot]?, end: Int?) -> Bool {
        guard let start = tomorrow?.map(\.s).min(), let end else { return false }
        return start >= end
    }
}
