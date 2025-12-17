import SwiftUI

struct NavigationBar: View {
    let activeTab: String
    let onTabChange: (String) -> Void
    
    let tabs = [
        ("house.fill", "Home"),
        ("bookmark.fill", "Saved"),
        ("calendar", "Itineraries"),
        ("gear", "Settings")
    ]
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(tabs, id: \.1) { icon, label in
                Button(action: { onTabChange(label) }) {
                    VStack(spacing: 4) {
                        Image(systemName: icon)
                            .font(.system(size: 20))
                        Text(label)
                            .font(.system(size: 10, weight: .medium))
                    }
                    .foregroundColor(activeTab == label ? Color(red: 0.902, green: 0, blue: 0.043) : Color(red: 0.6, green: 0.6, blue: 0.6))
                }
                .frame(maxWidth: .infinity)
            }
        }
        .frame(height: 56)
        .background(Color.white)
        .border(Color(red: 0.82, green: 0.84, blue: 0.86), width: 1)
    }
}

#Preview {
    NavigationBar(activeTab: "Home") { _ in }
}
