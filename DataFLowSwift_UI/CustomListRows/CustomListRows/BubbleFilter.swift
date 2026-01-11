//
//  BubbleFilter.swift
//  CustomListRows
//
//  Created by Atul on 09/01/26.
//

import SwiftUI

struct BubbleFilter: View {
    let genreText: String
    let isSelected: Bool

    var body: some View {
        Text(genreText)
            .font(.subheadline)
            .foregroundColor(isSelected ? .white : .blue)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(isSelected ? Color.blue : Color.blue.opacity(0.15))
            )
    }
}


#Preview {
    BubbleFilter(genreText: "Mystery", isSelected: true)
}
