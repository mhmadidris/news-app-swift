//
//  Source.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import SwiftUI

struct SourcesRouter {
    static func createModule(category: NewsCategory) -> some View {
        let presenter = SourcesPresenter(category: category,
                                         interactor: SourcesInteractor(),
                                         router: SourcesRouter())
        return SourcesView(presenter: presenter)
    }

    @ViewBuilder
    func makeArticlesView(for source: Source) -> some View {
        Text("Articles: \(source.name)")   // sementara; diganti di Langkah 4
    }
}