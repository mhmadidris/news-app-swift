//
//  Source.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import SwiftUI

struct ArticlesView: View {
    @State var presenter: ArticlesPresenter

    var body: some View {
        content
            .navigationTitle(presenter.source.name)
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $presenter.searchText, prompt: "Cari artikel")
            .onChange(of: presenter.searchText) { presenter.didChangeSearchText() }
            .task { await presenter.onAppear() }
            .navigationDestination(for: Article.self) { presenter.destination(for: $0) }
    }

    @ViewBuilder
    private var content: some View {
        switch presenter.state {
        case .idle, .loading:
            ProgressView("Memuat artikel...")
        case .empty:
            if presenter.searchText.isEmpty {
                ContentUnavailableView("Belum Ada Artikel", systemImage: "newspaper")
            } else {
                ContentUnavailableView.search(text: presenter.searchText)
            }
        case .error(let message):
            ErrorStateView(message: message) {
                Task { await presenter.reload() }
            }
        case .loaded:
            List {
                ForEach(presenter.articles) { article in
                    NavigationLink(value: article) {
                        ArticleRow(article: article)
                    }
                    .onAppear {
                        Task { await presenter.loadMoreIfNeeded(current: article) }
                    }
                }
                footer
            }
            .listStyle(.plain)
            .refreshable { await presenter.reload() }
        }
    }

    @ViewBuilder
    private var footer: some View {
        if presenter.isLoadingMore {
            ProgressView().frame(maxWidth: .infinity)
        } else if let error = presenter.loadMoreError {
            VStack(spacing: 8) {
                Text(error).font(.footnote).foregroundStyle(.secondary)
                Button("Muat Ulang") { Task { await presenter.loadMore() } }
            }
            .frame(maxWidth: .infinity)
        }
    }
}