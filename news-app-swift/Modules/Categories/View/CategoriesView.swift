//
//  CategoriesView.swift
//  news-app-swift
//
//  Created by Idris on 01/12/26.
//

import SwiftUI

struct CategoriesView: View {
    @State var presenter: CategoriesPresenter

    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Discover")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Explore news by category")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(presenter.categories) { category in
                        NavigationLink(value: category) {
                            CategoryCard(title: category.title,
                                         icon: category.icon,
                                         color: category.color)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(16)
        }
        .navigationDestination(for: NewsCategory.self) { category in
            presenter.destination(for: category)
        }
        .onAppear { presenter.onAppear() }
    }
}

#Preview {
    NavigationStack {
        CategoriesRouter.createModule()
    }
}