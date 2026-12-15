struct Claim: Codable, Identifiable, Equatable {
    let id: String
    let claim: String
    let originalSentence: String
    let verdict: Verdict
    let summary: String
    let explanation: String
}
