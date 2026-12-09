import Foundation

/// Loads today's prices for the clip's screen.
///
/// A refresh that fails keeps the day already on screen rather than replacing
/// it with an error; only a first load that fails shows one.
@MainActor
final class ClipModel: ObservableObject {

    enum State: Equatable {
        case loading
        case ready(ClipDay)
        case failed
    }

    @Published private(set) var state: State = .loading

    func load() async {
        let hadDay = isReady
        if !hadDay { state = .loading }
        await ClipRegistration.ensure()
        do {
            state = .ready(try await ClipFetcher.today())
        } catch {
            if !hadDay { state = .failed }
        }
    }

    private var isReady: Bool {
        if case .ready = state { return true }
        return false
    }
}
