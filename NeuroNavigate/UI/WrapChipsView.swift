//
//  WrapChipsView.swift
//  NeuroNavigate
//
//  Created by Murugesan Viswanathan on 12/15/25.
//

import SwiftUI

struct WrapChipsView: View {
    let items: [String]
    let onRemove: (String) -> Void

    var body: some View {
        // Simple vertical list of removable "chips"
        // (Keeps it dead-simple; you can beautify later)
        VStack(alignment: .leading, spacing: 8) {
            ForEach(items, id: \.self) { item in
                HStack {
                    Text(item)
                    Spacer()
                    Button {
                        onRemove(item)
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.vertical, 6)
                .padding(.horizontal, 10)
                .background(.thinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
    }
}
