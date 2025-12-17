import SwiftUI

struct ItineraryDetailView: View {
    @ObservedObject var session: AppSession
    let itinerary: Itinerary
    var onBack: () -> Void
    var onEdit: () -> Void
    var onViewChildVersion: () -> Void
    
    var body: some View {
        ZStack {
            Color(red: 0.956, green: 0.961, blue: 0.965)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: onBack) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                    }
                    
                    Spacer()
                    
                    Text(itinerary.title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                    
                    Spacer()
                    
                    Button(action: onEdit) {
                        Image(systemName: "pencil")
                            .font(.system(size: 16))
                            .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .background(Color.white)
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Header Info
                        CardView {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Date")
                                            .font(.system(size: 10, weight: .regular))
                                            .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                                        
                                        Text(dateString(itinerary.dateISO))
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                    }
                                    
                                    Spacer()
                                    
                                    VStack(alignment: .trailing, spacing: 4) {
                                        Text("Location")
                                            .font(.system(size: 10, weight: .regular))
                                            .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                                        
                                        Text(itinerary.area)
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                    }
                                    
                                    Spacer()
                                    
                                    VStack(alignment: .trailing, spacing: 4) {
                                        Text("Stops")
                                            .font(.system(size: 10, weight: .regular))
                                            .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                                        
                                        Text("\(itinerary.stops.count)")
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                    }
                                }
                                
                                if !itinerary.notes.isEmpty {
                                    Divider()
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        ForEach(itinerary.notes, id: \.self) { note in
                                            Text("• \(note)")
                                                .font(.system(size: 12, weight: .regular))
                                                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                                        }
                                    }
                                }
                            }
                            .padding(16)
                        }
                        .padding(.horizontal, 24)
                        
                        // Timeline
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Timeline")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                .padding(.horizontal, 24)
                            
                            VStack(spacing: 0) {
                                ForEach(itinerary.stops, id: \.id) { stop in
                                    HStack(spacing: 16) {
                                        // Timeline dot and line
                                        VStack(spacing: 0) {
                                            ZStack {
                                                Circle()
                                                    .fill(Color(red: 0.902, green: 0, blue: 0.043))
                                                    .frame(width: 12, height: 12)
                                                
                                                Circle()
                                                    .stroke(Color(red: 0.902, green: 0, blue: 0.043), lineWidth: 2)
                                                    .frame(width: 20, height: 20)
                                            }
                                            .frame(width: 20, height: 20)
                                            
                                            Rectangle()
                                                .fill(Color(red: 0.82, green: 0.84, blue: 0.86))
                                                .frame(width: 2)
                                                .frame(maxHeight: .infinity)
                                        }
                                        .frame(width: 20)
                                        
                                        CardView {
                                            VStack(alignment: .leading, spacing: 8) {
                                                HStack {
                                                    VStack(alignment: .leading, spacing: 4) {
                                                        Text(stop.name)
                                                            .font(.system(size: 14, weight: .semibold))
                                                            .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                                        
                                                        HStack(spacing: 4) {
                                                            Image(systemName: "clock")
                                                                .font(.system(size: 10))
                                                            
                                                            Text(stop.recommendedTime)
                                                                .font(.system(size: 10, weight: .regular))
                                                        }
                                                        .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                                                    }
                                                    
                                                    Spacer()
                                                    
                                                    Text(stop.type == "restaurant" ? "🍴" : (stop.type == "activity" ? "🎨" : "☕"))
                                                        .font(.system(size: 16))
                                                }
                                                
                                                if !stop.sensoryRisks.isEmpty {
                                                    Divider()
                                                    
                                                    VStack(alignment: .leading, spacing: 4) {
                                                        Text("Sensory Risks:")
                                                            .font(.system(size: 10, weight: .semibold))
                                                            .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
                                                        
                                                        ForEach(stop.sensoryRisks, id: \.self) { risk in
                                                            Text("• \(risk)")
                                                                .font(.system(size: 10, weight: .regular))
                                                                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                                                        }
                                                    }
                                                }
                                            }
                                            .padding(12)
                                        }
                                        .frame(maxWidth: .infinity)
                                    }
                                    .frame(minHeight: 100)
                                }
                            }
                            .padding(.horizontal, 24)
                        }
                        
                        // Action Buttons
                        VStack(spacing: 12) {
                            Button(action: onViewChildVersion) {
                                Text("View Child-Friendly Version")
                                    .font(.system(size: 12, weight: .regular))
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 32)
                                    .background(Color(red: 0.902, green: 0, blue: 0.043))
                                    .foregroundColor(.white)
                                    .cornerRadius(10)
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.bottom, 20)
                    }
                }
            }
        }
        .navigationBarHidden(true)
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
    let stops = [
        Itinerary.Stop(id: UUID(), type: "restaurant", name: "Lunch at Restaurant", recommendedTime: "12:00 PM–1:15 PM", whyThisTime: "Avoid lunch rush", sensoryRisks: ["Noise"], mitigation: ["Quiet section"]),
        Itinerary.Stop(id: UUID(), type: "activity", name: "Park Visit", recommendedTime: "2:00 PM–3:00 PM", whyThisTime: "Best light", sensoryRisks: [], mitigation: []),
        Itinerary.Stop(id: UUID(), type: "break", name: "Rest Break", recommendedTime: "3:15 PM–3:45 PM", whyThisTime: "Recharge", sensoryRisks: [], mitigation: [])
    ]
    
    let itinerary = Itinerary(
        id: UUID(),
        title: "Fun Weekend Day",
        childName: "Alex",
        area: "Downtown",
        dateISO: ISO8601DateFormatter().string(from: Date().addingTimeInterval(86400)),
        stops: stops,
        notes: ["Designed based on sensory preferences", "Bring water and snacks"]
    )
    
    ItineraryDetailView(
        session: AppSession(),
        itinerary: itinerary,
        onBack: {},
        onEdit: {},
        onViewChildVersion: {}
    )
}
