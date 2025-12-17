import SwiftUI

struct ProfileSelectionView: View {
    @ObservedObject var session: AppSession
    var onSelectProfile: () -> Void
    var onCreateNew: () -> Void
    var onEdit: (UUID) -> Void
    
    @State private var selectedProfiles: Set<UUID> = []
    @State private var showNoSelectionAlert = false
    @State private var profileToDelete: ChildProfile?
    @State private var showDeleteConfirmation = false

    var body: some View {
        ZStack {
            Color(red: 0.956, green: 0.961, blue: 0.965) // #f3f4f6
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Status bar
                HStack {
                    Text("9:41")
                        .font(.system(size: 12))
                        .foregroundColor(.black)
                    Spacer()
                    HStack(spacing: 2) {
                        ForEach(0..<5, id: \.self) { _ in
                            Circle()
                                .fill(Color.black)
                                .frame(width: 4, height: 4)
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .frame(height: 44)
                .background(Color.white)

                // Content
                VStack(spacing: 0) {
                    // Header with title and description
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Select Child Profile")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color(red: 0.063, green: 0.063, blue: 0.063))
                        
                        Text("Select one or more profiles to customize your search")
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)

                    ScrollView {
                        VStack(spacing: 12) {
                            if session.profiles.isEmpty {
                                // Empty state
                                EmptyProfileState(onCreateNew: onCreateNew)
                            } else {
                                // Profile cards
                                ForEach(session.profiles) { profile in
                                    ProfileSelectionCard(
                                        profile: profile,
                                        isSelected: selectedProfiles.contains(profile.id),
                                        onToggleSelect: {
                                            if selectedProfiles.contains(profile.id) {
                                                selectedProfiles.remove(profile.id)
                                            } else {
                                                selectedProfiles.insert(profile.id)
                                            }
                                        },
                                        onEdit: {
                                            onEdit(profile.id)
                                        },
                                        onDelete: {
                                            profileToDelete = profile
                                            showDeleteConfirmation = true
                                        }
                                    )
                                }

                                // Add new profile button
                                Button(action: onCreateNew) {
                                    HStack {
                                        Image(systemName: "plus")
                                            .font(.system(size: 14, weight: .semibold))
                                        Text("Add New Profile")
                                            .font(.system(size: 14, weight: .regular))
                                    }
                                    .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 44)
                                    .background(Color.white)
                                    .border(Color(red: 0.82, green: 0.84, blue: 0.86), width: 1)
                                    .cornerRadius(10)
                                }
                                .padding(.horizontal, 16)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    }
                    
                    Spacer()
                    
                    // Continue button
                    Button(action: {
                        if selectedProfiles.isEmpty {
                            showNoSelectionAlert = true
                        } else {
                            // Set active profile to the first selected profile
                            if let firstSelectedId = selectedProfiles.first,
                               let selectedProfile = session.profiles.first(where: { $0.id == firstSelectedId }) {
                                session.activeProfile = selectedProfile
                            }
                            onSelectProfile()
                        }
                    }) {
                        Text("Continue")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .background(selectedProfiles.isEmpty ? Color(red: 0.82, green: 0.84, blue: 0.86) : Color(red: 0.902, green: 0, blue: 0.043))
                            .cornerRadius(10)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)

                // Navigation bar
                HStack(spacing: 24) {
                    HStack(spacing: 6) {
                        Image(systemName: "house.fill")
                            .font(.system(size: 20))
                        Text("Home")
                            .font(.system(size: 12, weight: .regular))
                    }
                    .foregroundColor(.black)

                    HStack(spacing: 6) {
                        Image(systemName: "heart.fill")
                            .font(.system(size: 20))
                        Text("Saved")
                            .font(.system(size: 12, weight: .regular))
                    }
                    .foregroundColor(.gray)

                    HStack(spacing: 6) {
                        Image(systemName: "calendar")
                            .font(.system(size: 20))
                        Text("Itineraries")
                            .font(.system(size: 12, weight: .regular))
                    }
                    .foregroundColor(.gray)

                    HStack(spacing: 6) {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 20))
                        Text("Settings")
                            .font(.system(size: 12, weight: .regular))
                    }
                    .foregroundColor(.gray)

                    Spacer()
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .frame(height: 56)
                .background(Color.white)
            }
        }
        .navigationBarHidden(true)
        .alert("No Profile Selected", isPresented: $showNoSelectionAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Please select at least one child profile to continue.")
        }
        .alert("Delete Profile", isPresented: $showDeleteConfirmation) {
            Button("Cancel", role: .cancel) {
                profileToDelete = nil
            }
            Button("Delete", role: .destructive) {
                if let profile = profileToDelete {
                    // Remove from selected profiles if selected
                    selectedProfiles.remove(profile.id)
                    // Remove from session profiles
                    session.profiles.removeAll { $0.id == profile.id }
                    // Clear active profile if it was deleted
                    if session.activeProfile?.id == profile.id {
                        session.activeProfile = nil
                    }
                    profileToDelete = nil
                }
            }
        } message: {
            Text("Are you sure you want to delete \(profileToDelete?.name ?? "this profile")? This action cannot be undone.")
        }
    }
}

struct ProfileSelectionCard: View {
    let profile: ChildProfile
    let isSelected: Bool
    let onToggleSelect: () -> Void
    let onEdit: () -> Void
    let onDelete: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            // Checkbox
            Button(action: onToggleSelect) {
                ZStack {
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1.5)
                        .frame(width: 24, height: 24)
                    
                    if isSelected {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color(red: 0.902, green: 0, blue: 0.043))
                            .frame(width: 24, height: 24)
                        
                        Image(systemName: "checkmark")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundColor(.white)
                    }
                }
            }
            
            // Avatar
            Circle()
                .fill(Color(red: 0.85, green: 0.86, blue: 0.88))
                .frame(width: 48, height: 48)
                .overlay(
                    Text(profile.name.prefix(1).uppercased())
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                )

            // Profile info
            VStack(alignment: .leading, spacing: 2) {
                Text(profile.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color(red: 0.063, green: 0.063, blue: 0.063))

                Text("Age \(calculateAge(from: profile.languageCode))")
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
            }

            Spacer()

            // Edit button
            Button(action: onEdit) {
                Image(systemName: "pencil")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
                    .frame(width: 32, height: 32)
            }
            
            // Delete button
            Button(action: onDelete) {
                Image(systemName: "trash")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
                    .frame(width: 32, height: 32)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 12)
        .background(Color.white)
        .cornerRadius(10)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color(red: 0.9, green: 0.91, blue: 0.92), lineWidth: 1)
        )
    }
    
    private func calculateAge(from languageCode: String) -> Int {
        // Placeholder: In real app, calculate from birth date
        // For now, return a reasonable age based on name
        return 7
    }
}

struct EmptyProfileState: View {
    let onCreateNew: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            // Icon
            ZStack {
                Circle()
                    .fill(Color(red: 0.95, green: 0.95, blue: 0.97))
                    .frame(width: 96, height: 96)

                Image(systemName: "person.fill")
                    .font(.system(size: 48))
                    .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
            }
            .frame(maxWidth: .infinity, alignment: .center)

            // Text
            Text("Welcome to NeuroNavigate")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.black)
                .frame(maxWidth: .infinity, alignment: .center)

            Text("Let's set up your first child profile to get personalized recommendations and itineraries.")
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                .lineLimit(4)
                .frame(maxWidth: .infinity, alignment: .center)

            // Button
            Button(action: onCreateNew) {
                HStack {
                    Image(systemName: "plus")
                        .font(.system(size: 12, weight: .semibold))
                    Text("Add Child Profile")
                        .font(.system(size: 14, weight: .regular))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 24)
                .background(Color(red: 0.902, green: 0, blue: 0.043))
                .cornerRadius(10)
            }
            .padding(.horizontal, 24)

            Spacer()
        }
        .padding(.vertical, 32)
        .padding(.horizontal, 24)
    }
}
