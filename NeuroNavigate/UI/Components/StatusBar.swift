import SwiftUI

struct StatusBar: View {
    var body: some View {
        HStack(spacing: 8) {
            Text("9:41")
                .font(.system(size: 14, weight: .semibold))
            
            Spacer()
            
            HStack(spacing: 4) {
                Image(systemName: "wifi")
                Image(systemName: "battery.100")
            }
            .font(.system(size: 12))
        }
        .padding(.horizontal, 16)
        .frame(height: 44)
        .background(Color.white)
    }
}

#Preview {
    StatusBar()
}
