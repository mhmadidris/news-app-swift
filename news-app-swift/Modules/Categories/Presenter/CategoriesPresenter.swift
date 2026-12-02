//
//  CategoriesPresenter.swift
//  news-app-swift
//
//  Created by Idris on 01/12/26.
//

import SwiftUI
import Observation

@Observable
final class CategoriesPresenter {
    private(set) var categories: [NewsCategory] = []

    private let interactor: CategoriesInteractorProtocol
    private let router: CategoriesRouter

    init(interactor: CategoriesInteractorProtocol, router: CategoriesRouter) {
        self.interactor = interactor
        self.router = router
    }

    func onAppear() {
        categories = interactor.fetchCategories()
    }

    func destination(for category: NewsCategory) -> some View {
        router.makeSourcesView(for: category)
    }
}