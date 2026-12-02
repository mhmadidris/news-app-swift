//
//  CategoriesRouter.swift
//  news-app-swift
//
//  Created by Idris on 01/12/26.
//

import SwiftUI

struct CategoriesRouter {
    static func createModule() -> some View {
        let presenter = CategoriesPresenter(interactor: CategoriesInteractor(),
                                            router: CategoriesRouter())
        return CategoriesView(presenter: presenter)
    }

    @ViewBuilder
    func makeSourcesView(for category: NewsCategory) -> some View {
        Text("Sources: \(category.title)")   // sementara; diganti di Langkah 3
    }
}