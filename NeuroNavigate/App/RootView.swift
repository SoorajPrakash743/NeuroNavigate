import SwiftUI

enum AppRoute: Hashable {
    case language
    case permissions
    case notifications
    case profileSelection
    case createProfile
    case editProfile(UUID)
    case home
    case savedPlaces
    case placeDetails(String)
    case restaurantDetails(String)
    case itineraryHub
    case itineraryDetails(UUID)
}

struct RootView: View {
    @State private var path: [AppRoute] = []
    @StateObject private var session = AppSession()

    var body: some View {
        NavigationStack(path: $path) {

            // ✅ Container inside NavigationStack
            ZStack {
                SplashView {
                    // Check if permissions are already granted
                    if session.locationEnabled {
                        // Skip onboarding, go directly to home
                        path.append(.home)
                    } else {
                        // Show onboarding flow starting with language
                        path.append(.language)
                    }
                }
            }
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .language:
                    LanguageView(session: session) {
                        path.append(.permissions)
                    }

                case .permissions:
                    PermissionsView(session: session) {
                        path.append(.notifications)
                    }

                case .notifications:
                    NotificationsView(session: session) {
                        path.append(.home)
                    }

                case .profileSelection:
                    ProfileSelectionView(session: session) {
                        path.append(.home)
                    } onCreateNew: {
                        path.append(.createProfile)
                    } onEdit: { id in                   // ✅ NEW
                        path.append(.editProfile(id))
                    }

                case .createProfile:
                    CreateProfileFlowView(session: session) {
                        // ✅ make sure we have an active profile and go Home
                        if session.activeProfile != nil {
                            path = [.home]
                        } else {
                            path = [.profileSelection]
                        }
                    }
                    
                case .editProfile(let id):
                    CreateProfileFlowView(session: session, editProfileID: id) {
                        path = [.home]   // or [.profileSelection] if you prefer
                    }

                case .home:
                    HomeView(
                        session: session,
                        onCreateProfile: { path.append(.createProfile) },
                        onManageProfiles: { path.append(.profileSelection) }   // optional, but useful
                    )
                
                case .savedPlaces:
                    SavedPlacesView(
                        session: session,
                        onNavigateToPlace: { place in
                            path.append(.placeDetails(place.id))
                        },
                        onNavigateToRestaurant: { restaurant in
                            path.append(.restaurantDetails(restaurant.id))
                        },
                        onCreatePlace: {}
                    )
                
                case .placeDetails(let placeId):
                    if let place = session.savedPlaces.first(where: { $0.id == placeId }) {
                        PlaceDetailsView(
                            session: session,
                            place: place,
                            onBack: { path.removeLast() },
                            onShare: {},
                            onReservation: {},
                            onAddItinerary: {}
                        )
                    } else {
                        EmptyView()
                    }
                
                case .restaurantDetails(let restaurantId):
                    if let restaurant = session.savedRestaurants.first(where: { $0.id == restaurantId }) {
                        RestaurantDetailView(
                            session: session,
                            restaurant: restaurant,
                            onBack: { path.removeLast() },
                            onShare: {},
                            onReservation: {},
                            onAddItinerary: {}
                        )
                    } else {
                        EmptyView()
                    }
                
                case .itineraryHub:
                    ItineraryHubView(
                        session: session,
                        onNavigateToItinerary: { itinerary in
                            path.append(.itineraryDetails(itinerary.id))
                        },
                        onCreateItinerary: {}
                    )
                
                case .itineraryDetails(let itineraryId):
                    if let itinerary = session.itineraries.first(where: { $0.id == itineraryId }) {
                        ItineraryDetailView(
                            session: session,
                            itinerary: itinerary,
                            onBack: { path.removeLast() },
                            onEdit: {},
                            onViewChildVersion: {}
                        )
                    } else {
                        EmptyView()
                    }
                }
            }
        }
    }
}
