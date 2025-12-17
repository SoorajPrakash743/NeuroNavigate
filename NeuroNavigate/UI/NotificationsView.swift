import SwiftUI

struct NotificationsView: View {
    @ObservedObject var session: AppSession
    var onContinue: () -> Void

    var body: some View {
        ZStack {
            Color(red: 0.956, green: 0.961, blue: 0.965) // #f3f4f6
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Status bar
                StatusBar()

                // Main content
                VStack(spacing: 32) {
                    // Icon
                    ZStack {
                        Circle()
                            .fill(Color(red: 0.95, green: 0.95, blue: 0.97))
                            .frame(width: 96, height: 96)

                        Image(systemName: "bell.fill")
                            .font(.system(size: 48))
                            .foregroundColor(Color(red: 0.902, green: 0, blue: 0.043))
                    }
                    .frame(maxWidth: .infinity, alignment: .center)

                    // Heading
                    Text("Enable Notifications")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                        .frame(maxWidth: .infinity, alignment: .center)

                    // Description
                    Text("Get helpful reminders for upcoming reservations and activities. We'll notify you about quiet times and sensory-friendly opportunities tailored to your child's needs.")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                        .frame(maxWidth: .infinity, alignment: .center)

                    // Buttons
                    VStack(spacing: 12) {
                        Button(action: {
                            session.requestNotificationPermission { _ in
                                onContinue()
                            }
                        }) {
                            Text("Allow")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 48)
                                .background(Color(red: 0.902, green: 0, blue: 0.043))
                                .cornerRadius(10)
                        }

                        Button(action: onContinue) {
                            Text("Not Now")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                                .frame(maxWidth: .infinity)
                                .frame(height: 48)
                                .background(Color.white)
                                .cornerRadius(10)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color(red: 0.82, green: 0.84, blue: 0.86), lineWidth: 1)
                                )
                        }
                    }

                    Spacer()
                }
                .padding(.horizontal, 24)
                .padding(.top, 48)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}
