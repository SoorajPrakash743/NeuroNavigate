import SwiftUI

struct ItineraryHubView: View {
    @ObservedObject var session: AppSession
    @State private var activeTab = "Itineraries"
    var onNavigateToItinerary: (Itinerary) -> Void
    var onCreateItinerary: () -> Void
    
    var upcomingItineraries: [Itinerary] {
        session.itineraries.filter { 
            let date = ISO8601DateFormatter().date(from: $0.dateISO) ?? Date()
            return date > Date()
        }.sorted { 
            let date1 = ISO8601DateFormatter().date(from: $0.dateISO) ?? Date()
            let date2 = ISO8601DateFormatter().date(from: $1.dateISO) ?? Date()
            return date1 < date2
        }
    }
    
    var pastItineraries: [Itinerary] {
        session.itineraries.filter { 
            let date = ISO8601DateFormatter().date(from: $0.dateISO) ?? Date()
            return date <= Date()
        }.sorted { 
            let date1 = ISO8601DateFormatter().date(from: $0.dateISO) ?? Date()
            let date2 = ISO8601DateFormatter().date(from: $1.dateISO) ?? Date()
            return date1 > date2
        }
    }
    
    var body: some View {
        ZStack {
            Color(red: 0.956, green: 0.961, blue: 0.965)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                StatusBar()
                
                // Header
                VStack(alignment: .leading, spacing: 4) {
                    Text("Itineraries")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                .padding(.top, 20)
                .padding(.bottom, 16)
                
                // Content
                if session.itineraries.isEmpty {
                    EmptyStateView(
                        icon: "calendar",
                        title: "No Itineraries Yet",
                        description: "Create your first itinerary to start planning",
                        buttonText: "Create Itinerary",
                        action: onCreateItinerary
                    )
                } else {
                    ScrollView {
                        VStack(spacing: 24) {
                            // Upcoming Section
                            if !upcomingItineraries.isEmpty {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text("Upcoming")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                        .padding(.horizontal, 24)
                                    
                                    VStack(spacing: 12) {
                                        ForEach(upcomingItineraries) { itinerary in
                                            ItineraryCard(itinerary: itinerary) {
                                                onNavigateToItinerary(itinerary)
                                            }
                                        }
                                    }
                                    .padding(.horizontal, 24)
                                }
                            }
                            
                            // Past Section
                            if !pastItineraries.isEmpty {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text("Past")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                        .padding(.horizontal, 24)
                                    
                                    VStack(spacing: 12) {
                                        ForEach(pastItineraries) { itinerary in
                                            ItineraryCard(itinerary: itinerary) {
                                                onNavigateToItinerary(itinerary)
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

// MARK: - Itinerary Card
struct ItineraryCard: View {
    let itinerary: Itinerary
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            CardView {
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(itinerary.title)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                            
                            HStack(spacing: 4) {
                                Image(systemName: "calendar")
                                    .font(.system(size: 11))
                                
                                Text(dateString(itinerary.dateISO))
                                    .font(.system(size: 11, weight: .regular))
                            }
                            .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .trailing, spacing: 4) {
                            HStack(spacing: 4) {
                                Image(systemName: "mappin.circle.fill")
                                    .font(.system(size: 12))
                                
                                Text("\(itinerary.stops.count) Stops")
                                    .font(.system(size: 11, weight: .regular))
                            }
                            .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
                        }
                    }
                    
                    // Stop preview
                    if !itinerary.stops.isEmpty {
                        Divider()
                        
                        HStack(spacing: 8) {
                            ForEach(itinerary.stops.prefix(3)) { stop in
                                HStack(spacing: 4) {
                                    Text(stop.type == "restaurant" ? "🍴" : (stop.type == "activity" ? "🎨" : "☕"))
                                    
                                    Text(stop.name)
                                        .font(.system(size: 10, weight: .regular))
                                        .lineLimit(1)
                                }
                                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                                
                                Spacer()
                            }
                        }
                    }
                }
                .padding(16)
            }
        }
    }
    
    private func dateString(_ dateISO: String) -> String {
        guard let date = ISO8601DateFormatter().date(from: dateISO) else {
            return "TBD"
        }
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

#Preview {
    ItineraryHubView(
        session: AppSession(),
        onNavigateToItinerary: { _ in },
        onCreateItinerary: {}
    )
}
