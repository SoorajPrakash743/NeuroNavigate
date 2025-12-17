import SwiftUI

struct BuildItineraryView: View {
    @ObservedObject var session: AppSession
    @Environment(\.dismiss) var dismiss
    
    @State private var selectedType: ItineraryType?

    var body: some View {
        ZStack {
            Color(red: 0.949, green: 0.949, blue: 0.949)
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header
                    HStack(spacing: 12) {
                        Button(action: { dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.black)
                        }
                        
                        Text("Build Itinerary")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(.black)
                        
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.white)
                    .border(bottom: Color(red: 0.82, green: 0.84, blue: 0.86))

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Where are you going?")
                            .font(.system(size: 16, weight: .regular))
                            .foregroundColor(Color(red: 0.063, green: 0.063, blue: 0.063))
                            .padding(.horizontal, 10)

                        // Local Outing & Out-of-Town Trip cards
                        VStack(spacing: 6) {
                            NavigationLink(destination: BuildItineraryDetailsView(session: session, tripType: .local)) {
                                HStack(spacing: 12) {
                                    Image(systemName: "mappin.circle.fill")
                                        .font(.system(size: 24))
                                        .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                                        .frame(width: 48, height: 48)
                                        .background(Color(red: 0.949, green: 0.949, blue: 0.949))
                                        .cornerRadius(14)

                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("Local Outing")
                                            .font(.system(size: 15, weight: .regular))
                                            .foregroundColor(Color(red: 0.063, green: 0.063, blue: 0.063))
                                        
                                        Text("Plan a visit nearby")
                                            .font(.system(size: 12, weight: .regular))
                                            .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                                    }
                                    
                                    Spacer()
                                }
                                .padding(11)
                                .background(Color.white)
                                .cornerRadius(10)
                                .shadow(color: Color.black.opacity(0.1), radius: 1, x: 0, y: 1)
                            }

                            NavigationLink(destination: BuildItineraryDetailsView(session: session, tripType: .outOfTown)) {
                                HStack(spacing: 12) {
                                    Image(systemName: "airplane")
                                        .font(.system(size: 24))
                                        .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                                        .frame(width: 48, height: 48)
                                        .background(Color(red: 0.949, green: 0.949, blue: 0.949))
                                        .cornerRadius(14)

                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("Out-of-Town Trip")
                                            .font(.system(size: 15, weight: .regular))
                                            .foregroundColor(Color(red: 0.063, green: 0.063, blue: 0.063))
                                        
                                        Text("Plan a trip away from home")
                                            .font(.system(size: 12, weight: .regular))
                                            .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                                    }
                                    
                                    Spacer()
                                }
                                .padding(11)
                                .background(Color.white)
                                .cornerRadius(10)
                                .shadow(color: Color.black.opacity(0.1), radius: 1, x: 0, y: 1)
                            }
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                    }
                    .padding(.vertical, 15)

                    Spacer(minLength: 24)
                }
            }

            // FAB Button
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {}) {
                        Image(systemName: "plus")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 36, height: 36)
                            .background(Color(red: 0.906, green: 0.0, blue: 0.051))
                            .clipShape(Circle())
                            .shadow(color: Color.black.opacity(0.15), radius: 4, x: 0, y: 2)
                    }
                    .padding(.trailing, 20)
                    .padding(.bottom, 80)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

// MARK: - Trip Type Enum
enum ItineraryType {
    case local
    case outOfTown
}

// MARK: - Recently Viewed Card
private struct RecentlyViewedCard: View {
    let name: String
    let location: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "mappin.circle.fill")
                .font(.system(size: 16))
                .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                .frame(width: 16, height: 16)

            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(Color(red: 0.063, green: 0.063, blue: 0.063))

                Text(location)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
            }

            Spacer()
        }
        .padding(9)
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.1), radius: 1, x: 0, y: 1)
    }
}

// MARK: - Build Itinerary Details View (Next Screen)
struct BuildItineraryDetailsView: View {
    @ObservedObject var session: AppSession
    @Environment(\.dismiss) var dismiss
    
    let tripType: ItineraryType
    
    @State private var title: String = ""
    @State private var goal: String = ""
    @State private var maxStops: Int = 3
    @State private var outingDate: Date = .now
    
    @State private var isLoading = false
    @State private var itinerary: Itinerary?
    @State private var errorText: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                header

                if let errorText {
                    ErrorBanner(text: errorText)
                }

                CardSection(title: "Trip Info") {
                    VStack(spacing: 12) {
                        LabeledTextField(
                            label: "Title",
                            placeholder: tripType == .local ? "Weekend Outing" : "Beach Vacation",
                            text: $title
                        )

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Date")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            DatePicker(
                                "",
                                selection: $outingDate,
                                displayedComponents: [.date]
                            )
                            .datePickerStyle(.compact)
                            .labelsHidden()
                        }

                        LabeledTextField(
                            label: "Goal",
                            placeholder: tripType == .local ? "Early dinner + short walk" : "Relaxation and fun activities",
                            text: $goal
                        )

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Max stops")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Stepper("\(maxStops)", value: $maxStops, in: 1...6)
                        }
                    }
                }

                primaryAction

                if let itinerary {
                    itinerarySection(itinerary)
                }

                Spacer(minLength: 24)
            }
            .padding(16)
        }
        .navigationTitle(tripType == .local ? "Local Outing" : "Out-of-Town Trip")
        .navigationBarTitleDisplayMode(.inline)
        .overlay {
            if isLoading {
                LoadingOverlay(text: "Building itinerary…")
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(tripType == .local ? "Local Outing" : "Out-of-Town Trip")
                .font(.title).bold()
            Text("Create a calm, sensory-aware plan based on the active profile.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private var primaryAction: some View {
        Button {
            Task { await build() }
        } label: {
            HStack {
                Spacer()
                if isLoading {
                    ProgressView()
                        .controlSize(.small)
                }
                Text(isLoading ? "Building…" : "Build Itinerary")
                    .font(.headline)
                Spacer()
            }
            .padding(.vertical, 14)
        }
        .buttonStyle(.borderedProminent)
        .disabled(isLoading || session.activeProfile == nil || session.yelp == nil)
        .accessibilityHint("Builds an itinerary using Yelp and the active profile")
    }

    private func itinerarySection(_ itinerary: Itinerary) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Itinerary")
                .font(.headline)

            // Navigate to the detailed result view
            NavigationLink(destination: ItineraryResultView(itinerary: itinerary, session: session)) {
                HStack {
                    Text("View Full Itinerary")
                        .font(.subheadline)
                        .foregroundStyle(.white)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
                .background(Color(red: 0.906, green: 0.0, blue: 0.051))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }

            // Summary preview
            CardSection(title: nil) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(itinerary.title).font(.headline)
                    Text("Area: \(itinerary.area)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text("Date: \(itinerary.dateISO)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text("\(itinerary.stops.count) stops planned")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    private func build() async {
        guard session.activeProfile != nil else {
            errorText = "Select or create a profile first."
            return
        }
        guard let profile = session.activeProfile else { return }

        guard let yelp = session.yelp else {
            errorText = "Missing Yelp AI key. Add YELP_API_KEY in Info.plist."
            return
        }

        // Convert Date -> ISO yyyy-MM-dd
        let df = DateFormatter()
        df.calendar = Calendar(identifier: .gregorian)
        df.locale = Locale(identifier: "en_US_POSIX")
        df.timeZone = .current
        df.dateFormat = "yyyy-MM-dd"
        let dateISO = df.string(from: outingDate)

        isLoading = true
        errorText = nil
        defer { isLoading = false }

        do {
            let chatId = UUID().uuidString
            let result = try await yelp.buildItinerary(
                profile: profile,
                latitude: session.latitude,
                longitude: session.longitude,
                chatId: chatId,
                areaLabel: session.areaLabel,
                dateISO: dateISO,
                title: title,
                outingGoal: goal,
                maxStops: maxStops
            )
            itinerary = result
        } catch {
            errorText = "\(error)"
        }
    }
}

// MARK: - UI Helpers

private struct CardSection<Content: View>: View {
    let title: String?
    @ViewBuilder var content: Content

    init(title: String?, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            if let title {
                Text(title)
                    .font(.headline)
            }
            content
        }
        .padding(14)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

private struct LabeledTextField: View {
    let label: String
    let placeholder: String
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
            TextField(placeholder, text: $text)
                .textInputAutocapitalization(.sentences)
                .autocorrectionDisabled(false)
        }
    }
}

private struct ErrorBanner: View {
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "exclamationmark.triangle.fill")
            Text(text)
                .font(.subheadline)
            Spacer(minLength: 0)
        }
        .foregroundStyle(.red)
        .padding(12)
        .background(.red.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

private struct LoadingOverlay: View {
    let text: String

    var body: some View {
        ZStack {
            Color.black.opacity(0.15).ignoresSafeArea()
            VStack(spacing: 12) {
                ProgressView()
                Text(text)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(18)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        }
        .transition(.opacity)
    }
}

private struct ItineraryStopCard: View {
    let stop: Itinerary.Stop

    var body: some View {
        CardSection(title: nil) {
            VStack(alignment: .leading, spacing: 8) {
                Text("\(stop.type.uppercased()): \(stop.name)")
                    .font(.headline)

                HStack(spacing: 8) {
                    Image(systemName: "clock")
                        .foregroundStyle(.secondary)
                    Text(stop.recommendedTime)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Text(stop.whyThisTime)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                if !stop.sensoryRisks.isEmpty {
                    Divider().opacity(0.3)
                    Text("Sensory risks")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(stop.sensoryRisks.joined(separator: ", "))
                        .font(.caption)
                }

                if !stop.mitigation.isEmpty {
                    Divider().opacity(0.3)
                    Text("Mitigation")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(stop.mitigation.joined(separator: "\n"))
                        .font(.caption)
                }
            }
        }
    }
}
// MARK: - View Extensions
extension View {
    func border(bottom: Color, height: CGFloat = 0.5) -> some View {
        VStack(spacing: 0) {
            self
            bottom.frame(height: height)
        }
    }
}

// MARK: - Itinerary Result View (Matches Figma "Your Itinerary" screen)
struct ItineraryResultView: View {
    let itinerary: Itinerary
    @ObservedObject var session: AppSession
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color(red: 0.949, green: 0.949, blue: 0.949)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header
                    HStack(spacing: 12) {
                        Button(action: { dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.black)
                        }
                        
                        Text("Your Itinerary")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(.black)
                        
                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.white)
                    .border(bottom: Color(red: 0.82, green: 0.84, blue: 0.86))
                    
                    VStack(alignment: .leading, spacing: 16) {
                        // Date Header
                        Text(formattedDate)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(red: 0.063, green: 0.063, blue: 0.063))
                            .padding(.horizontal, 10)
                        
                        // Timeline Cards
                        VStack(spacing: 6) {
                            ForEach(itinerary.stops) { stop in
                                ItineraryTimelineCard(stop: stop, session: session)
                            }
                        }
                        .padding(.horizontal, 10)
                        
                        // Action Buttons
                        VStack(spacing: 10) {
                            // Edit Itinerary Button
                            Button(action: {
                                // Edit functionality
                            }) {
                                Text("Edit Itinerary")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(Color(red: 0.906, green: 0.0, blue: 0.051))
                                    .cornerRadius(10)
                            }
                            
                            // View Child-Friendly Version Button
                            Button(action: {
                                // Child-friendly view
                            }) {
                                Text("View Child-Friendly Version")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(Color(red: 0.063, green: 0.063, blue: 0.063))
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(Color.white)
                                    .cornerRadius(10)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                                    )
                            }
                        }
                        .padding(.horizontal, 10)
                        .padding(.top, 8)
                    }
                    .padding(.vertical, 15)
                    
                    Spacer(minLength: 24)
                }
            }
            
            // FAB Button
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {}) {
                        Image(systemName: "plus")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 36, height: 36)
                            .background(Color(red: 0.906, green: 0.0, blue: 0.051))
                            .clipShape(Circle())
                            .shadow(color: Color.black.opacity(0.15), radius: 4, x: 0, y: 2)
                    }
                    .padding(.trailing, 20)
                    .padding(.bottom, 80)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
    
    private var formattedDate: String {
        // Convert ISO date to readable format
        let df = DateFormatter()
        df.dateFormat = "yyyy-MM-dd"
        if let date = df.date(from: itinerary.dateISO) {
            df.dateFormat = "EEEE, MMM d"
            return df.string(from: date)
        }
        return itinerary.dateISO
    }
}

// MARK: - Itinerary Timeline Card
private struct ItineraryTimelineCard: View {
    let stop: Itinerary.Stop
    @ObservedObject var session: AppSession
    
    @State private var showRestaurantDetail = false
    @State private var showStopDetail = false
    
    var body: some View {
        Button(action: {
            if isRestaurant {
                showRestaurantDetail = true
            } else {
                showStopDetail = true
            }
        }) {
            HStack(alignment: .top, spacing: 12) {
                // Icon
                Image(systemName: iconForType)
                    .font(.system(size: 14))
                    .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                    .frame(width: 16, height: 16)
                    .padding(.top, 2)
                
                VStack(alignment: .leading, spacing: 4) {
                    // Time and Activity Type
                    Text("\(stop.recommendedTime) - \(formattedType)")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(Color(red: 0.063, green: 0.063, blue: 0.063))
                    
                    // Name/Location
                    Text(stop.name)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                    
                    // Additional info (whyThisTime or sensory info)
                    if !stop.whyThisTime.isEmpty {
                        Text(stop.whyThisTime)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                    }
                }
                
                Spacer()
                
                // Chevron indicator
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                    .padding(.top, 4)
            }
            .padding(14)
            .background(Color.white)
            .cornerRadius(10)
            .shadow(color: Color.black.opacity(0.1), radius: 1, x: 0, y: 1)
        }
        .buttonStyle(PlainButtonStyle())
        .sheet(isPresented: $showRestaurantDetail) {
            RestaurantDetailView(
                session: session,
                restaurant: createRestaurantFromStop(),
                onBack: { showRestaurantDetail = false },
                onShare: {},
                onReservation: {},
                onAddItinerary: {}
            )
        }
        .sheet(isPresented: $showStopDetail) {
            StopDetailView(stop: stop, onBack: { showStopDetail = false })
        }
    }
    
    private var isRestaurant: Bool {
        let type = stop.type.lowercased()
        return type == "restaurant" || type == "lunch" || type == "dinner" || type == "breakfast" || type == "dining"
    }
    
    private func createRestaurantFromStop() -> Restaurant {
        Restaurant(
            id: stop.id.uuidString,
            name: stop.name,
            description: stop.whyThisTime,
            imageURL: nil,
            address: stop.address ?? "",
            phone: stop.phone ?? "",
            hours: stop.hours ?? stop.recommendedTime,
            sensoryInsights: stop.sensoryRisks,
            cuisineType: "",
            menuItems: [],
            reservationAvailable: true,
            quietTimes: stop.whyThisTime
        )
    }
    
    private var iconForType: String {
        switch stop.type.lowercased() {
        case "travel", "drive":
            return "clock"
        case "restaurant", "lunch", "dinner", "breakfast":
            return "mappin.circle.fill"
        case "break", "rest":
            return "figure.stand"
        case "activity", "visit":
            return "mappin.circle.fill"
        default:
            return "mappin.circle.fill"
        }
    }
    
    private var formattedType: String {
        switch stop.type.lowercased() {
        case "restaurant":
            return "Dining"
        case "break":
            return "Sensory Break"
        case "activity":
            return "Activity"
        case "travel", "drive":
            return "Travel"
        default:
            return stop.type.capitalized
        }
    }
}

// MARK: - Stop Detail View (for non-restaurant stops)
struct StopDetailView: View {
    let stop: Itinerary.Stop
    var onBack: () -> Void
    
    var body: some View {
        ZStack {
            Color(red: 0.956, green: 0.961, blue: 0.965)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: onBack) {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                    }
                    
                    Spacer()
                    
                    Text(formattedType)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                    
                    Spacer()
                    
                    // Invisible spacer to balance header
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.clear)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 14)
                .background(Color.white)
                
                ScrollView {
                    VStack(spacing: 16) {
                        // Icon and Name Card
                        VStack(spacing: 16) {
                            // Type Icon
                            ZStack {
                                Circle()
                                    .fill(Color(red: 0.906, green: 0.0, blue: 0.051).opacity(0.1))
                                    .frame(width: 80, height: 80)
                                
                                Image(systemName: iconForType)
                                    .font(.system(size: 32))
                                    .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                            }
                            
                            Text(stop.name)
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                                .multilineTextAlignment(.center)
                        }
                        .padding(.top, 24)
                        
                        // Address Card (tappable to open Maps)
                        if let address = stop.address, !address.isEmpty {
                            Button(action: { openInMaps(address: address) }) {
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack(spacing: 8) {
                                        Image(systemName: "map")
                                            .font(.system(size: 16))
                                            .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                                        
                                        Text("Address")
                                            .font(.system(size: 15, weight: .semibold))
                                            .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                                        
                                        Spacer()
                                        
                                        Image(systemName: "arrow.up.right.square")
                                            .font(.system(size: 14))
                                            .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                                    }
                                    
                                    Text(address)
                                        .font(.system(size: 14))
                                        .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                                        .multilineTextAlignment(.leading)
                                }
                                .padding(16)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.white)
                                .cornerRadius(12)
                            }
                            .buttonStyle(PlainButtonStyle())
                            .padding(.horizontal, 16)
                        }
                        
                        // Phone Card (tappable to call)
                        if let phone = stop.phone, !phone.isEmpty {
                            Button(action: { callPhoneNumber(phone: phone) }) {
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack(spacing: 8) {
                                        Image(systemName: "phone")
                                            .font(.system(size: 16))
                                            .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                                        
                                        Text("Phone")
                                            .font(.system(size: 15, weight: .semibold))
                                            .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                                        
                                        Spacer()
                                        
                                        Image(systemName: "phone.arrow.up.right")
                                            .font(.system(size: 14))
                                            .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                                    }
                                    
                                    Text(phone)
                                        .font(.system(size: 14))
                                        .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                                }
                                .padding(16)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.white)
                                .cornerRadius(12)
                            }
                            .buttonStyle(PlainButtonStyle())
                            .padding(.horizontal, 16)
                        }
                        
                        // Operating Hours Card
                        if let hours = stop.hours, !hours.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack(spacing: 8) {
                                    Image(systemName: "clock.badge.checkmark")
                                        .font(.system(size: 16))
                                        .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                                    
                                    Text("Operating Hours")
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                                }
                                
                                Text(hours)
                                    .font(.system(size: 14))
                                    .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.white)
                            .cornerRadius(12)
                            .padding(.horizontal, 16)
                        }
                        
                        // Recommended Time Card
                        VStack(alignment: .leading, spacing: 12) {
                            HStack(spacing: 8) {
                                Image(systemName: "clock")
                                    .font(.system(size: 16))
                                    .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                                
                                Text("Recommended Time")
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                            }
                            
                            Text(stop.recommendedTime)
                                .font(.system(size: 14))
                                .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.white)
                        .cornerRadius(12)
                        .padding(.horizontal, 16)
                        
                        // Why This Time Card
                        if !stop.whyThisTime.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack(spacing: 8) {
                                    Image(systemName: "lightbulb")
                                        .font(.system(size: 16))
                                        .foregroundColor(Color(red: 0.906, green: 0.0, blue: 0.051))
                                    
                                    Text("Why This Time?")
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                                }
                                
                                Text(stop.whyThisTime)
                                    .font(.system(size: 14))
                                    .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.white)
                            .cornerRadius(12)
                            .padding(.horizontal, 16)
                        }
                        
                        // Sensory Risks Card
                        if !stop.sensoryRisks.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack(spacing: 8) {
                                    Image(systemName: "exclamationmark.triangle")
                                        .font(.system(size: 16))
                                        .foregroundColor(.orange)
                                    
                                    Text("Sensory Considerations")
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                                }
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    ForEach(stop.sensoryRisks, id: \.self) { risk in
                                        HStack(alignment: .top, spacing: 8) {
                                            Text("•")
                                                .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                                            Text(risk)
                                                .font(.system(size: 14))
                                                .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                                        }
                                    }
                                }
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.white)
                            .cornerRadius(12)
                            .padding(.horizontal, 16)
                        }
                        
                        // Mitigation Tips Card
                        if !stop.mitigation.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack(spacing: 8) {
                                    Image(systemName: "checkmark.shield")
                                        .font(.system(size: 16))
                                        .foregroundColor(.green)
                                    
                                    Text("Helpful Tips")
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundColor(Color(red: 0.06, green: 0.09, blue: 0.16))
                                }
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    ForEach(stop.mitigation, id: \.self) { tip in
                                        HStack(alignment: .top, spacing: 8) {
                                            Image(systemName: "checkmark.circle.fill")
                                                .font(.system(size: 12))
                                                .foregroundColor(.green)
                                                .padding(.top, 2)
                                            Text(tip)
                                                .font(.system(size: 14))
                                                .foregroundColor(Color(red: 0.29, green: 0.333, blue: 0.396))
                                        }
                                    }
                                }
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.white)
                            .cornerRadius(12)
                            .padding(.horizontal, 16)
                        }
                        
                        Spacer(minLength: 40)
                    }
                }
            }
        }
    }
    
    private var formattedType: String {
        switch stop.type.lowercased() {
        case "restaurant":
            return "Dining"
        case "break", "rest":
            return "Sensory Break"
        case "activity", "visit":
            return "Activity"
        case "travel", "drive":
            return "Travel"
        default:
            return stop.type.capitalized
        }
    }
    
    private var iconForType: String {
        switch stop.type.lowercased() {
        case "travel", "drive":
            return "car.fill"
        case "restaurant", "lunch", "dinner", "breakfast":
            return "fork.knife"
        case "break", "rest":
            return "figure.mind.and.body"
        case "activity", "visit":
            return "star.fill"
        default:
            return "mappin.circle.fill"
        }
    }
    
    // MARK: - Actions
    
    private func openInMaps(address: String) {
        let encodedAddress = address.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? address
        if let url = URL(string: "maps://?address=\(encodedAddress)") {
            UIApplication.shared.open(url)
        } else if let url = URL(string: "https://maps.apple.com/?address=\(encodedAddress)") {
            UIApplication.shared.open(url)
        }
    }
    
    private func callPhoneNumber(phone: String) {
        let cleanedPhone = phone.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
        if let url = URL(string: "tel://\(cleanedPhone)") {
            UIApplication.shared.open(url)
        }
    }
}