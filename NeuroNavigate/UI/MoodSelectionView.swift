import SwiftUI

struct MoodOption: Identifiable {
    let id = UUID()
    let title: String
    let description: String
}

struct MoodSelectionView: View {
    @ObservedObject var session: AppSession
    @Environment(\.dismiss) var dismiss
    var onNext: (String) -> Void
    var onSkip: () -> Void
    
    @State private var selectedMood: String = "Feeling Adventurous"
    
    let moodOptions: [MoodOption] = [
        MoodOption(title: "Feeling Adventurous", description: "Open to trying new places today."),
        MoodOption(title: "Need Predictability", description: "Prefer familiar, quieter, calmer environments."),
        MoodOption(title: "Low Energy", description: "Soft, easy outings with low stimulation."),
        MoodOption(title: "Sensory Fragile", description: "Highly sensory-sensitive today; safest options."),
        MoodOption(title: "Comfort Food", description: "Stick to culturally familiar & safe meals.")
    ]

    var body: some View {
        ZStack {
            Color(red: 0.953, green: 0.957, blue: 0.961) // #f3f4f6
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Status bar
                StatusBar()

                // Header with Back Button
                HStack(spacing: 16) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(Color(red: 0.04, green: 0.04, blue: 0.04))
                    }
                    
                    Text("Mood Selection")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(red: 0.04, green: 0.04, blue: 0.04))
                    
                    Spacer()
                }
                .padding(.horizontal, 24)
                .frame(height: 39)
                .background(Color.white)
                .overlay(alignment: .bottom) {
                    Divider()
                        .background(Color(red: 0.82, green: 0.84, blue: 0.86))
                }

                // Content
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        // Question Header
                        VStack(alignment: .center, spacing: 2) {
                            Text("How is your child feeling today?")
                                .font(.system(size: 16, weight: .regular))
                                .foregroundColor(Color(red: 0.04, green: 0.04, blue: 0.04))
                            
                            Text("This helps us choose the most suitable places.")
                                .font(.system(size: 12, weight: .regular))
                                .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.bottom, 4)

                        // Mood Options
                        ForEach(moodOptions) { option in
                            MoodOptionCard(
                                title: option.title,
                                description: option.description,
                                isSelected: selectedMood == option.title,
                                onTap: { selectedMood = option.title }
                            )
                        }

                        // Action Buttons
                        VStack(spacing: 6) {
                            Button(action: { onNext(selectedMood) }) {
                                Text("Next")
                                    .font(.system(size: 14, weight: .regular))
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 32)
                                    .background(Color(red: 0.906, green: 0, blue: 0.043)) // #e7000b
                                    .cornerRadius(10)
                            }

                            Button(action: onSkip) {
                                Text("Skip Mood Selection")
                                    .font(.system(size: 14, weight: .regular))
                                    .foregroundColor(Color(red: 0.212, green: 0.255, blue: 0.325)) // #364153
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 34)
                                    .background(Color.clear)
                                    .cornerRadius(10)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                                    )
                            }
                        }
                        .padding(.top, 8)
                    }
                    .padding(.horizontal, 12)
                    .padding(.top, 12)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

// MARK: - Mood Option Card
private struct MoodOptionCard: View {
    let title: String
    let description: String
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(alignment: .top, spacing: 8) {
                // Radio Button
                ZStack {
                    Circle()
                        .stroke(isSelected ? Color(red: 0.906, green: 0, blue: 0.043) : Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 2)
                        .frame(width: 20, height: 20)
                    
                    if isSelected {
                        Circle()
                            .fill(Color(red: 0.906, green: 0, blue: 0.043))
                            .frame(width: 12, height: 12)
                    }
                }
                .padding(.top, 2)

                // Text Content
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(Color(red: 0.063, green: 0.094, blue: 0.157)) // #101828
                    
                    Text(description)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4)) // #4a5565
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()
            }
            .padding(11)
            .background(Color.white)
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color(red: 0.898, green: 0.906, blue: 0.918), lineWidth: 1) // #e5e7eb
            )
            .shadow(color: Color.black.opacity(0.05), radius: 1, x: 0, y: 1)
        }
    }
}