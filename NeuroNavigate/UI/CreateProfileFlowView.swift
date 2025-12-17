import SwiftUI

struct CreateProfileFlowView: View {
    @ObservedObject var session: AppSession
    var editProfileID: UUID?
    var onSaved: () -> Void

    @State private var step: Int = 0
    @State private var showNameRequiredAlert = false

    // Profile fields
    @State private var name = ""
    @State private var avatarIndex = 0
    @State private var noise: NoiseLevel = .low
    @State private var lighting: SensitivityLevel = .high
    @State private var triggers: [String] = []
    @State private var customTrigger = ""

    @State private var safeFoods: [String] = []
    @State private var newSafeFood = ""
    @State private var aversions: [String] = []
    @State private var newAversion = ""
    @State private var culturalComfort: [String] = []
    @State private var dietary: Set<DietaryRule> = []
    @State private var allergies: [String] = []
    @State private var newAllergy = ""

    @State private var communication: CommunicationMode = .verbal
    @State private var routine: RoutinePreference = .flexibleRoutine
    @State private var waitTol: WaitTolerance = .short
    @State private var seating: SeatingPref = .noPreference
    
    private var isNameValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private func loadFromProfile(_ p: ChildProfile) {
        name = p.name
        avatarIndex = p.avatarIndex
        noise = p.noiseSensitivity
        lighting = p.lightingSensitivity
        triggers = p.triggers
        safeFoods = p.safeFoods
        aversions = p.foodAversions
        culturalComfort = p.culturalFoodComfort
        dietary = Set(p.dietaryRestrictions.filter { $0 != .none })
        allergies = p.allergies
        communication = p.communication
        routine = p.routinePreference
        waitTol = p.waitTolerance
        seating = p.seatingPreference
        session.selectedLanguage = p.languageCode
        session.translationNeeded = p.translationNeeded
    }

    private func saveProfile() {
        let profile = ChildProfile(
            id: editProfileID ?? UUID(),
            name: name,
            avatarIndex: avatarIndex,
            languageCode: session.selectedLanguage,
            translationNeeded: session.translationNeeded,
            noiseSensitivity: noise,
            lightingSensitivity: lighting,
            triggers: triggers,
            safeFoods: safeFoods,
            foodAversions: aversions,
            culturalFoodComfort: culturalComfort,
            dietaryRestrictions: dietary.isEmpty ? [.none] : Array(dietary),
            allergies: allergies,
            communication: communication,
            routinePreference: routine,
            waitTolerance: waitTol,
            seatingPreference: seating
        )

        if let idx = session.profiles.firstIndex(where: { $0.id == profile.id }) {
            session.profiles[idx] = profile
        } else {
            session.profiles.append(profile)
        }
        session.activeProfile = profile
        onSaved()
    }

    var body: some View {
        ZStack {
            Color(red: 0.956, green: 0.961, blue: 0.965) // #f3f4f6
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Status bar
                StatusBar()

                // Header with progress
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(editProfileID == nil ? "Create Profile" : "Edit Profile")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224)) // #1e2939
                            Text("Step \(step + 1) of 6")
                                .font(.system(size: 12, weight: .regular))
                                .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                        }
                        Spacer()
                    }

                    // Progress dots
                    HStack(spacing: 8) {
                        ForEach(0..<6, id: \.self) { idx in
                            Capsule()
                                .fill(idx < step ? Color(red: 0.902, green: 0, blue: 0.043) : Color(red: 0.82, green: 0.84, blue: 0.86))
                                .frame(width: idx == step ? 24 : 12, height: 4)
                                .animation(.easeInOut(duration: 0.2), value: step)
                        }
                        Spacer()
                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 16)
                .background(Color.white)

                // Content
                ZStack {
                    Group {
                        switch step {
                        case 0: stepBasicInfo
                        case 1: stepSensory
                        case 2: stepFood
                        case 3: stepCommunication
                        case 4: stepRoutine
                        default: stepReview
                        }
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)

                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            if let id = editProfileID, let profile = session.profiles.first(where: { $0.id == id }) {
                loadFromProfile(profile)
            }
        }
    }

    // MARK: - Step 0: Basic Info
    private var stepBasicInfo: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Name
                VStack(alignment: .leading, spacing: 8) {
                    Text("Child's Name")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))

                    TextField("Enter name", text: $name)
                        .font(.system(size: 14, weight: .regular))
                        .padding(12)
                        .background(Color.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                        )
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)

                // Avatar selection
                VStack(alignment: .leading, spacing: 12) {
                    Text("Choose Avatar")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 5), spacing: 16) {
                        ForEach(0..<10, id: \.self) { idx in
                            Button {
                                avatarIndex = idx
                            } label: {
                                Circle()
                                    .strokeBorder(
                                        avatarIndex == idx ? Color(red: 0.902, green: 0, blue: 0.043) : Color(red: 0.82, green: 0.84, blue: 0.86),
                                        lineWidth: 2
                                    )
                                    .frame(width: 48, height: 48)
                                    .overlay(Text("👤").font(.system(size: 20)))
                            }
                        }
                    }
                    .padding(.horizontal, 24)
                }

                Spacer(minLength: 120)
            }
        }
        .safeAreaInset(edge: .bottom) { buttonBar }
    }

    // MARK: - Step 1: Sensory
    private var stepSensory: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Noise
                VStack(alignment: .leading, spacing: 12) {
                    Text("Noise Sensitivity")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    Picker("Noise", selection: $noise) {
                        ForEach(NoiseLevel.allCases, id: \.self) { level in
                            Text(level.rawValue.capitalized).tag(level)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 24)
                }

                // Lighting
                VStack(alignment: .leading, spacing: 12) {
                    Text("Lighting Sensitivity")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    Picker("Lighting", selection: $lighting) {
                        ForEach(SensitivityLevel.allCases, id: \.self) { level in
                            Text(level.rawValue.capitalized).tag(level)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 24)
                }

                // Triggers
                VStack(alignment: .leading, spacing: 12) {
                    Text("Sensory Triggers")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    VStack(spacing: 10) {
                        if !triggers.isEmpty {
                            FlowLayout(spacing: 8) {
                                ForEach(triggers, id: \.self) { trigger in
                                    HStack(spacing: 6) {
                                        Text(trigger)
                                            .font(.system(size: 12, weight: .regular))
                                        Button {
                                            triggers.removeAll { $0 == trigger }
                                        } label: {
                                            Image(systemName: "xmark")
                                                .font(.system(size: 10, weight: .semibold))
                                        }
                                    }
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(Color(red: 0.902, green: 0, blue: 0.043).opacity(0.1))
                                    .cornerRadius(16)
                                }
                            }
                        }

                        HStack(spacing: 8) {
                            TextField("Add trigger", text: $customTrigger)
                                .font(.system(size: 14, weight: .regular))
                                .padding(10)
                                .background(Color.white)
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                                )

                            Button("Add") {
                                let trimmed = customTrigger.trimmingCharacters(in: .whitespacesAndNewlines)
                                if !trimmed.isEmpty {
                                    triggers.append(trimmed)
                                    customTrigger = ""
                                }
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 10)
                            .background(Color(red: 0.902, green: 0, blue: 0.043))
                            .foregroundColor(.white)
                            .cornerRadius(8)
                            .font(.system(size: 12, weight: .semibold))
                        }
                    }
                    .padding(.horizontal, 24)
                }

                Spacer(minLength: 120)
            }
            .padding(.top, 16)
        }
        .safeAreaInset(edge: .bottom) { buttonBar }
    }

    // MARK: - Step 2: Food
    private var stepFood: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Safe foods
                VStack(alignment: .leading, spacing: 12) {
                    Text("Safe Foods")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    VStack(spacing: 10) {
                        if !safeFoods.isEmpty {
                            FlowLayout(spacing: 8) {
                                ForEach(safeFoods, id: \.self) { food in
                                    HStack(spacing: 6) {
                                        Text(food)
                                            .font(.system(size: 12, weight: .regular))
                                        Button {
                                            safeFoods.removeAll { $0 == food }
                                        } label: {
                                            Image(systemName: "xmark")
                                                .font(.system(size: 10, weight: .semibold))
                                        }
                                    }
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(Color(red: 0.902, green: 0, blue: 0.043).opacity(0.1))
                                    .cornerRadius(16)
                                }
                            }
                        }

                        HStack(spacing: 8) {
                            TextField("Add food", text: $newSafeFood)
                                .font(.system(size: 14, weight: .regular))
                                .padding(10)
                                .background(Color.white)
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                                )

                            Button("Add") {
                                let trimmed = newSafeFood.trimmingCharacters(in: .whitespacesAndNewlines)
                                if !trimmed.isEmpty {
                                    safeFoods.append(trimmed)
                                    newSafeFood = ""
                                }
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 10)
                            .background(Color(red: 0.902, green: 0, blue: 0.043))
                            .foregroundColor(.white)
                            .cornerRadius(8)
                            .font(.system(size: 12, weight: .semibold))
                        }
                    }
                    .padding(.horizontal, 24)
                }

                // Dietary restrictions
                VStack(alignment: .leading, spacing: 12) {
                    Text("Dietary Restrictions")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    VStack(spacing: 10) {
                        ForEach(DietaryRule.allCases.filter { $0 != .none }, id: \.self) { rule in
                            Toggle(rule.displayName, isOn: Binding(
                                get: { dietary.contains(rule) },
                                set: { isOn in
                                    if isOn {
                                        dietary.insert(rule)
                                    } else {
                                        dietary.remove(rule)
                                    }
                                }
                            ))
                            .tint(Color(red: 0.902, green: 0, blue: 0.043))
                        }
                    }
                    .padding(.horizontal, 24)
                }

                // Allergies
                VStack(alignment: .leading, spacing: 12) {
                    Text("Allergies")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    VStack(spacing: 10) {
                        if !allergies.isEmpty {
                            FlowLayout(spacing: 8) {
                                ForEach(allergies, id: \.self) { allergy in
                                    HStack(spacing: 6) {
                                        Text(allergy)
                                            .font(.system(size: 12, weight: .regular))
                                        Button {
                                            allergies.removeAll { $0 == allergy }
                                        } label: {
                                            Image(systemName: "xmark")
                                                .font(.system(size: 10, weight: .semibold))
                                        }
                                    }
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(Color(red: 0.902, green: 0, blue: 0.043).opacity(0.1))
                                    .cornerRadius(16)
                                }
                            }
                        }

                        HStack(spacing: 8) {
                            TextField("Add allergy", text: $newAllergy)
                                .font(.system(size: 14, weight: .regular))
                                .padding(10)
                                .background(Color.white)
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                                )

                            Button("Add") {
                                let trimmed = newAllergy.trimmingCharacters(in: .whitespacesAndNewlines)
                                if !trimmed.isEmpty {
                                    allergies.append(trimmed)
                                    newAllergy = ""
                                }
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 10)
                            .background(Color(red: 0.902, green: 0, blue: 0.043))
                            .foregroundColor(.white)
                            .cornerRadius(8)
                            .font(.system(size: 12, weight: .semibold))
                        }
                    }
                    .padding(.horizontal, 24)
                }

                Spacer(minLength: 120)
            }
            .padding(.top, 16)
        }
        .safeAreaInset(edge: .bottom) { buttonBar }
    }

    // MARK: - Step 3: Communication
    private var stepCommunication: some View {
        ScrollView {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Communication Mode")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    Picker("Communication", selection: $communication) {
                        ForEach(CommunicationMode.allCases, id: \.self) { mode in
                            Text(mode.displayName).tag(mode)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 24)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Language")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    VStack(spacing: 12) {
                        Text(LanguageCatalog.name(for: session.selectedLanguage))
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(12)
                            .background(Color.white)
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                            )

                        Toggle("Translation Needed", isOn: $session.translationNeeded)
                            .tint(Color(red: 0.902, green: 0, blue: 0.043))
                            .padding(.horizontal, 12)
                    }
                    .padding(.horizontal, 24)
                }

                Spacer(minLength: 120)
            }
            .padding(.top, 16)
        }
        .safeAreaInset(edge: .bottom) { buttonBar }
    }

    // MARK: - Step 4: Routine
    private var stepRoutine: some View {
        ScrollView {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Routine Preference")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    Picker("Routine", selection: $routine) {
                        ForEach(RoutinePreference.allCases, id: \.self) { r in
                            Text(r.displayName).tag(r)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 24)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Wait Time Tolerance")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    Picker("Wait", selection: $waitTol) {
                        ForEach(WaitTolerance.allCases, id: \.self) { w in
                            Text(w.displayName).tag(w)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 24)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Seating Preference")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .padding(.horizontal, 24)

                    Picker("Seating", selection: $seating) {
                        ForEach(SeatingPref.allCases, id: \.self) { s in
                            Text(s.displayName).tag(s)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 24)
                }

                Spacer(minLength: 120)
            }
            .padding(.top, 16)
        }
        .safeAreaInset(edge: .bottom) { buttonBar }
    }

    // MARK: - Step 5: Review
    private var stepReview: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("Profile Summary")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                VStack(alignment: .leading, spacing: 10) {
                    summaryRow("Name", name)
                    summaryRow("Avatar", "\(avatarIndex)")
                    summaryRow("Noise Sensitivity", noise.rawValue.capitalized)
                    summaryRow("Lighting Sensitivity", lighting.rawValue.capitalized)
                    summaryRow("Sensory Triggers", triggers.isEmpty ? "None" : triggers.joined(separator: ", "))
                    summaryRow("Safe Foods", safeFoods.isEmpty ? "None" : safeFoods.joined(separator: ", "))
                    summaryRow("Aversions", aversions.isEmpty ? "None" : aversions.joined(separator: ", "))
                    summaryRow("Dietary", dietary.isEmpty ? "None" : dietary.map { $0.displayName }.joined(separator: ", "))
                    summaryRow("Allergies", allergies.isEmpty ? "None" : allergies.joined(separator: ", "))
                    summaryRow("Communication", communication.displayName)
                    summaryRow("Routine", routine.displayName)
                    summaryRow("Wait Tolerance", waitTol.displayName)
                    summaryRow("Seating", seating.displayName)
                }
                .padding(16)
                .background(Color.white)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                )
                .padding(.horizontal, 24)

                Spacer(minLength: 120)
            }
        }
        .safeAreaInset(edge: .bottom) {
            HStack(spacing: 12) {
                Button("Back") { step -= 1 }
                    .frame(maxWidth: .infinity)
                    .padding(12)
                    .background(Color.white)
                    .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
                    .cornerRadius(10)
                    .font(.system(size: 14, weight: .semibold))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color(red: 0.902, green: 0, blue: 0.043), lineWidth: 1)
                    )

                Button("Save Profile") {
                    if isNameValid {
                        saveProfile()
                    } else {
                        showNameRequiredAlert = true
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(12)
                .background(isNameValid ? Color(red: 0.902, green: 0, blue: 0.043) : Color(red: 0.82, green: 0.84, blue: 0.86))
                .foregroundColor(.white)
                .cornerRadius(10)
                .font(.system(size: 14, weight: .semibold))
            }
            .padding(16)
            .background(Color.white)
        }
    }

    private var buttonBar: some View {
        HStack(spacing: 12) {
            Button("Back") { step = max(0, step - 1) }
                .disabled(step == 0)
                .frame(maxWidth: .infinity)
                .padding(12)
                .background(step == 0 ? Color(red: 0.82, green: 0.84, blue: 0.86).opacity(0.5) : Color.white)
                .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
                .cornerRadius(10)
                .font(.system(size: 14, weight: .semibold))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(red: 0.902, green: 0, blue: 0.043), lineWidth: 1)
                )

            Button(step == 4 ? "Review" : "Next") {
                // Validate name on step 0 before proceeding
                if step == 0 && !isNameValid {
                    showNameRequiredAlert = true
                } else {
                    step = min(5, step + 1)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(12)
            .background(Color(red: 0.902, green: 0, blue: 0.043))
            .foregroundColor(.white)
            .cornerRadius(10)
            .font(.system(size: 14, weight: .semibold))
        }
        .padding(16)
        .background(Color.white)
        .alert("Name Required", isPresented: $showNameRequiredAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Please enter a name for the child profile.")
        }
    }

    private func summaryRow(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label)
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
            Spacer()
            Text(value)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
        }
    }
}

// MARK: - Flow Layout for wrapping
private struct FlowLayout<Content: View>: View {
    let spacing: CGFloat
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: spacing) {
            HStack(spacing: spacing) {
                content()
            }
        }
    }
}

// MARK: - Extensions for display names
extension CommunicationMode {
    var displayName: String {
        switch self {
        case .verbal: return "Verbal"
        case .semiVerbal: return "Semi-verbal"
        case .nonVerbal: return "Non-verbal"
        }
    }
}

extension RoutinePreference {
    var displayName: String {
        switch self {
        case .strictRoutine: return "Strict Routine"
        case .flexibleRoutine: return "Flexible Routine"
        case .mixed: return "Mixed"
        }
    }
}

extension WaitTolerance {
    var displayName: String {
        switch self {
        case .short: return "Short (< 15 min)"
        case .medium: return "Medium (15-30 min)"
        case .long: return "Long (30+ min)"
        }
    }
}

extension SeatingPref {
    var displayName: String {
        switch self {
        case .booth: return "Booth"
        case .corner: return "Corner"
        case .awayFromKitchen: return "Away from Kitchen"
        case .outdoor: return "Outdoor"
        case .noPreference: return "No Preference"
        }
    }
}

extension DietaryRule {
    var displayName: String {
        switch self {
        case .vegetarian: return "Vegetarian"
        case .halal: return "Halal"
        case .glutenFree: return "Gluten-Free"
        case .nutFree: return "Nut-Free"
        case .dairyFree: return "Dairy-Free"
        case .none: return "None"
        }
    }
}
