import Foundation

struct ClaimsClient {
    var baseURL = APIConfig.baseURL
    var session = URLSession.shared

    func extractClaims(from text: String) async throws -> [Claim] {
        var request = URLRequest(url: baseURL.appending(path: "claims/extract"))
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(ExtractRequest(text: text))

        let (data, response) = try await session.data(for: request)

        guard let response = response as? HTTPURLResponse else { throw ClaimsError.invalidResponse }
        guard response.statusCode == 200 else {
            guard let failure = try? JSONDecoder().decode(ErrorResponse.self, from: data) else { throw ClaimsError.invalidResponse }
            throw ClaimsError.api(code: failure.code, message: failure.error)
        }

        return try JSONDecoder().decode(ExtractResponse.self, from: data).claims
    }
}

enum ClaimsError: LocalizedError {
    case api(code: String, message: String)
    case invalidResponse

    var errorDescription: String? {
        switch self {
        case .api(_, let message): message
        case .invalidResponse: "The server sent an unexpected response."
        }
    }
}

private struct ExtractRequest: Encodable {
    let text: String
}

private struct ExtractResponse: Decodable {
    let claims: [Claim]
}

private struct ErrorResponse: Decodable {
    let error: String
    let code: String
}
