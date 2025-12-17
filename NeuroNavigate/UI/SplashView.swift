import SwiftUI

struct SplashView: View {
    var onContinue: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            Text("NeuroNavigate")
                .font(.system(size: 40, weight: .bold))
            Text("Powered by Yelp")
                .font(.headline)
                .opacity(0.7)
            Spacer()
            Button("Continue", action: onContinue)
                .buttonStyle(.borderedProminent)
                .padding(.bottom, 24)
        }
        .padding()
    }
}