//
//  CategoriesView.swift
//  news-app-swift
//
//  Created by Idris on 01/12/26.
//

import SwiftUI

struct CategoriesView: View {

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                Text("Discover")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Explore news by category")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                LazyVGrid(
                    columns: columns,
                    spacing: 12
                ) {
                    CategoryCard(
                        title: "Business",
                        icon: "briefcase",
                        color: .blue
                    )

                    CategoryCard(
                        title: "Technology",
                        icon: "cpu",
                        color: .purple
                    )
                }
            }
            .padding()
        }
    }
}

#Preview {
    CategoriesView()
}
