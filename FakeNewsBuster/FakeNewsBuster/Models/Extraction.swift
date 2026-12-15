import Foundation

struct Extraction: Decodable, Equatable {
    let claims: [Claim]
    let hasOpinions: Bool
}
