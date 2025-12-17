import Foundation

enum SensitivityLevel: String, Codable, CaseIterable { case low, medium, high }
enum NoiseLevel: String, Codable, CaseIterable { case veryLow, low, medium, high }
enum WaitTolerance: String, Codable, CaseIterable { case short, medium, long }
enum RoutinePreference: String, Codable, CaseIterable { case strictRoutine, flexibleRoutine, mixed }
enum CommunicationMode: String, Codable, CaseIterable { case verbal, semiVerbal, nonVerbal }

enum SeatingPref: String, Codable, CaseIterable {
    case booth, corner, awayFromKitchen, outdoor, noPreference
}

enum DietaryRule: String, Codable, CaseIterable {
    case vegetarian, halal, glutenFree, nutFree, dairyFree, none
}

struct ChildProfile: Codable, Identifiable, Equatable {
    var id: UUID = UUID()

    // Basics
    var name: String
    var avatarIndex: Int
    
    // Languages (store as codes like "en", "ta", "hi")
    var languageCode: String
    var translationNeeded: Bool

    // Sensory
    var noiseSensitivity: NoiseLevel
    var lightingSensitivity: SensitivityLevel
    var triggers: [String]              // e.g. ["Loud crowds", "Strong smells"]

    // Food
    var safeFoods: [String]
    var foodAversions: [String]
    var culturalFoodComfort: [String]   // e.g. ["Indian", "Mexican"]
    var dietaryRestrictions: [DietaryRule]
    var allergies: [String]

    // Communication & language
    var communication: CommunicationMode

    // Predictability / routine
    var routinePreference: RoutinePreference
    var waitTolerance: WaitTolerance
    var seatingPreference: SeatingPref

    // Metadata
    var createdAt: Date = Date()
    var updatedAt: Date = Date()
}
