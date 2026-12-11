import Foundation
import Observation

@Observable
final class HomeViewModel {
    enum State {
        case idle
        case checking
        case finished([Claim])
        case failed(String)
    }

    static let characterLimit = 20_000

    var text = ""
    private(set) var state = State.idle

    private let client: ClaimsClient
    private var task: Task<Void, Never>?

    init(client: ClaimsClient = ClaimsClient()) {
        self.client = client
    }

    var characterCount: Int { text.utf16.count }
    var isTooLong: Bool { characterCount > Self.characterLimit }
    var canCheck: Bool { !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isTooLong }

    var isChecking: Bool {
        if case .checking = state { true } else { false }
    }

    var failureMessage: String? {
        if case .failed(let message) = state { message } else { nil }
    }

    func check() {
        guard canCheck, !isChecking else { return }
        state = .checking
        let text = text

        task = Task {
            do {
                let claims = try await client.extractClaims(from: text)
                guard !Task.isCancelled else { return }
                state = .finished(claims)
                print(claims) // TEMPORARY: until the Results screen exists.
            } catch {
                guard !Task.isCancelled else { return }
                state = .failed(error.localizedDescription)
            }
        }
    }

    func cancel() {
        task?.cancel()
        task = nil
        state = .idle
    }

    func dismissFailure() {
        state = .idle
    }
}
