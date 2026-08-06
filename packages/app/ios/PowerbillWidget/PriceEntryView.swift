import SwiftUI
import WidgetKit

/// The small home-screen widget.
///
/// Reads top to bottom in one glance: which hour this is, what it costs, and
/// where that sits in the day. The band pill states the verdict in words so
/// nobody has to infer it from a colour, and the chart gives it context a
/// single number cannot.
struct PriceEntryView: View {
    let entry: PriceEntry

    var body: some View {
        if entry.isEmpty {
            VStack(spacing: 6) {
                Image(systemName: "bolt.slash")
                    .font(.title3)
                    .foregroundStyle(.tertiary)
                Text(entry.emptyLabel)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
            VStack(alignment: .leading, spacing: 0) {
                header
                Spacer(minLength: 4)
                price
                Spacer(minLength: 6)
                DayChart(slots: entry.slots, currentIndex: entry.currentIndex)
                    .frame(height: 30)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var header: some View {
        HStack(spacing: 4) {
            Text(entry.label)
                .font(.caption2.weight(.medium))
                .foregroundStyle(.secondary)
            Spacer(minLength: 2)
            Text(bandGlyph(entry.band))
                .font(.system(size: 9, weight: .bold))
            Text(entry.bandLabel)
                .font(.system(size: 10, weight: .semibold))
                .lineLimit(1)
        }
        .foregroundStyle(bandColour(entry.band))
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .background(
            Capsule().fill(bandColour(entry.band).opacity(0.14))
        )
        .fixedSize(horizontal: false, vertical: true)
    }

    private var price: some View {
        HStack(alignment: .firstTextBaseline, spacing: 3) {
            Text(entry.amount)
                // Tabular figures so the price does not jitter from one hour
                // to the next as the digits change width.
                .font(.system(size: 26, weight: .bold, design: .rounded))
                .monospacedDigit()
                .minimumScaleFactor(0.5)
                .lineLimit(1)
            Text(entry.unit)
                .font(.system(size: 10, weight: .medium))
                .foregroundStyle(.secondary)
        }
    }
}

/// The lock-screen and watch complication.
///
/// Renders monochrome, so the glyph is doing all the work here and the colour
/// is deliberately absent rather than washed out.
struct PriceAccessoryView: View {
    let entry: PriceEntry

    var body: some View {
        if entry.isEmpty {
            Text(entry.emptyLabel).font(.caption2)
        } else {
            VStack(alignment: .leading, spacing: 1) {
                Text("\(bandGlyph(entry.band)) \(entry.label)")
                    .font(.caption2)
                Text("\(entry.amount) \(entry.unit)")
                    .font(.headline)
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
        }
    }
}

extension View {
    /// iOS 17 requires a widget to declare its background through
    /// `containerBackground`, and renders it wrong without one. Earlier
    /// versions have no such API, so they get ordinary padding.
    ///
    /// ## What "glass" can mean out here
    ///
    /// Not the app's shader. A widget is SwiftUI rendered out of process by
    /// the system — no Flutter engine, no `liquid_glass_widgets`, no chance of
    /// running the same fragment shader. What it can do is ask for the
    /// system's own material, which is what Apple's widgets use and what the
    /// home screen is already compositing against the wallpaper.
    ///
    /// So the setting does not port the effect; it picks the platform's
    /// equivalent. `.ultraThinMaterial` lets the wallpaper through and stays
    /// legible over any of it, which an opaque `systemBackground` cannot.
    @ViewBuilder
    func widgetBackground(glass: Bool) -> some View {
        if #available(iOS 17.0, *) {
            if glass {
                containerBackground(for: .widget) {
                    Rectangle().fill(.ultraThinMaterial)
                }
            } else {
                containerBackground(for: .widget) { Color(.systemBackground) }
            }
        } else {
            padding()
        }
    }
}
