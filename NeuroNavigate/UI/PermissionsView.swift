import SwiftUI

struct PermissionsView: View {
    @ObservedObject var session: AppSession
    var onContinue: () -> Void

    var body: some View {
        ZStack {
            Color(red: 0.953, green: 0.957, blue: 0.961) // #f3f4f6
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Status bar
                StatusBar()

                // Main content - centered vertically
                Spacer()
                
                VStack(spacing: 16) {
                    // Icon in gray circle
                    ZStack {
                        Circle()
                            .fill(Color(red: 0.898, green: 0.906, blue: 0.918)) // #e5e7eb
                            .frame(width: 96, height: 96)

                        Image(systemName: "location.fill")
                            .font(.system(size: 48))
                            .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
                    }
                    .padding(.bottom, 16)

                    // Heading
                    Text("Location Access")
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(Color(red: 0.04, green: 0.04, blue: 0.04))

                    // Description
                    Text("We use your location to find nearby sensory-friendly places and restaurants that work for your family.")
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(Color(red: 0.29, green: 0.33, blue: 0.4))
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                        .padding(.horizontal, 32)
                }
                
                Spacer()

                // Buttons at bottom
                VStack(spacing: 12) {
                    Button(action: {
                        session.requestLocationPermission()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                            onContinue()
                        }
                    }) {
                        Text("Allow")
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 24)
                            .background(Color(red: 0.906, green: 0, blue: 0.043)) // #e7000b
                            .cornerRadius(10)
                    }

                    Button(action: onContinue) {
                        Text("Not Now")
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(Color(red: 0.212, green: 0.255, blue: 0.325)) // #364153
                            .frame(maxWidth: .infinity)
                            .frame(height: 26)
                            .background(Color.clear)
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                            )
                    }
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 100)
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}
