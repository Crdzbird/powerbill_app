import SwiftUI

/// How a band is shown: a word and a symbol as well as a colour, so the band
/// never rests on colour alone. The words are the app's own.
enum ClipBands {
    static func word(_ band: String) -> LocalizedStringKey {
        switch band {
        case "cheap": return "Low"
        case "above": return "High"
        case "top": return "Peak"
        default: return "Average"
        }
    }

    static func symbol(_ band: String) -> String {
        switch band {
        case "cheap": return "arrow.down.circle.fill"
        case "above": return "arrow.up.circle.fill"
        case "top": return "exclamationmark.circle.fill"
        default: return "equal.circle.fill"
        }
    }

    static func colour(_ band: String) -> Color {
        switch band {
        case "cheap": return .green
        case "above": return .orange
        case "top": return .red
        default: return .secondary
        }
    }
}

/// A band as a symbol and its word, in the band's colour.
struct ClipBandLabel: View {
    let band: String

    var body: some View {
        Label {
            Text(ClipBands.word(band))
        } icon: {
            Image(systemName: ClipBands.symbol(band))
        }
        .font(.subheadline.weight(.semibold))
        .foregroundStyle(ClipBands.colour(band))
    }
}

/// Prices as the clip writes them: three decimals in the reader's own
/// number format, then the unit.
enum ClipFormat {
    static func price(_ value: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.locale = .current
        formatter.minimumFractionDigits = 3
        formatter.maximumFractionDigits = 3
        formatter.minimumIntegerDigits = 1
        formatter.roundingMode = .halfUp
        let number = formatter.string(from: value as NSDecimalNumber) ?? "\(value)"
        return "\(number) €/kWh"
    }
}
