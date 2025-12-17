import SwiftUI

struct RestaurantDetailView: View {
    @ObservedObject var session: AppSession
    let restaurant: Restaurant
    var onBack: () -> Void
    var onShare: () -> Void
    var onReservation: () -> Void
    var onAddItinerary: () -> Void
    
    var body: some View {
        ZStack {
            Color(red: 0.956, green: 0.961, blue: 0.965)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: onBack) {
                        Image(systemName: "arrow.left")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                    }
                    
                    Spacer()
                    
                    Text(restaurant.name)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                    
                    Spacer()
                    
                    // Invisible spacer to balance header
                    Image(systemName: "arrow.left")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.clear)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 14)
                .background(Color.white)
                
                ScrollView {
                    VStack(spacing: 12) {
                        // Hero Image Placeholder
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(red: 0.9, green: 0.91, blue: 0.92))
                            .frame(height: 140)
                            .padding(.horizontal, 16)
                            .padding(.top, 16)
                        
                        // Sensory Insights Card
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Sensory Insights")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                            
                            // Green pill - Quiet atmosphere
                            SensoryInsightPill(
                                emoji: "🔇",
                                text: "Quiet atmosphere",
                                backgroundColor: Color(red: 0.86, green: 0.95, blue: 0.88), // Light green
                                textColor: Color(red: 0.13, green: 0.37, blue: 0.22)
                            )
                            
                            // Yellow pill - Warm, low lighting
                            SensoryInsightPill(
                                emoji: "💡",
                                text: "Warm, low lighting",
                                backgroundColor: Color(red: 1.0, green: 0.97, blue: 0.85), // Light yellow
                                textColor: Color(red: 0.47, green: 0.35, blue: 0.1)
                            )
                            
                            // Blue pill - Short wait time
                            SensoryInsightPill(
                                emoji: "⏱",
                                text: "Short wait time (5-10 min)",
                                backgroundColor: Color(red: 0.87, green: 0.93, blue: 1.0), // Light blue
                                textColor: Color(red: 0.16, green: 0.33, blue: 0.53)
                            )
                        }
                        .padding(16)
                        .background(Color.white)
                        .cornerRadius(12)
                        .padding(.horizontal, 16)
                        
                        // Menu Analysis Card
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Menu Analysis")
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                                
                                Text("\(restaurant.menuItems.filter { $0.safeRating >= 80 }.count) safe foods, \(restaurant.menuItems.filter { $0.safeRating < 80 }.count) to try")
                                    .font(.system(size: 13, weight: .regular))
                                    .foregroundColor(Color(red: 0.42, green: 0.45, blue: 0.51))
                            }
                            
                            Spacer()
                            
                            HStack(spacing: 8) {
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(Color(red: 0.6, green: 0.65, blue: 0.7))
                                
                                // Circular progress indicator
                                ZStack {
                                    Circle()
                                        .stroke(Color(red: 0.9, green: 0.91, blue: 0.92), lineWidth: 3)
                                    
                                    Circle()
                                        .trim(from: 0, to: 0.6)
                                        .stroke(Color(red: 0.33, green: 0.61, blue: 0.93), lineWidth: 3)
                                        .rotationEffect(.degrees(-90))
                                }
                                .frame(width: 28, height: 28)
                            }
                        }
                        .padding(16)
                        .background(Color.white)
                        .cornerRadius(12)
                        .padding(.horizontal, 16)
                        
                        // Quiet Times Card
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Quiet Times")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                            
                            Text(restaurant.quietTimes ?? "Quietest: 2-4 PM weekdays")
                                .font(.system(size: 13, weight: .regular))
                                .foregroundColor(Color(red: 0.42, green: 0.45, blue: 0.51))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(16)
                        .background(Color.white)
                        .cornerRadius(12)
                        .padding(.horizontal, 16)
                        
                        // Contact Info Card
                        VStack(alignment: .leading, spacing: 0) {
                            // Address - Tappable to open Maps
                            Button(action: {
                                openInMaps(address: restaurant.address)
                            }) {
                                HStack(spacing: 12) {
                                    Image(systemName: "mappin.and.ellipse")
                                        .font(.system(size: 16))
                                        .foregroundColor(Color(red: 0.6, green: 0.2, blue: 0.2))
                                        .frame(width: 24)
                                    
                                    Text(restaurant.address)
                                        .font(.system(size: 14, weight: .regular))
                                        .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                                    
                                    Spacer()
                                    
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundColor(Color(red: 0.7, green: 0.7, blue: 0.7))
                                }
                            }
                            .padding(.vertical, 12)
                            
                            Divider()
                            
                            // Hours
                            HStack(spacing: 12) {
                                Image(systemName: "clock")
                                    .font(.system(size: 16))
                                    .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.55))
                                    .frame(width: 24)
                                
                                Text(restaurant.hours)
                                    .font(.system(size: 14, weight: .regular))
                                    .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                            }
                            .padding(.vertical, 12)
                            
                            Divider()
                            
                            // Phone - Tappable to call
                            Button(action: {
                                callPhone(number: restaurant.phone)
                            }) {
                                HStack(spacing: 12) {
                                    Image(systemName: "phone.fill")
                                        .font(.system(size: 16))
                                        .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.55))
                                        .frame(width: 24)
                                    
                                    Text(restaurant.phone)
                                        .font(.system(size: 14, weight: .regular))
                                        .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                                    
                                    Spacer()
                                    
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundColor(Color(red: 0.7, green: 0.7, blue: 0.7))
                                }
                            }
                            .padding(.vertical, 12)
                        }
                        .padding(.horizontal, 16)
                        .background(Color.white)
                        .cornerRadius(12)
                        .padding(.horizontal, 16)
                        
                        // Action Buttons
                        VStack(spacing: 12) {
                            // Predictability Planner Button
                            Button(action: {
                                // TODO: Open predictability planner
                            }) {
                                Text("Predictability Planner")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 48)
                                    .background(Color(red: 0.902, green: 0, blue: 0.043))
                                    .cornerRadius(24)
                            }
                            
                            // Create Social Story Button
                            Button(action: {
                                // TODO: Create social story
                            }) {
                                Text("Create Social Story")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 48)
                                    .background(Color(red: 0.902, green: 0, blue: 0.043))
                                    .cornerRadius(24)
                            }
                            
                            // Reserve a Table Button
                            Button(action: onReservation) {
                                Text("Reserve a Table")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 48)
                                    .background(Color(red: 0.902, green: 0, blue: 0.043))
                                    .cornerRadius(24)
                            }
                            
                            // Add to Itinerary Button (outlined)
                            Button(action: onAddItinerary) {
                                Text("Add to Itinerary")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(Color(red: 0.42, green: 0.45, blue: 0.51))
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 48)
                                    .background(Color.white)
                                    .cornerRadius(24)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 24)
                                            .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                                    )
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 8)
                        
                        Spacer()
                            .frame(height: 40)
                    }
                }
            }
        }
        .navigationBarHidden(true)
    }
    
    // Open address in Apple Maps
    private func openInMaps(address: String) {
        let encodedAddress = address.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        if let url = URL(string: "http://maps.apple.com/?address=\(encodedAddress)") {
            UIApplication.shared.open(url)
        }
    }
    
    // Call phone number
    private func callPhone(number: String) {
        let cleanedNumber = number.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
        if let url = URL(string: "tel://\(cleanedNumber)") {
            UIApplication.shared.open(url)
        }
    }
}

// Sensory Insight Pill Component
struct SensoryInsightPill: View {
    let emoji: String
    let text: String
    let backgroundColor: Color
    let textColor: Color
    
    var body: some View {
        HStack(spacing: 10) {
            Text(emoji)
                .font(.system(size: 16))
            
            Text(text)
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(textColor)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(backgroundColor)
        .cornerRadius(8)
    }
}

#Preview {
    let restaurant = Restaurant(
        id: "1",
        name: "The Quiet Corner Café",
        description: "Neurodivergent-friendly restaurant",
        imageURL: nil,
        address: "123 Main St, San Francisco, CA",
        phone: "(415) 555-1234",
        hours: "Mon-Fri 11AM-9PM · Sat-Sun 10AM-10PM",
        sensoryInsights: ["🔇 Quiet atmosphere", "💡 Warm, low lighting", "⏱ Short wait time"],
        cuisineType: "Café",
        menuItems: [
            Restaurant.MenuItem(name: "Pasta Primavera", description: "Fresh pasta", safeRating: 95, allergens: []),
            Restaurant.MenuItem(name: "Grilled Salmon", description: "With vegetables", safeRating: 88, allergens: ["Fish"]),
            Restaurant.MenuItem(name: "Salad", description: "Mixed greens", safeRating: 100, allergens: []),
            Restaurant.MenuItem(name: "Burger", description: "Classic", safeRating: 70, allergens: []),
            Restaurant.MenuItem(name: "Pizza", description: "Margherita", safeRating: 65, allergens: ["Gluten"])
        ],
        reservationAvailable: true,
        quietTimes: "Quietest: 2-4 PM weekdays"
    )
    
    RestaurantDetailView(
        session: AppSession(),
        restaurant: restaurant,
        onBack: {},
        onShare: {},
        onReservation: {},
        onAddItinerary: {}
    )
}
