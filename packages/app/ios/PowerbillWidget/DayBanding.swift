import Foundation

/// The banding rules, in Swift.
///
/// ## This is a second implementation, and that is a liability
///
/// `PriceBand` and `DayRange` on the Dart side are the originals. This exists
/// only because a WidgetKit extension cannot run Dart, and it must produce
/// identical answers: the same prices banded two ways would show one colour in
/// the app and another on the home screen.
///
/// The constants below are asserted against the Dart ones by a test that reads
/// this file. If you change a threshold here, change it there, or that test
/// fails — which is the point of it.
enum DayBanding {
    /// How far from the average, as a fraction of the day's spread, a price
    /// must be before it stops counting as average.
    static let averageBand = 0.15

    /// How far above the average before it counts as the peak rather than
    /// merely expensive.
    static let peakBand = 0.40

    /// The shortest a chart bar may be drawn, so no hour disappears.
    static let minimumBar = 6

    /// The day's cheapest, dearest and mean price.
    struct Range {
        let min: Double
        let max: Double
        let average: Double

        var isFlat: Bool { max <= min }
    }

    static func range(of values: [Double]) -> Range? {
        guard let first = values.first else { return nil }
        var minimum = first
        var maximum = first
        var total = 0.0
        for value in values {
            minimum = Swift.min(minimum, value)
            maximum = Swift.max(maximum, value)
            total += value
        }
        return Range(
            min: minimum, max: maximum, average: total / Double(values.count)
        )
    }

    /// Which band `value` falls in. Mirrors `PriceBand.of`.
    static func band(for value: Double, in range: Range) -> String {
        let spread = range.max - range.min
        if spread <= 0 { return "average" }
        let deviation = (value - range.average) / spread
        if deviation <= -averageBand { return "cheap" }
        if deviation < averageBand { return "average" }
        if deviation < peakBand { return "above" }
        return "top"
    }

    /// The bar height, 0 to 100. Mirrors `DayRange.heightFor`.
    static func height(for value: Double, in range: Range) -> Int {
        if range.isFlat { return 60 }
        let position = (value - range.min) / (range.max - range.min)
        return minimumBar + Int((Double(100 - minimumBar) * position).rounded())
    }
}
