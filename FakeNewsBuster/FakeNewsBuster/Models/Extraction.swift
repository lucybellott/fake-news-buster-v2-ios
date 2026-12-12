import Foundation

struct Extraction: Decodable {
    let claims: [Claim]
    let hasOpinions: Bool
}
