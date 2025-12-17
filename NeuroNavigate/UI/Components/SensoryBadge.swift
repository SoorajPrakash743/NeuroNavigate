import SwiftUI

struct SensoryBadge: View {
    let emoji: String
    let text: String
    
    var body: some View {
        HStack(spacing: 8) {
            Text(emoji)
                .font(.system(size: 20))
            
            Text(text)
                .font(.system(size: 12, weight: .regular))
                .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color(red: 0.956, green: 0.961, blue: 0.965))
        .cornerRadius(6)
    }
}

#Preview {
    VStack(spacing: 12) {
        SensoryBadge(emoji: "🔇", text: "Very Quiet")
        SensoryBadge(emoji: "💡", text: "Warm Lighting")
    }
    .padding(16)
}
