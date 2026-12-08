import StoreKit
import SwiftUI

/// The clip's one screen.
///
/// The App Store overlay that offers the full app comes up once the prices
/// are on screen, so the first thing anyone sees is the answer they came for
/// rather than an advert for it.
struct ClipView: View {
    @StateObject private var model = ClipModel()
    @State private var offerApp = false

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("PowerBill")
        }
        .task {
            await model.load()
            offerApp = true
        }
        .appStoreOverlay(isPresented: $offerApp) {
            SKOverlay.AppClipConfiguration(position: .bottom)
        }
    }

    @ViewBuilder
    private var content: some View {
        switch model.state {
        case .loading:
            ProgressView("Loading today's prices")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .failed:
            VStack(spacing: 16) {
                Image(systemName: "bolt.slash")
                    .font(.largeTitle)
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
                Text("Prices could not be loaded.")
                    .multilineTextAlignment(.center)
                Button("Try again") {
                    Task { await model.load() }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        case .ready(let day):
            TimelineView(.periodic(from: .now, by: 60)) { context in
                ClipDayList(
                    day: day,
                    now: context.date,
                    refresh: { await model.load() },
                    getApp: { offerApp = true }
                )
            }
        }
    }
}
