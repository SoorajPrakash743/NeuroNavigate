import Foundation

// MARK: - Place Model
struct Place: Identifiable, Codable {
    let id: String
    let name: String
    let description: String
    let imageURL: String?
    let address: String
    let phone: String
    let hours: String
    let sensoryInsights: [String]
    let quietTimes: String?
}

// MARK: - Restaurant Model
struct Restaurant: Identifiable, Codable {
    let id: String
    let name: String
    let description: String
    let imageURL: String?
    let address: String
    let phone: String
    let hours: String
    let sensoryInsights: [String]
    let cuisineType: String
    let menuItems: [MenuItem]
    let reservationAvailable: Bool
    let quietTimes: String?
    
    struct MenuItem: Codable {
        let name: String
        let description: String
        let safeRating: Double
        let allergens: [String]
    }
}

// MARK: - Story Model
struct Story: Identifiable, Codable {
    let id: String
    let title: String
    let description: String
    let childProfileId: String
    let createdDate: Date
    let imageURL: String?
}
