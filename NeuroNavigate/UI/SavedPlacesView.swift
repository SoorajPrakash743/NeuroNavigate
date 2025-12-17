import SwiftUI

struct SavedPlacesView: View {
    @ObservedObject var session: AppSession
    @State private var activeTab = "Saved"
    var onNavigateToPlace: (Place) -> Void
    var onNavigateToRestaurant: (Restaurant) -> Void
    var onCreatePlace: () -> Void
    
    var body: some View {
        ZStack {
            Color(red: 0.956, green: 0.961, blue: 0.965)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                StatusBar()
                
                // Header
                VStack(alignment: .leading, spacing: 4) {
                    Text("Saved Places")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                .padding(.top, 20)
                .padding(.bottom, 16)
                
                // Content
                if session.recentStories.isEmpty && session.savedPlaces.isEmpty {
                    EmptyStateView(
                        icon: "bookmark",
                        title: "No Saved Places Yet",
                        description: "Find places and save them for later",
                        buttonText: "Find Places",
                        action: onCreatePlace
                    )
                } else {
                    ScrollView {
                        VStack(spacing: 20) {
                            // Recent Stories Section
                            if !session.recentStories.isEmpty {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text("Your Recent Stories")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                        .padding(.horizontal, 24)
                                    
                                    ScrollView(.horizontal, showsIndicators: false) {
                                        HStack(spacing: 12) {
                                            ForEach(session.recentStories) { story in
                                                StoryCard(story: story)
                                                    .frame(width: 140)
                                            }
                                        }
                                        .padding(.horizontal, 24)
                                    }
                                }
                            }
                            
                            // Saved Places Section
                            if !session.savedPlaces.isEmpty {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text("Saved Places")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                        .padding(.horizontal, 24)
                                    
                                    VStack(spacing: 12) {
                                        ForEach(session.savedPlaces) { place in
                                            PlaceCard(place: place) {
                                                onNavigateToPlace(place)
                                            }
                                        }
                                    }
                                    .padding(.horizontal, 24)
                                }
                            }
                            
                            // Saved Restaurants Section
                            if !session.savedRestaurants.isEmpty {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text("Saved Restaurants")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                        .padding(.horizontal, 24)
                                    
                                    VStack(spacing: 12) {
                                        ForEach(session.savedRestaurants) { restaurant in
                                            RestaurantCard(restaurant: restaurant) {
                                                onNavigateToRestaurant(restaurant)
                                            }
                                        }
                                    }
                                    .padding(.horizontal, 24)
                                }
                            }
                        }
                        .padding(.vertical, 12)
                    }
                }
                
                Spacer()
                
                NavigationBar(activeTab: activeTab) { newTab in
                    activeTab = newTab
                }
            }
        }
        .navigationBarHidden(true)
    }
}

// MARK: - Story Card
struct StoryCard: View {
    let story: Story
    
    var body: some View {
        CardView {
            VStack(spacing: 8) {
                if let imageURL = story.imageURL {
                    AsyncImage(url: URL(string: imageURL)) { phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(height: 80)
                                .clipped()
                        } else {
                            Color(red: 0.92, green: 0.92, blue: 0.92)
                                .frame(height: 80)
                        }
                    }
                } else {
                    Color(red: 0.92, green: 0.92, blue: 0.92)
                        .frame(height: 80)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(story.title)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .lineLimit(1)
                    
                    Button(action: {}) {
                        Text("Read")
                            .font(.system(size: 10, weight: .regular))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 20)
                            .background(Color(red: 0.902, green: 0, blue: 0.043))
                            .cornerRadius(4)
                    }
                }
                .padding(8)
            }
        }
    }
}

// MARK: - Place Card
struct PlaceCard: View {
    let place: Place
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            CardView {
                HStack(spacing: 12) {
                    if let imageURL = place.imageURL {
                        AsyncImage(url: URL(string: imageURL)) { phase in
                            if let image = phase.image {
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
                                    .clipped()
                            } else {
                                Color(red: 0.92, green: 0.92, blue: 0.92)
                                    .frame(width: 60, height: 60)
                            }
                        }
                    } else {
                        Color(red: 0.92, green: 0.92, blue: 0.92)
                            .frame(width: 60, height: 60)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(place.name)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        
                        Text(place.address)
                            .font(.system(size: 11, weight: .regular))
                            .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                }
                .padding(12)
            }
        }
    }
}

// MARK: - Restaurant Card
struct RestaurantCard: View {
    let restaurant: Restaurant
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            CardView {
                HStack(spacing: 12) {
                    if let imageURL = restaurant.imageURL {
                        AsyncImage(url: URL(string: imageURL)) { phase in
                            if let image = phase.image {
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
                                    .clipped()
                            } else {
                                Color(red: 0.92, green: 0.92, blue: 0.92)
                                    .frame(width: 60, height: 60)
                            }
                        }
                    } else {
                        Color(red: 0.92, green: 0.92, blue: 0.92)
                            .frame(width: 60, height: 60)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(restaurant.name)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        
                        Text(restaurant.cuisineType)
                            .font(.system(size: 11, weight: .regular))
                            .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                    }
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                }
                .padding(12)
            }
        }
    }
}

#Preview {
    SavedPlacesView(
        session: AppSession(),
        onNavigateToPlace: { _ in },
        onNavigateToRestaurant: { _ in },
        onCreatePlace: {}
    )
}
