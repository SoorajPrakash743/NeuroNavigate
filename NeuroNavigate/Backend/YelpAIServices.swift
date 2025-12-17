import Foundation

final class YelpAIServices {
    private let transport: YelpAITransport

    init(transport: YelpAITransport) {
        self.transport = transport
    }

    // Reusable profile block (used in every query)
    func profileBlock(_ p: ChildProfile) -> String {
        var lines: [String] = []
        lines.append("Child: \(p.name)")
        lines.append("Noise: \(p.noiseSensitivity.rawValue), Light: \(p.lightingSensitivity.rawValue)")
        if !p.triggers.isEmpty { lines.append("Triggers: \(p.triggers.joined(separator: ", "))") }
        if !p.safeFoods.isEmpty { lines.append("Safe foods: \(p.safeFoods.joined(separator: ", "))") }
        if !p.foodAversions.isEmpty { lines.append("Avoid: \(p.foodAversions.joined(separator: ", "))") }
        if !p.allergies.isEmpty { lines.append("Allergies: \(p.allergies.joined(separator: ", "))") }
        let restrictions = p.dietaryRestrictions.filter { $0 != .none }.map { $0.rawValue }
        if !restrictions.isEmpty { lines.append("Diet: \(restrictions.joined(separator: ", "))") }
        lines.append("Comm: \(p.communication.rawValue), Wait: \(p.waitTolerance.rawValue)")
        return lines.joined(separator: "\n")
    }

    func buildItinerary(
        profile: ChildProfile,
        latitude: Double,
        longitude: Double,
        chatId: String,
        areaLabel: String,
        dateISO: String,
        title: String,
        outingGoal: String,
        maxStops: Int
    ) async throws -> Itinerary {

        let query = """
        Sensory-friendly itinerary in \(areaLabel) on \(dateISO). Goal: \(outingGoal). Max \(maxStops) stops.
        \(profileBlock(profile))
        Find \(maxStops) sensory-friendly places including restaurants, parks, museums, or activities.
        """

        let parameters: [String: Any?] = [
            "query": query,
            //"chat_id": chatId,
            "user_context": ["latitude": latitude, "longitude": longitude],
            "request_context": ["skip_text_generation": false]
        ]

        let raw = try await transport.send(parameters: parameters, timeout: 90)
        
        // Parse the full Yelp response to extract businesses from entities
        return try parseYelpResponseToItinerary(
            raw: raw,
            title: title,
            childName: profile.name,
            area: areaLabel,
            dateISO: dateISO
        )
    }
    
    /// Parse Yelp API response and extract business data from entities array
    private func parseYelpResponseToItinerary(
        raw: String,
        title: String,
        childName: String,
        area: String,
        dateISO: String
    ) throws -> Itinerary {
        guard let data = raw.data(using: .utf8),
              let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            throw NSError(domain: "YelpAIServices", code: -1, userInfo: [
                NSLocalizedDescriptionKey: "Invalid response format from API"
            ])
        }
        
        // Extract the text response for notes
        let responseText = (json["response"] as? [String: Any])?["text"] as? String ?? ""
        print("[buildItinerary] Response text: \(responseText.prefix(300))")
        
        // Extract businesses from entities array
        var stops: [Itinerary.Stop] = []
        
        if let entities = json["entities"] as? [[String: Any]] {
            for entity in entities {
                if let businesses = entity["businesses"] as? [[String: Any]] {
                    for (index, business) in businesses.enumerated() {
                        let name = business["name"] as? String ?? "Unknown"
                        let phone = business["phone"] as? String ?? ""
                        
                        // Extract address
                        var address = ""
                        if let location = business["location"] as? [String: Any] {
                            address = location["formatted_address"] as? String ?? ""
                            if address.isEmpty {
                                let addr1 = location["address1"] as? String ?? ""
                                let city = location["city"] as? String ?? ""
                                let state = location["state"] as? String ?? ""
                                address = [addr1, city, state].filter { !$0.isEmpty }.joined(separator: ", ")
                            }
                        }
                        
                        // Extract hours from attributes or contextual_info
                        var hours = ""
                        if let contextual = business["contextual_info"] as? [String: Any],
                           let businessHours = contextual["business_hours"] as? [[String: Any]],
                           let firstHours = businessHours.first {
                            hours = firstHours["open"] as? String ?? ""
                        }
                        
                        // Get summary for description
                        let summary = (business["summaries"] as? [String: Any])?["short"] as? String ?? ""
                        
                        // Determine type from categories
                        var stopType = "activity"
                        if let categories = business["categories"] as? [[String: Any]] {
                            for cat in categories {
                                let alias = (cat["alias"] as? String ?? "").lowercased()
                                if alias.contains("restaurant") || alias.contains("food") || alias.contains("cafe") || alias.contains("bar") {
                                    stopType = "restaurant"
                                    break
                                }
                            }
                        }
                        
                        // Generate recommended time based on position
                        let baseHour = 9 + (index * 2) // 9am, 11am, 1pm, etc.
                        let recommendedTime = "\(baseHour > 12 ? baseHour - 12 : baseHour):00 \(baseHour >= 12 ? "PM" : "AM")"
                        
                        let stop = Itinerary.Stop(
                            type: stopType,
                            name: name,
                            recommendedTime: recommendedTime,
                            whyThisTime: summary,
                            sensoryRisks: [],
                            mitigation: [],
                            address: address.replacingOccurrences(of: "\n", with: ", "),
                            phone: formatPhoneNumber(phone),
                            hours: hours
                        )
                        stops.append(stop)
                    }
                }
            }
        }
        
        // If no businesses found, throw error with the response text
        if stops.isEmpty {
            throw NSError(domain: "YelpAIServices", code: -2, userInfo: [
                NSLocalizedDescriptionKey: responseText.isEmpty ? "No places found for your itinerary" : responseText
            ])
        }
        
        print("[buildItinerary] Found \(stops.count) stops from entities")
        
        return Itinerary(
            title: title.isEmpty ? "Day Trip to \(area)" : title,
            childName: childName,
            area: area,
            dateISO: dateISO,
            stops: stops,
            notes: responseText.isEmpty ? [] : [responseText]
        )
    }
    
    /// Format phone number for display
    private func formatPhoneNumber(_ phone: String) -> String {
        let digits = phone.filter { $0.isNumber }
        guard digits.count >= 10 else { return phone }
        let areaCode = String(digits.prefix(3))
        let middle = String(digits.dropFirst(3).prefix(3))
        let last = String(digits.dropFirst(6).prefix(4))
        return "(\(areaCode)) \(middle)-\(last)"
    }

    func findRestaurants(
        profile: ChildProfile?,
        latitude: Double,
        longitude: Double,
        chatId: String,
        cuisineFilter: String?
    ) async throws -> String {
        let profileInfo = profile != nil ? profileBlock(profile!) : "General restaurant search (no specific sensory profile)"
        let query = """
        Recommend restaurants near me.
        Location: latitude \(latitude), longitude \(longitude)
        \(cuisineFilter != nil ? "Cuisine preference: \(cuisineFilter!)" : "")
        \(profileInfo)
        Return a concise list with name + short reason + estimated quiet times.
        """

        let parameters: [String: Any] = [
            "query": query,
            //"chat_id": chatId,
            "user_context": [
                "latitude": latitude,
                "longitude": longitude
            ],
            "request_context": [
                "skip_text_generation": false
            ]
        ]
        
        return try await transport.send(parameters: parameters)
    }

    func whyThisScore(
        restaurantName: String,
        profile: ChildProfile,
        latitude: Double,
        longitude: Double,
        chatId: String
    ) async throws -> String {
        let query = """
        Explain why "\(restaurantName)" is a good/bad fit for this child.
        Provide:
        - Sensory score reasoning (noise, lighting, smell, crowd, predictability, wait)
        - Cultural comfort reasoning (familiarity, dietary rules, language)
        \(profileBlock(profile))
        """

        let parameters: [String: Any?] = [
            "query": query,
            //"chat_id": chatId,
            "user_context": ["latitude": latitude, "longitude": longitude],
            "request_context": ["skip_text_generation": false]
        ]
        return try await transport.send(parameters: parameters)
    }

    func menuAnalysis(
        restaurantName: String,
        profile: ChildProfile,
        latitude: Double,
        longitude: Double,
        chatId: String
    ) async throws -> String {
        let query = """
        Menu analysis for "\(restaurantName)".
        Identify:
        - Always-eats safe picks
        - Try slightly new
        - Approach with caution
        - Allergen notes
        - Cultural taste translations if helpful
        \(profileBlock(profile))
        """

        let parameters: [String: Any?] = [
            "query": query,
            //"chat_id": chatId,
            "user_context": ["latitude": latitude, "longitude": longitude],
            "request_context": ["skip_text_generation": false]
        ]
        return try await transport.send(parameters: parameters)
    }

    func predictabilityPlanner(
        restaurantName: String,
        profile: ChildProfile,
        latitude: Double,
        longitude: Double,
        chatId: String
    ) async throws -> String {
        let query = """
        Predictability planner for "\(restaurantName)".
        Provide:
        - Quietest time window(s) today
        - Most predictable time window(s)
        - Why (crowd/noise/wait patterns)
        - Tips to reduce overload
        \(profileBlock(profile))
        """

        let parameters: [String: Any?] = [
            "query": query,
            //"chat_id": chatId,
            "user_context": ["latitude": latitude, "longitude": longitude],
            "request_context": ["skip_text_generation": false]
        ]
        return try await transport.send(parameters: parameters)
    }

    func socialStory(
        restaurantName: String,
        profile: ChildProfile,
        latitude: Double,
        longitude: Double,
        chatId: String,
        language: String
    ) async throws -> String {
        let query = """
        Create a child-friendly social story for going to "\(restaurantName)".
        Language: \(language). Keep it short, step-by-step, reassuring.
        Include taste translation analogies if relevant.
        \(profileBlock(profile))
        """

        let parameters: [String: Any?] = [
            "query": query,
            //"chat_id": chatId,
            "user_context": ["latitude": latitude, "longitude": longitude],
            "request_context": ["skip_text_generation": false]
        ]
        return try await transport.send(parameters: parameters)
    }
}
