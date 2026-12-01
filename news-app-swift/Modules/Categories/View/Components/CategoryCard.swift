//
//  CategoryCard.swift
//  news-app-swift
//
//  Created by Idris on 01/12/26.
//

import SwiftUI

struct CategoryCard: View {
    let title: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundStyle(color)

            Text(title)
                .font(.headline)
                .foregroundStyle(.primary)
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        .padding(20)
        .background(color.opacity(0.1))
        .clipShape(
            RoundedRectangle(cornerRadius: 16)
        )
    }
}

#Preview {
    CategoryCard(
        title: "Technology",
        icon: "cpu",
        color: .purple
    )
    .padding()
}
