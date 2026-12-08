import Foundation

/// Fetches today's prices for the App Clip.
///
/// The same GET the home screen widget falls back on, and nothing more: the
/// clip has no stored day and no account. It signs the request like the app
/// does, see RequestSigner, so it keeps working once the API requires it.
enum ClipFetcher {

    enum Failure: Error {
        case notConfigured
        case unavailable
    }

    private struct Row: Decodable {
        let starts_at: String
        let ends_at: String
        let amount: String
        let amount_with_tax: String?
        let local_start_time: String?
        let local_end_time: String?
        let hour_label: String?
    }

    private struct Envelope: Decodable {
        let data: [Row]
    }

    /// The service host, written into the clip's Info.plist at build time
    /// from the same define the app is built with.
    static var baseUrl: String {
        (Bundle.main.object(forInfoDictionaryKey: "PowerbillApiBaseUrl") as? String) ?? ""
    }

    static func today() async throws -> ClipDay {
        let base = baseUrl
        guard
            base.hasPrefix("https://"),
            var components = URLComponents(string: base + "/api/powerbills")
        else { throw Failure.notConfigured }

        components.queryItems = [URLQueryItem(name: "date", value: madridDate())]
        guard let url = components.url else { throw Failure.notConfigured }

        var request = URLRequest(url: url)
        request.timeoutInterval = 15
        RequestSigner.sign(&request)

        let (body, response) = try await URLSession.shared.data(for: request)
        guard
            let http = response as? HTTPURLResponse,
            (200..<300).contains(http.statusCode),
            let envelope = try? JSONDecoder().decode(Envelope.self, from: body),
            let day = assemble(envelope.data)
        else { throw Failure.unavailable }
        return day
    }

    /// Today where the tariff is published. The backend still decides which
    /// tariff day this is; the date is only the question it is asked.
    private static func madridDate() -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(identifier: "Europe/Madrid")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }

    private static func assemble(_ rows: [Row]) -> ClipDay? {
        let precise = ISO8601DateFormatter()
        precise.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        let plain = ISO8601DateFormatter()
        plain.formatOptions = [.withInternetDateTime]

        func instant(_ text: String) -> Date? {
            precise.date(from: text) ?? plain.date(from: text)
        }

        let amounts = rows.compactMap { Double($0.amount) }
        guard
            !rows.isEmpty,
            amounts.count == rows.count,
            let range = DayBanding.range(of: amounts)
        else { return nil }

        var hours: [ClipHour] = []
        for (index, row) in rows.enumerated() {
            guard
                let start = instant(row.starts_at),
                let end = instant(row.ends_at),
                let pretax = Decimal(string: row.amount)
            else { return nil }

            let taxed = row.amount_with_tax.flatMap { $0.isEmpty ? nil : Decimal(string: $0) }
                ?? pretax * Decimal(string: "1.21")!
            let label = (row.hour_label?.isEmpty == false)
                ? row.hour_label!
                : "\(row.local_start_time ?? "")-\(row.local_end_time ?? "")"

            hours.append(ClipHour(
                id: index,
                start: start,
                end: end,
                label: label,
                price: taxed,
                band: DayBanding.band(for: amounts[index], in: range)
            ))
        }
        return ClipDay(hours: hours.sorted { $0.start < $1.start })
    }
}
