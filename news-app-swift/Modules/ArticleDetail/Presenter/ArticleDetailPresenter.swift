//
//  NewsCategory.swift
//  news-app-swift
//
//  Created by Idris on 01/12/26.
//

import Foundation
import Observation

@Observable
final class ArticleDetailPresenter {
    let article: Article
    var isLoading = true
    var errorMessage: String?
    private(set) var reloadToken = UUID()

    init(article: Article) { self.article = article }

    var url: URL? { URL(string: article.url) }

    func retry() {
        errorMessage = nil
        isLoading = true
        reloadToken = UUID()   // memaksa WebView dibuat ulang
    }
}