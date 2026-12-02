//
//  NewsCategory.swift
//  news-app-swift
//
//  Created by Idris on 01/12/26.
//

import SwiftUI

struct ArticleDetailView: View {
    @State var presenter: ArticleDetailPresenter

    var body: some View {
        Group {
            if let url = presenter.url {
                ZStack {
                    ArticleWebView(url: url,
                                   isLoading: $presenter.isLoading,
                                   errorMessage: $presenter.errorMessage)
                        .id(presenter.reloadToken)

                    if let error = presenter.errorMessage {
                        ErrorStateView(message: error) { presenter.retry() }
                            .background(Color(.systemBackground))
                    } else if presenter.isLoading {
                        ProgressView()
                    }
                }
                .toolbar { ShareLink(item: url) }
            } else {
                ContentUnavailableView("URL Tidak Valid", systemImage: "link")
            }
        }
        .navigationTitle(presenter.article.source.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}