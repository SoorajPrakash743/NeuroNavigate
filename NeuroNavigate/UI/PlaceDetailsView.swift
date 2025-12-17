import SwiftUI

struct PlaceDetailsView: View {
    @ObservedObject var session: AppSession
    let place: Place
    var onBack: () -> Void
    var onShare: () -> Void
    var onReservation: () -> Void
    var onAddItinerary: () -> Void
    
    var body: some View {
        ZStack {
            Color(red: 0.956, green: 0.961, blue: 0.965)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header with back button
                HStack {
                    Button(action: onBack) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                    }
                    
                    Spacer()
                    
                    Text(place.name)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                    
                    Spacer()
                    
                    Button(action: onShare) {
                        Image(systemName: "square.and.arrow.up")
                            .font(.system(size: 16))
                            .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .background(Color.white)
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Hero Image
                        if let imageURL = place.imageURL {
                            AsyncImage(url: URL(string: imageURL)) { phase in
                                if let image = phase.image {
                                    image
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 200)
                                        .clipped()
                                } else {
                                    Color(red: 0.92, green: 0.92, blue: 0.92)
                                        .frame(height: 200)
                                }
                            }
                        } else {
                            Color(red: 0.92, green: 0.92, blue: 0.92)
                                .frame(height: 200)
                        }
                        
                        VStack(spacing: 20) {
                            // Sensory Insights
                            CardView {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text("Sensory Insights")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                    
                                    let insights = place.sensoryInsights.isEmpty ? ["🔇 Quiet", "💡 Warm Lighting", "✨ Clean & Organized", "🪴 Green Space"] : place.sensoryInsights
                                    
                                    VStack(spacing: 8) {
                                        ForEach(insights, id: \.self) { insight in
                                            let parts = insight.split(separator: " ", maxSplits: 1)
                                            if parts.count == 2 {
                                                SensoryBadge(emoji: String(parts[0]), text: String(parts[1]))
                                            }
                                        }
                                    }
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(16)
                            }
                            
                            // Quiet Times
                            if let quietTimes = place.quietTimes {
                                CardView {
                                    VStack(alignment: .leading, spacing: 8) {
                                        HStack {
                                            Text("Best Times to Visit")
                                                .font(.system(size: 14, weight: .semibold))
                                                .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                            
                                            Spacer()
                                            
                                            Image(systemName: "chevron.down")
                                                .font(.system(size: 12))
                                                .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                                        }
                                        
                                        Divider()
                                        
                                        Text(quietTimes)
                                            .font(.system(size: 12, weight: .regular))
                                            .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                                    }
                                    .padding(16)
                                }
                            }
                            
                            // Contact Info
                            CardView {
                                VStack(alignment: .leading, spacing: 12) {
                                    VStack(alignment: .leading, spacing: 4) {
                                        HStack {
                                            Image(systemName: "mappin.circle")
                                                .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
                                                .frame(width: 20)
                                            
                                            Text(place.address)
                                                .font(.system(size: 12, weight: .regular))
                                                .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                        }
                                    }
                                    
                                    Divider()
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        HStack {
                                            Image(systemName: "phone")
                                                .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
                                                .frame(width: 20)
                                            
                                            Text(place.phone)
                                                .font(.system(size: 12, weight: .regular))
                                                .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                        }
                                    }
                                    
                                    Divider()
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        HStack {
                                            Image(systemName: "clock")
                                                .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
                                                .frame(width: 20)
                                            
                                            Text(place.hours)
                                                .font(.system(size: 12, weight: .regular))
                                                .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                        }
                                    }
                                }
                                .padding(16)
                            }
                            
                            // Action Buttons
                            VStack(spacing: 12) {
                                Button(action: onAddItinerary) {
                                    Text("Add to Itinerary")
                                        .font(.system(size: 12, weight: .regular))
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 32)
                                        .background(Color(red: 0.902, green: 0, blue: 0.043))
                                        .foregroundColor(.white)
                                        .cornerRadius(10)
                                }
                                
                                Button(action: onReservation) {
                                    Text("Make Reservation")
                                        .font(.system(size: 12, weight: .regular))
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 32)
                                        .background(Color.white)
                                        .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
                                        .border(Color(red: 0.82, green: 0.84, blue: 0.86), width: 1)
                                        .cornerRadius(10)
                                }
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
}

#Preview {
    let place = Place(
        id: "1",
        name: "Central Park",
        description: "Beautiful urban park",
        imageURL: nil,
        address: "123 Main St",
        phone: "(555) 123-4567",
        hours: "9 AM - 5 PM",
        sensoryInsights: ["🔇 Very Quiet", "💡 Natural Lighting"],
        quietTimes: "Weekday mornings before 10 AM"
    )
    
    PlaceDetailsView(
        session: AppSession(),
        place: place,
        onBack: {},
        onShare: {},
        onReservation: {},
        onAddItinerary: {}
    )
}
