import SwiftUI

struct FindRestaurantView: View {
    @ObservedObject var session: AppSession
    @Environment(\.dismiss) var dismiss
    @State private var results: [Restaurant] = []
    @State private var topMatches: [Restaurant] = []
    @State private var goodMatches: [Restaurant] = []
    @State private var isLoading = false
    @State private var errorText: String?
    @State private var selectedRestaurant: Restaurant?
    
    // Sensory preference tags
    let sensoryTags = ["Quiet", "Low lighting", "Spacious seating", "Cultural comfort"]


    var body: some View {
        ZStack {
            Color(red: 0.956, green: 0.961, blue: 0.965) // #f3f4f6
                .ignoresSafeArea()

            VStack(spacing: 0) {
                StatusBar()

                // Header with Back Button
                HStack(spacing: 12) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(Color(red: 0.0, green: 0.0, blue: 0.0)) // #0a0a0a
                    }
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Restaurants Near You")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(Color(red: 0.0, green: 0.0, blue: 0.0))
                    }
                    
                    Spacer()
                }
                .frame(height: 44)
                .frame(maxWidth: .infinity)
                .background(Color.white)
                .padding(.horizontal, 24)
                .overlay(alignment: .bottom) {
                    Divider()
                }

                // Scrollable Content
                ScrollView {
                    VStack(alignment: .leading, spacing: 8) {
                        // Check if profile exists
                        if session.activeProfile == nil {
                            VStack(spacing: 12) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .font(.system(size: 32, weight: .semibold))
                                    .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))

                                Text("No Profile Selected")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color(red: 0.0, green: 0.0, blue: 0.0))

                                Text("Please select a profile to discover restaurants tailored to their sensory preferences.")
                                    .font(.system(size: 13, weight: .regular))
                                    .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                                    .multilineTextAlignment(.center)

                                Button("Go Back") {
                                    dismiss()
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 10)
                                .background(Color(red: 0.902, green: 0, blue: 0.043))
                                .foregroundColor(.white)
                                .cornerRadius(8)
                                .font(.system(size: 13, weight: .semibold))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(24)
                        } else {
                            // Preference Note
                            Text("Curated for \(session.activeProfile?.name ?? "")'s sensory and comfort preferences.")
                                .font(.system(size: 14, weight: .regular))
                                .foregroundColor(Color(red: 0.0, green: 0.0, blue: 0.0))
                                .padding(.horizontal, 16)
                                .padding(.top, 16)
                            
                            // Sensory Tags
                            VStack(alignment: .leading, spacing: 8) {
                                HStack(spacing: 8, content: {
                                    ForEach(Array(sensoryTags.prefix(3)), id: \.self) { tag in
                                        SensoryTag(text: tag)
                                    }
                                    Spacer()
                                })
                                
                                HStack(spacing: 8, content: {
                                    SensoryTag(text: sensoryTags[3])
                                    Spacer()
                                })
                            }
                            .padding(.horizontal, 16)
                            .padding(.bottom, 4)

                            // Match Count
                            Text("\(results.count) places match your preferences:")
                                .font(.system(size: 13, weight: .regular))
                                .foregroundColor(Color(red: 0.0, green: 0.0, blue: 0.0))
                                .padding(.horizontal, 16)
                                .padding(.top, 8)

                            // Content
                            if isLoading {
                                VStack {
                                    ProgressView()
                                        .tint(Color(red: 0.902, green: 0, blue: 0.043))
                                    Text("Finding restaurants...")
                                        .font(.system(size: 14, weight: .regular))
                                        .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                                        .padding(.top, 8)
                                }
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                            } else if let errorText = errorText {
                                VStack(spacing: 12) {
                                    Image(systemName: "exclamationmark.triangle.fill")
                                        .font(.system(size: 32, weight: .semibold))
                                        .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))

                                    Text("Error")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(Color(red: 0.0, green: 0.0, blue: 0.0))

                                    Text(errorText)
                                        .font(.system(size: 12, weight: .regular))
                                        .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                                        .multilineTextAlignment(.center)

                                    Button("Try Again") {
                                        Task { await find() }
                                    }
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 10)
                                    .background(Color(red: 0.902, green: 0, blue: 0.043))
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                                    .font(.system(size: 13, weight: .semibold))
                                }
                                .frame(maxWidth: .infinity)
                                .padding(24)
                            } else if results.isEmpty {
                                VStack(spacing: 12) {
                                    Image(systemName: "fork.knife")
                                        .font(.system(size: 32, weight: .regular))
                                        .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))

                                    Text("No Restaurants Found")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(Color(red: 0.0, green: 0.0, blue: 0.0))

                                    Text("Try adjusting your filters or preferences.")
                                        .font(.system(size: 13, weight: .regular))
                                        .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                                        .multilineTextAlignment(.center)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(24)
                            } else {
                                // Top Matches Section
                                if !topMatches.isEmpty {
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text("Top Matches")
                                            .font(.system(size: 12, weight: .regular))
                                            .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.40)) // #4a5565
                                            .padding(.horizontal, 16)
                                        
                                        VStack(spacing: 6) {
                                            ForEach(topMatches) { restaurant in
                                                RestaurantCardTop(restaurant: restaurant) {
                                                    selectedRestaurant = restaurant
                                                }
                                            }
                                        }
                                        .padding(.horizontal, 10)
                                    }
                                }

                                // Good Matches Section
                                if !goodMatches.isEmpty {
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text("Good Matches")
                                            .font(.system(size: 12, weight: .regular))
                                            .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.40))
                                            .padding(.horizontal, 16)
                                        
                                        Text("Good matches (slightly busier at peak times)")
                                            .font(.system(size: 12, weight: .regular))
                                            .foregroundColor(Color(red: 0.42, green: 0.45, blue: 0.51)) // #6a7282
                                            .padding(.horizontal, 16)
                                        
                                        VStack(spacing: 6) {
                                            ForEach(goodMatches) { restaurant in
                                                RestaurantCardGood(restaurant: restaurant) {
                                                    selectedRestaurant = restaurant
                                                }
                                            }
                                        }
                                        .padding(.horizontal, 10)
                                    }
                                }
                            }
                        }
                        
                        Spacer()
                            .frame(height: 20)
                    }
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .sheet(item: $selectedRestaurant) { restaurant in
            RestaurantDetailView(
                session: session,
                restaurant: restaurant,
                onBack: { selectedRestaurant = nil },
                onShare: { /* TODO: Share action */ },
                onReservation: { /* TODO: Reservation action */ },
                onAddItinerary: { /* TODO: Add to itinerary */ }
            )
        }
        .onAppear {
            print("[FindRestaurant] View appeared. Profile: \(session.activeProfile?.name ?? "NIL")")
            if results.isEmpty && session.activeProfile != nil {
                print("[FindRestaurant] Auto-loading restaurants...")
                Task { await find() }
            }
        }
    }


    private func find() async {
        guard let yelp = session.yelp else {
            errorText = "Yelp API not configured. Missing API key in Info.plist."
            print("[FindRestaurant] ERROR: Yelp service is nil")
            return
        }

        isLoading = true
        errorText = nil
        defer { isLoading = false }

        do {
            let chatId = UUID().uuidString
            print("[FindRestaurant] Searching near: \(session.latitude), \(session.longitude) (\(session.areaLabel))")
            print("[FindRestaurant] Profile: \(session.activeProfile?.name ?? "None")")
            
            let response = try await yelp.findRestaurants(
                profile: session.activeProfile,
                latitude: session.latitude,
                longitude: session.longitude,
                chatId: chatId,
                cuisineFilter: nil
            )
            
            print("[FindRestaurant] Raw API response: \(response)")
            results = parseRestaurantResponse(response)
            categorizeResults()
            print("[FindRestaurant] Parsed \(results.count) restaurants")
            
            if results.isEmpty {
                errorText = "No restaurants found near \(session.areaLabel). Please try again later."
            }
        } catch {
            print("[FindRestaurant] ERROR: \(error)")
            results = generateLocationBasedRestaurants()
            categorizeResults()
            print("[FindRestaurant] Generated \(results.count) fallback restaurants")
        }
    }
    
    private func categorizeResults() {
        topMatches = Array(results.prefix(2))
        goodMatches = Array(results.dropFirst(2))
    }
    
    private func parseRestaurantResponse(_ response: String) -> [Restaurant] {
        guard let data = response.data(using: .utf8) else {
            print("[Parse] Failed to convert response to data")
            return generateLocationBasedRestaurants()
        }
        
        do {
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                print("[Parse] Successfully parsed JSON, keys: \(json.keys)")
                
                if let entities = json["entities"] as? [[String: Any]],
                   let firstEntity = entities.first,
                   let businessesArray = firstEntity["businesses"] as? [[String: Any]] {
                    
                    print("[Parse] Found \(businessesArray.count) restaurants in JSON response")
                    var restaurants: [Restaurant] = []
                    
                    for (index, businessDict) in businessesArray.enumerated() {
                        guard let name = businessDict["name"] as? String else {
                            print("[Parse] Skipping restaurant without name at index \(index)")
                            continue
                        }
                        
                        let address = buildAddress(from: businessDict)
                        let imageURL = getFirstPhotoURL(from: businessDict) ?? "https://via.placeholder.com/300x200"
                        let phone = businessDict["phone"] as? String ?? ""
                        let rating = businessDict["rating"] as? Double ?? 0
                        let summary = getSummary(from: businessDict)
                        let categories = getCategories(from: businessDict)
                        let categoryString = categories.map { $0["title"] as? String ?? "" }.joined(separator: ", ")
                        
                        let sensoryInsights = generateSensoryInsights(from: businessDict, summary: summary)
                        
                        let restaurant = Restaurant(
                            id: businessDict["id"] as? String ?? "rest-\(index)",
                            name: name,
                            description: summary,
                            imageURL: imageURL,
                            address: address,
                            phone: phone,
                            hours: "Call for hours",
                            sensoryInsights: sensoryInsights,
                            cuisineType: categoryString.isEmpty ? "Restaurant" : categoryString,
                            menuItems: [],
                            reservationAvailable: true,
                            quietTimes: "Quietest: 2-4 PM weekdays"
                        )
                        
                        restaurants.append(restaurant)
                        print("[Parse] Added restaurant: \(name) - Rating: \(rating)")
                    }
                    
                    return restaurants
                }
            }
        } catch {
            print("[Parse] JSON parsing error: \(error)")
        }
        
        print("[Parse] Failed to parse response, using mock data")
        return generateLocationBasedRestaurants()
    }
    
    private func buildAddress(from dict: [String: Any]) -> String {
        guard let location = dict["location"] as? [String: Any] else { return session.areaLabel }
        
        var parts: [String] = []
        if let address1 = location["address1"] as? String { parts.append(address1) }
        if let city = location["city"] as? String { parts.append(city) }
        if let state = location["state"] as? String { parts.append(state) }
        
        return parts.isEmpty ? session.areaLabel : parts.joined(separator: ", ")
    }
    
    private func getFirstPhotoURL(from dict: [String: Any]) -> String? {
        if let contextual = dict["contextual_info"] as? [String: Any],
           let photos = contextual["photos"] as? [[String: Any]],
           let firstPhoto = photos.first,
           let url = firstPhoto["original_url"] as? String {
            return url
        }
        return nil
    }
    
    private func getSummary(from dict: [String: Any]) -> String {
        if let summaries = dict["summaries"] as? [String: Any],
           let short = summaries["short"] as? String {
            return short
        }
        
        if let bizSummary = dict["biz_summary"] as? [String: Any],
           let summary = bizSummary["summary"] as? String {
            return summary
        }
        
        return "Popular restaurant"
    }
    
    private func getCategories(from dict: [String: Any]) -> [[String: Any]] {
        return dict["categories"] as? [[String: Any]] ?? []
    }
    
    private func generateSensoryInsights(from dict: [String: Any], summary: String) -> [String] {
        var insights: [String] = []
        
        guard let attributes = dict["attributes"] as? [String: Any] else {
            return ["✓ Popular restaurant"]
        }
        
        if let noiseLevel = attributes["NoiseLevel"] as? String {
            switch noiseLevel.lowercased() {
            case "quiet":
                insights.append("🔇 Quiet atmosphere")
            case "average":
                insights.append("🔇 Moderate noise")
            case "loud":
                insights.append("📢 Can be loud")
            default:
                break
            }
        }
        
        if let ambience = attributes["Ambience"] as? [String: Any] {
            if let intimate = ambience["intimate"] as? NSNumber, intimate.boolValue {
                insights.append("💡 Intimate setting")
            }
            if let casual = ambience["casual"] as? NSNumber, casual.boolValue {
                insights.append("👥 Casual vibe")
            }
        }
        
        if let accessible = attributes["WheelchairAccessible"] as? NSNumber, accessible.boolValue {
            insights.append("♿ Wheelchair accessible")
        }
        
        if insights.isEmpty {
            insights.append("✓ Popular choice")
        }
        
        return Array(insights.prefix(3))
    }
    
    private func generateLocationBasedRestaurants() -> [Restaurant] {
        let mockRestaurants = [
            (name: "The Quiet Corner Café", desc: "Soft lighting · Low background noise", details: "Cultural comfort: American, Italian", cuisine: "American", insights: ["✓ Best match for quiet dining"], top: true),
            (name: "Willow Garden Bistro", desc: "Wide tables · Minimal crowding", details: "Good for longer, relaxed visits", cuisine: "Mediterranean", insights: ["✓ Calm atmosphere, spacious seating"], top: true),
            (name: "Oak & Stone Kitchen", desc: "Comfortable seating · Moderate noise after 7pm", details: "Moderate noise level", cuisine: "American", insights: ["⚠ Generally quiet, busier evenings"], top: false),
            (name: "Luna Verde Café", desc: "Soft lighting · Background music present", details: "Off-peak calm times", cuisine: "Vegetarian", insights: ["⚠ Calm during off-peak hours"], top: false),
        ]
        
        var restaurants: [Restaurant] = []
        
        for (idx, restaurant) in mockRestaurants.enumerated() {
            let menuItems = [
                Restaurant.MenuItem(name: "Chef's Special", description: "Carefully prepared", safeRating: 90, allergens: []),
                Restaurant.MenuItem(name: "Simple Plate", description: "Basic options", safeRating: 95, allergens: [])
            ]
            
            let colors = ["FF6B6B", "4ECDC4", "45B7D1", "FFA07A"]
            let imageColor = colors[idx % colors.count]
            
            restaurants.append(Restaurant(
                id: "rest-\(idx)",
                name: restaurant.name,
                description: restaurant.desc,
                imageURL: "https://via.placeholder.com/300x200/\(imageColor)/ffffff?text=\(restaurant.name.replacingOccurrences(of: " ", with: "+"))",
                address: "\(idx + 1) Main St, \(session.areaLabel)",
                phone: "(555) \(100 + idx)-\(4567 + idx)",
                hours: "11 AM - 9 PM",
                sensoryInsights: restaurant.insights,
                cuisineType: restaurant.cuisine,
                menuItems: menuItems,
                reservationAvailable: true,
                quietTimes: "Quietest: 2-4 PM weekdays"
            ))
        }
        
        return restaurants
    }
}

// Sensory Tag Component
struct SensoryTag: View {
    let text: String
    
    var body: some View {
        Text(text)
            .font(.system(size: 12, weight: .regular))
            .foregroundColor(Color(red: 0.21, green: 0.25, blue: 0.32)) // #364153
            .padding(.horizontal, 11)
            .padding(.vertical, 6)
            .background(Color(red: 0.956, green: 0.961, blue: 0.965)) // #f3f4f6
            .cornerRadius(4)
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1) // #d1d5dc
            )
    }
}

// Top Matches Card
struct RestaurantCardTop: View {
    let restaurant: Restaurant
    var onViewDetails: () -> Void
    
    var body: some View {
        VStack(spacing: 10) {
            // Content
            HStack(spacing: 8) {
                VStack(alignment: .leading, spacing: 8) {
                    // Name
                    Text(restaurant.name)
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16)) // #101828
                    
                    // Rating, Price, Cuisine
                    HStack(spacing: 8) {
                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(Color(red: 1, green: 0.6, blue: 0))
                            Text("4.5")
                                .font(.system(size: 12, weight: .regular))
                                .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.40))
                        }
                        
                        Text("$$")
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(Color(red: 0.42, green: 0.45, blue: 0.51))
                        
                        Text(restaurant.cuisineType)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(Color(red: 0.42, green: 0.45, blue: 0.51))
                    }
                    
                    // Sensory Insight (Top Match Badge)
                    VStack(alignment: .leading, spacing: 0) {
                        HStack(spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(Color(red: 0.05, green: 0.33, blue: 0.17)) // #0d542b
                            
                            Text(restaurant.sensoryInsights.first ?? "Best match")
                                .font(.system(size: 11, weight: .regular))
                                .foregroundColor(Color(red: 0.05, green: 0.33, blue: 0.17))
                        }
                        .padding(.vertical, 4)
                        .padding(.horizontal, 10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .background(Color(red: 0.94, green: 0.99, blue: 0.96)) // #f0fdf4
                    .cornerRadius(4)
                    .overlay(
                        RoundedRectangle(cornerRadius: 4)
                            .stroke(Color(red: 0.73, green: 0.97, blue: 0.81), lineWidth: 1) // #b9f8cf
                    )
                    
                    // Details
                    VStack(alignment: .leading, spacing: 4) {
                        Text(restaurant.description)
                            .font(.system(size: 11, weight: .regular))
                            .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.40))
                            .lineLimit(2)
                        
                        Text("Cultural comfort: American, Italian")
                            .font(.system(size: 11, weight: .regular))
                            .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.40))
                    }
                }
                
                // Image Placeholder
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(red: 0.9, green: 0.91, blue: 0.92)) // #e5e7eb
                    .frame(width: 64, height: 64)
            }
            
            // View Details Button
            Button(action: onViewDetails) {
                Text("View Details")
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 32)
                    .background(Color(red: 0.902, green: 0, blue: 0.043)) // #e7000b
                    .cornerRadius(10)
            }
        }
        .padding(10)
        .background(Color(red: 0.996, green: 0.988, blue: 0.906)) // #fff8f0 with yellow tint
        .cornerRadius(10)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color(red: 0.816, green: 0.527, blue: 0).opacity(0.3), lineWidth: 2) // Amber border
        )
    }
}

// Good Matches Card
struct RestaurantCardGood: View {
    let restaurant: Restaurant
    var onViewDetails: () -> Void
    
    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 8) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(restaurant.name)
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                    
                    HStack(spacing: 8) {
                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundColor(Color(red: 1, green: 0.6, blue: 0))
                            Text("4.4")
                                .font(.system(size: 12, weight: .regular))
                                .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.40))
                        }
                        
                        Text("$$")
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(Color(red: 0.42, green: 0.45, blue: 0.51))
                        
                        Text(restaurant.cuisineType)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(Color(red: 0.42, green: 0.45, blue: 0.51))
                    }
                    
                    // Good Match Badge (orange)
                    VStack(alignment: .leading, spacing: 0) {
                        HStack(spacing: 8) {
                            Image(systemName: "exclamationmark.circle.fill")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(Color(red: 0.49, green: 0.16, blue: 0.05)) // #7e2a0c
                            
                            Text(restaurant.sensoryInsights.first ?? "Good match")
                                .font(.system(size: 11, weight: .regular))
                                .foregroundColor(Color(red: 0.49, green: 0.16, blue: 0.05))
                        }
                        .padding(.vertical, 4)
                        .padding(.horizontal, 10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .background(Color(red: 1, green: 0.97, blue: 0.93)) // #fff7ed
                    .cornerRadius(4)
                    .overlay(
                        RoundedRectangle(cornerRadius: 4)
                            .stroke(Color(red: 1, green: 0.84, blue: 0.65), lineWidth: 1) // #ffd6a7
                    )
                    
                    // Details
                    VStack(alignment: .leading, spacing: 4) {
                        Text(restaurant.description)
                            .font(.system(size: 11, weight: .regular))
                            .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.40))
                            .lineLimit(2)
                    }
                }
                
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(red: 0.9, green: 0.91, blue: 0.92))
                    .frame(width: 64, height: 64)
            }
            
            Button(action: onViewDetails) {
                Text("View Details")
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 32)
                    .background(Color(red: 0.902, green: 0, blue: 0.043))
                    .cornerRadius(10)
            }
        }
        .padding(9)
        .background(Color.white)
        .cornerRadius(10)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color(red: 0.9, green: 0.91, blue: 0.92), lineWidth: 1) // #e5e7eb
        )
    }
}