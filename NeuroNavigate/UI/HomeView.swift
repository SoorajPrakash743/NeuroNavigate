import SwiftUI

struct HomeView: View {
    @ObservedObject var session: AppSession
    var onCreateProfile: () -> Void
    var onManageProfiles: () -> Void

    @State private var homeRoute: HomeRoute? = nil

    var body: some View {
        ZStack {
            Color(red: 0.956, green: 0.961, blue: 0.965) // #f3f4f6
                .ignoresSafeArea()

            VStack(spacing: 0) {
                StatusBar()

                // Header
                VStack(spacing: 0) {
                    Text("NeuroNavigate")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(red: 0.04, green: 0.04, blue: 0.04))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                    
                    Divider()
                        .background(Color(red: 0.82, green: 0.84, blue: 0.86))
                }
                .frame(height: 34.5)
                .background(Color.white)

                ScrollView {
                    VStack(alignment: .leading, spacing: 8) {
                        // Profile Creation CTA (when no profile)
                        if session.activeProfile == nil {
                            Button(action: onCreateProfile) {
                                VStack(alignment: .leading, spacing: 0) {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("Build Your First Child Profile!")
                                            .font(.system(size: 14, weight: .regular))
                                            .foregroundColor(Color(red: 0.063, green: 0.063, blue: 0.063))
                                        
                                        Text("This helps us provide more personalized finds!")
                                            .font(.system(size: 12, weight: .regular))
                                            .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(9)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.white)
                                .cornerRadius(10)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color(red: 0.9, green: 0.91, blue: 0.92), lineWidth: 1)
                                )
                                .shadow(color: Color.black.opacity(0.05), radius: 1, x: 0, y: 1)
                            }
                            .padding(.horizontal, 10)
                            .padding(.top, 10)
                        }
                        
                        // Profile Card (when profile exists)
                        if let profile = session.activeProfile {
                            VStack(spacing: 0) {
                                HStack(spacing: 0) {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("Planning for:")
                                            .font(.system(size: 12, weight: .regular))
                                            .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
                                        
                                        Text(profile.name)
                                            .font(.system(size: 14, weight: .regular))
                                            .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                                    }
                                    
                                    Spacer()
                                    
                                    Button(action: onManageProfiles) {
                                        HStack(spacing: 6) {
                                            Text("Switch")
                                                .font(.system(size: 12, weight: .regular))
                                            Image(systemName: "chevron.down")
                                                .font(.system(size: 9, weight: .semibold))
                                        }
                                        .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
                                        .padding(.horizontal, 13)
                                        .padding(.vertical, 5)
                                        .border(Color(red: 0.902, green: 0, blue: 0.043), width: 1)
                                        .cornerRadius(10)
                                    }
                                }
                                .padding(9)
                            }
                            .frame(height: 59)
                            .background(Color.white)
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color(red: 0.9, green: 0.91, blue: 0.92), lineWidth: 1)
                            )
                            .shadow(color: Color.black.opacity(0.05), radius: 1, x: 0, y: 1)
                            .padding(.horizontal, 10)
                            .padding(.top, 10)
                        }

                        // Main CTA Buttons
                        VStack(spacing: 6) {
                            Button(action: { homeRoute = .mood }) {
                                HStack(spacing: 8) {
                                    Image(systemName: "fork.knife")
                                        .font(.system(size: 16, weight: .semibold))
                                    Text("Discover Restaurants")
                                        .font(.system(size: 12, weight: .regular))
                                    Spacer()
                                }
                                .frame(height: 32)
                                .frame(maxWidth: .infinity)
                                .foregroundColor(.white)
                                .background(Color(red: 0.902, green: 0, blue: 0.043))
                                .cornerRadius(10)
                            }

                            Button(action: { homeRoute = .buildItinerary }) {
                                HStack(spacing: 8) {
                                    Image(systemName: "calendar")
                                        .font(.system(size: 16, weight: .semibold))
                                    Text("Build an Itinerary")
                                        .font(.system(size: 12, weight: .regular))
                                    Spacer()
                                }
                                .frame(height: 34)
                                .frame(maxWidth: .infinity)
                                .foregroundColor(Color(red: 0.12, green: 0.16, blue: 0.22))
                                .background(Color.white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                                )
                                .cornerRadius(10)
                            }
                        }
                        .padding(.horizontal, 10)

                        Spacer(minLength: 40)
                    }
                    .padding(.top, 10)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationDestination(item: $homeRoute) { route in
            switch route {
            case .mood:
                MoodSelectionView(
                    session: session,
                    onNext: { mood in
                        // Store mood for search
                        homeRoute = .findRestaurant
                    },
                    onSkip: {
                        homeRoute = .findRestaurant
                    }
                )
            case .findRestaurant:
                FindRestaurantView(session: session)
            case .buildItinerary:
                BuildItineraryView(session: session)
            }
        }
    }
}

// MARK: - Activity Item Row
private struct ActivityItemRow: View {
    let icon: String
    let title: String
    let description: String
    let duration: String
    let tag: String

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
                    .frame(width: 16, height: 16)
                    .padding(.top, 2)

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))

                    Text(description)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))

                    HStack(spacing: 8) {
                        HStack(spacing: 4) {
                            Image(systemName: "clock.fill")
                                .font(.system(size: 12, weight: .regular))
                                .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
                            Text(duration)
                                .font(.system(size: 12, weight: .regular))
                                .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
                        }

                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 12, weight: .regular))
                                .foregroundColor(Color(red: 0.11, green: 0.22, blue: 0.56))
                            Text(tag)
                                .font(.system(size: 12, weight: .regular))
                                .foregroundColor(Color(red: 0.11, green: 0.22, blue: 0.56))
                        }
                        .padding(.horizontal, 11)
                        .padding(.vertical, 2)
                        .background(Color(red: 0.94, green: 0.96, blue: 1.0))
                        .cornerRadius(4)

                        Spacer()
                    }
                    .padding(.top, 2)
                }
            }
            .frame(height: 65)
        }
    }
}

// MARK: - Recent Activity Row
private struct RecentActivityRow: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(Color(red: 0.9, green: 0.91, blue: 0.92))
                .frame(width: 40, height: 40)
                .background(Color(red: 0.9, green: 0.91, blue: 0.92))
                .cornerRadius(10)

            VStack(alignment: .leading, spacing: 0) {
                Text(title)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))

                Text(subtitle)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
            }

            Spacer()
        }
        .frame(height: 40)
    }
}

enum HomeRoute: Hashable, Identifiable {
    case mood
    case findRestaurant
    case buildItinerary

    var id: String {
        switch self {
        case .mood: return "mood"
        case .findRestaurant: return "findRestaurant"
        case .buildItinerary: return "buildItinerary"
        }
    }
}
