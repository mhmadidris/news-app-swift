//
//  NewsCategory.swift
//  news-app-swift
//
//  Created by Idris on 01/12/26.
//

import SwiftUI

struct ArticleDetailRouter {
    static func createModule(article: Article) -> some View {
        ArticleDetailView(presenter: ArticleDetailPresenter(article: article))
    }
}