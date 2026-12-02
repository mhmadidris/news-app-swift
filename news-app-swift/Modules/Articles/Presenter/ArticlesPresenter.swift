//
//  Source.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import SwiftUI
import Observation

@Observable
final class ArticlesPresenter {
    let source: Source
    private(set) var state: ViewState = .idle
    private(set) var articles: [Article] = []
    private(set) var isLoadingMore = false
    private(set) var loadMoreError: String?
    var searchText = ""

    private let pageSize = 20
    private let maxResults = 100          // batas akun Developer NewsAPI
    private var page = 1
    private var canLoadMore = true
    private var searchTask: Task<Void, Never>?

    private let interactor: ArticlesInteractorProtocol
    private let router: ArticlesRouter

    private var currentQuery: String {
        searchText.trimmingCharacters(in: .whitespaces)
    }

    init(source: Source, interactor: ArticlesInteractorProtocol, router: ArticlesRouter) {
        self.source = source
        self.interactor = interactor
        self.router = router
    }

    func onAppear() async {
        guard state == .idle else { return }
        await reload()
    }

    func reload() async {
        let query = currentQuery
        page = 1
        canLoadMore = true
        loadMoreError = nil
        state = .loading
        do {
            let result = try await fetch(page: 1, query: query)
            guard query == currentQuery else { return }   // hasil basi, user sudah ketik query lain
            articles = result.articles
            updateCanLoadMore(lastPageCount: result.articles.count, total: result.totalResults)
            state = articles.isEmpty ? .empty : .loaded
        } catch is CancellationError {
            // request dibatalkan oleh search baru
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    func didChangeSearchText() {
        searchTask?.cancel()
        searchTask = Task {
            try? await Task.sleep(for: .milliseconds(500))   // debounce
            guard !Task.isCancelled else { return }
            await reload()
        }
    }

    func loadMoreIfNeeded(current article: Article) async {
        guard article == articles.last else { return }
        await loadMore()
    }

    func loadMore() async {
        guard canLoadMore, !isLoadingMore, state == .loaded else { return }
        let query = currentQuery
        isLoadingMore = true
        loadMoreError = nil
        defer { isLoadingMore = false }

        do {
            let result = try await fetch(page: page + 1, query: query)
            guard query == currentQuery, state == .loaded else { return }
            page += 1
            let existingIDs = Set(articles.map(\.id))
            articles += result.articles.filter { !existingIDs.contains($0.id) }  // hindari ID dobel
            updateCanLoadMore(lastPageCount: result.articles.count, total: result.totalResults)
        } catch NetworkError.maximumResultsReached {
            canLoadMore = false
        } catch is CancellationError {
        } catch {
            loadMoreError = error.localizedDescription
        }
    }

    func destination(for article: Article) -> some View {
        router.makeDetailView(for: article)
    }

    private func fetch(page: Int, query: String) async throws -> ArticlesPage {
        try await interactor.fetchArticles(sourceId: source.id,
                                           query: query.isEmpty ? nil : query,
                                           page: page,
                                           pageSize: pageSize)
    }

    private func updateCanLoadMore(lastPageCount: Int, total: Int) {
        canLoadMore = lastPageCount > 0 && page * pageSize < min(total, maxResults)
    }
}