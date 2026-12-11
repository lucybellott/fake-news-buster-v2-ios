struct Claim: Codable, Identifiable {
    let id: String
    let claim: String
    let originalSentence: String
    let verdict: Verdict
    let explanation: String
}
