import Foundation

enum YelpAIServiceError: Error, CustomStringConvertible {
    case httpStatus(Int, String)
    case invalidResponse

    var description: String {
        switch self {
        case let .httpStatus(code, body): return "HTTP \(code): \(body)"
        case .invalidResponse: return "Invalid HTTP response"
        }
    }
}

/// Uses your request style:
/// URLRequest + JSONSerialization + URLSession.data(for:)
final class YelpAITransport {
    private let apiKey: String
    private let url = URL(string: "https://api.yelp.com/ai/chat/v2")!

    init(apiKey: String) {
        self.apiKey = apiKey
    }

    func send(parameters: [String: Any], timeout: TimeInterval = 60) async throws -> String {
        // JSONSerialization requires non-optional values
        let postData = try JSONSerialization.data(withJSONObject: parameters, options: [.prettyPrinted])
        
        let jsonString = String(decoding: postData, as: UTF8.self)
        print("[YelpAI] Request JSON:\n\(jsonString)")

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = timeout
        request.allHTTPHeaderFields = [
            "accept": "application/json",
            "content-type": "application/json",
            "authorization": "Bearer \(apiKey)"
        ]
        request.httpBody = postData
        
        print("[YelpAI] Request URL: \(url)")
        print("[YelpAI] Headers: \(request.allHTTPHeaderFields ?? [:])")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse else {
            throw YelpAIServiceError.invalidResponse
        }

        let body = String(decoding: data, as: UTF8.self)
        
        print("[YelpAI] Response Status: \(http.statusCode)")
        print("[YelpAI] Response Headers: \(http.allHeaderFields)")
        print("[YelpAI] Response Body:\n\(body)")

        guard (200...299).contains(http.statusCode) else {
            throw YelpAIServiceError.httpStatus(http.statusCode, body)
        }

        return body
    }
}