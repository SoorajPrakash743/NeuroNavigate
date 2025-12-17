import Foundation

struct Itinerary: Codable, Identifiable {
    var id: UUID = UUID()
    var title: String
    var childName: String
    var area: String
    var dateISO: String
    var stops: [Stop]
    var notes: [String]
    
    // Exclude 'id' from JSON decoding - it's auto-generated
    enum CodingKeys: String, CodingKey {
        case title, childName, area, dateISO, stops, notes
    }

    struct Stop: Codable, Identifiable {
        var id: UUID = UUID()
        var type: String               // "restaurant" | "break" | "activity"
        var name: String
        var recommendedTime: String    // "4:00 PM–5:15 PM"
        var whyThisTime: String
        var sensoryRisks: [String]
        var mitigation: [String]
        var address: String?           // Location address
        var phone: String?             // Contact phone number
        var hours: String?             // Operating hours
        
        // Exclude 'id' from JSON decoding - it's auto-generated
        enum CodingKeys: String, CodingKey {
            case type, name, recommendedTime, whyThisTime, sensoryRisks, mitigation, address, phone, hours
        }
    }
}