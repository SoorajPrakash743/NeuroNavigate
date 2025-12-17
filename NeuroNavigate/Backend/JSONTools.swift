import Foundation

enum JSONTools {
    /// Extracts the first complete JSON object from text
    static func extractFirstJSONObject(from text: String) -> String? {
        guard let start = text.firstIndex(of: "{") else { return nil }
        var depth = 0
        var idx = start
        while idx < text.endIndex {
            let ch = text[idx]
            if ch == "{" { depth += 1 }
            if ch == "}" {
                depth -= 1
                if depth == 0 {
                    return String(text[start...idx])
                }
            }
            idx = text.index(after: idx)
        }
        return nil
    }
    
    /// Extracts the "response.text" field from Yelp AI API response
    /// The API returns: { "response": { "text": "{ ... JSON string ... }" }, ... }
    static func extractYelpResponseText(from rawResponse: String) -> String? {
        guard let data = rawResponse.data(using: .utf8) else { return nil }
        
        do {
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
               let response = json["response"] as? [String: Any],
               let text = response["text"] as? String {
                return text
            }
        } catch {
            print("[JSONTools] Failed to parse Yelp response wrapper: \(error)")
        }
        
        return nil
    }
}