import SwiftUI

struct CardView<Content: View>: View {
    let content: () -> Content
    
    var body: some View {
        content()
            .background(Color.white)
            .border(Color(red: 0.82, green: 0.84, blue: 0.86), width: 1)
            .cornerRadius(10)
    }
}

#Preview {
    CardView {
        Text("Card Content")
            .padding(16)
    }
}
