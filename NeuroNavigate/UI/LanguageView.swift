import SwiftUI

struct LanguageView: View {
    @ObservedObject var session: AppSession
    var onContinue: () -> Void

    @State private var selectedOption: Int = 0 // 0: device, 1: primary, 2: secondary

    var body: some View {
        ZStack {
            // Background
            Color(red: 0.956, green: 0.961, blue: 0.965) // #f3f4f6
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Status bar area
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

                // Main content
                VStack(spacing: 24) {
                    // Heading
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Choose your preferred app language:")
                            .font(.system(size: 16, weight: .regular))
                            .lineLimit(2)
                            .frame(height: 48, alignment: .topLeading)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    // Radio options
                    VStack(spacing: 12) {
                        LanguageRadioOption(
                            title: "Use device language (recommended)",
                            isSelected: selectedOption == 0,
                            action: { selectedOption = 0 }
                        )

                        LanguageRadioOption(
                            title: "Choose parent primary language",
                            isSelected: selectedOption == 1,
                            action: { selectedOption = 1 }
                        )

                        LanguageRadioOption(
                            title: "Choose parent secondary language (optional)",
                            isSelected: selectedOption == 2,
                            action: { selectedOption = 2 }
                        )
                    }

                    // Continue button
                    Button(action: onContinue) {
                        Text("Continue")
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 24)
                            .background(Color(red: 0.902, green: 0, blue: 0.043)) // #e7000b
                            .cornerRadius(10)
                    }

                    Spacer()
                }
                .padding(.horizontal, 24)
                .padding(.top, 56)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            }
        }
        .navigationBarHidden(true)
    }
}

struct LanguageRadioOption: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                // Radio button circle
                ZStack {
                    Circle()
                        .stroke(Color(red: 0.6, green: 0.631, blue: 0.686), lineWidth: 2) // #99a1af
                        .frame(width: 20, height: 20)

                    if isSelected {
                        Circle()
                            .fill(Color(red: 0.902, green: 0, blue: 0.043)) // #e7000b
                            .frame(width: 10, height: 10)
                    }
                }

                // Title text
                Text(title)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224)) // #1e2939
                    .lineLimit(2)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Spacer()
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .frame(height: 56)
            .background(Color.white)
            .border(Color(red: 0.820, green: 0.835, blue: 0.859), width: 1) // #d1d5dc
            .cornerRadius(10)
        }
    }
}
