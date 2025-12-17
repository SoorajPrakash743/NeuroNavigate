import SwiftUI
import Foundation
import Combine
import CoreLocation
import UserNotifications

@MainActor
final class AppSession: NSObject, ObservableObject {
    // Local profile store
    private let repo = ProfileRepository()
    private let locationManager = CLLocationManager()
    
    // Profiles
    @Published var profiles: [ChildProfile] = []
    @Published var activeProfile: ChildProfile?

    // Location
    @Published var latitude: Double = 37.7749 // Default to SF for testing if location not available
    @Published var longitude: Double = -122.4194
    @Published var areaLabel: String = "San Francisco, CA"
    @Published var locationPermissionStatus: CLAuthorizationStatus = .notDetermined
    @Published var locationEnabled: Bool = false

    // Notifications
    @Published var notificationPermissionStatus: UNAuthorizationStatus = .notDetermined
    @Published var notificationsEnabled: Bool = false

    // Language
    @Published var selectedLanguage: String = "en"
    @Published var translationNeeded: Bool = false

    // Places and restaurants
    @Published var savedPlaces: [Place] = []
    @Published var savedRestaurants: [Restaurant] = []
    @Published var recentStories: [Story] = []
    @Published var itineraries: [Itinerary] = []

    // Yelp AI services
    @Published var apiError: String?

    var yelp: YelpAIServices? = nil

    override init() {
        super.init()
        profiles = repo.loadAll()
        print("[AppSession] Loaded \(profiles.count) profiles from storage")
        activeProfile = profiles.first
        print("[AppSession] Active profile set to: \(activeProfile?.name ?? "None (general search mode)")")
        configureYelp()
        setupLocationManager()
        checkPermissionStatuses()
    }

    private func setupLocationManager() {
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.distanceFilter = 10 // Update when user moves 10 meters
        print("[Location] Manager setup complete")
    }

    func checkPermissionStatuses() {
        // Check location permission status
        locationPermissionStatus = locationManager.authorizationStatus
        locationEnabled = locationPermissionStatus == .authorizedWhenInUse || locationPermissionStatus == .authorizedAlways

        // Check notification permission status
        Task {
            let settings = await UNUserNotificationCenter.current().notificationSettings()
            await MainActor.run {
                notificationPermissionStatus = settings.authorizationStatus
                notificationsEnabled = settings.authorizationStatus == .authorized
            }
        }
    }

    func requestLocationPermission() {
        print("[Location] Requesting location permission...")
        locationManager.requestWhenInUseAuthorization()
    }

    func requestNotificationPermission(completion: @escaping (Bool) -> Void) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            DispatchQueue.main.async {
                self.notificationsEnabled = granted
                completion(granted)
            }
        }
    }

    func configureYelp() {
        let key = Bundle.main.object(forInfoDictionaryKey: "YELP_API_KEY") as? String ?? ""
        print("[AppSession] Yelp API Key configured: \(key.isEmpty ? "MISSING" : "Found ✓")")
        if !key.isEmpty {
            let transport = YelpAITransport(apiKey: key)
            self.yelp = YelpAIServices(transport: transport)
            print("[AppSession] Yelp services initialized")
        } else {
            print("[AppSession] WARNING: Yelp API key is empty or missing from Info.plist")
        }
    }

    func reloadProfiles() {
        profiles = repo.loadAll()
        if activeProfile == nil { activeProfile = profiles.first }
    }

    func saveProfile(_ profile: ChildProfile) {
        if let idx = profiles.firstIndex(where: { $0.id == profile.id }) {
            profiles[idx] = profile
        } else {
            profiles.append(profile)
        }
        activeProfile = profile
    }
}

// MARK: - CLLocationManagerDelegate
extension AppSession: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        DispatchQueue.main.async {
            self.locationPermissionStatus = manager.authorizationStatus
            self.locationEnabled = manager.authorizationStatus == .authorizedWhenInUse || manager.authorizationStatus == .authorizedAlways
            
            print("[Location] Authorization changed: \(manager.authorizationStatus.rawValue), Enabled: \(self.locationEnabled)")

            if self.locationEnabled {
                print("[Location] Permission granted, starting location updates...")
                manager.startUpdatingLocation()
            }
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        DispatchQueue.main.async {
            self.latitude = location.coordinate.latitude
            self.longitude = location.coordinate.longitude
            
            // Update area label with coordinates
            let lat = String(format: "%.4f", location.coordinate.latitude)
            let lon = String(format: "%.4f", location.coordinate.longitude)
            self.areaLabel = "Lat: \(lat), Lon: \(lon)"
            
            print("[Location] Updated: \(lat), \(lon)")
        }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("[Location] ERROR: \(error.localizedDescription)")
    }
}
