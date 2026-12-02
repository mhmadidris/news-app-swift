//
//  Source.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import SwiftUI

struct ArticlesRouter {
    static func createModule(source: Source) -> some View {
        let presenter = ArticlesPresenter(source: source,
                                          interactor: ArticlesInteractor(),
                                          router: ArticlesRouter())
        return ArticlesView(presenter: presenter)
    }

    @ViewBuilder
    func makeDetailView(for article: Article) -> some View {
        Text(article.title ?? "")   // sementara; diganti di Langkah 5
    }
}