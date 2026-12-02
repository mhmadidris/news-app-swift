//
//  CategoriesInteractorProtocol.swift
//  news-app-swift
//
//  Created by Idris on 01/12/26.
//

protocol CategoriesInteractorProtocol {
    func fetchCategories() -> [NewsCategory]
}

final class CategoriesInteractor: CategoriesInteractorProtocol {
    func fetchCategories() -> [NewsCategory] {
        NewsCategory.allCases
    }
}