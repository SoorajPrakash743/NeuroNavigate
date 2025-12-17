import SwiftUI

struct EmptyStateView: View {
    let icon: String
    let title: String
    let description: String
    let buttonText: String
    let action: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                Circle()
                    .fill(Color(red: 0.956, green: 0.961, blue: 0.965))
                    .frame(width: 96, height: 96)
                
                Image(systemName: icon)
                    .font(.system(size: 48))
                    .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
            }
            
            VStack(spacing: 12) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color(red: 0.118, green: 0.161, blue: 0.224))
                
                Text(description)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                    .multilineTextAlignment(.center)
            }
            
            Button(action: action) {
                Text(buttonText)
                    .font(.system(size: 12, weight: .regular))
                    .frame(maxWidth: .infinity)
                    .frame(height: 24)
                    .background(Color(red: 0.902, green: 0, blue: 0.043))
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            
            Spacer()
        }
        .padding(24)
    }
}

#Preview {
    EmptyStateView(
        icon: "plus.circle",
        title: "No Items Yet",
        description: "Start by adding your first item",
        buttonText: "Add Item",
        action: {}
    )
}
