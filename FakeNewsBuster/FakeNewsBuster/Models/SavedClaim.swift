import Foundation
import SwiftData

@Model
final class SavedClaim {
    var claimID: String
    var date: Date
    var text: String
    var originalSentence: String
    var verdict: Verdict
    var summary: String
    var explanation: String

    init(claim: Claim, date: Date = .now) {
        self.claimID = claim.id
        self.date = date
        self.text = claim.claim
        self.originalSentence = claim.originalSentence
        self.verdict = claim.verdict
        self.summary = claim.summary
        self.explanation = claim.explanation
    }

    var claim: Claim {
        Claim(id: claimID, claim: text, originalSentence: originalSentence, verdict: verdict, summary: summary, explanation: explanation)
    }
}
