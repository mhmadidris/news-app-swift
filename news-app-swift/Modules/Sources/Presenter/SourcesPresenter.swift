//
//  Source.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import SwiftUI
import Observation

@Observable
final class SourcesPresenter {
    let category: NewsCategory
    private(set) var state: ViewState = .idle
    private(set) var visibleSources: [Source] = []
    var searchText = ""

    private var allSources: [Source] = []
    private var filteredSources: [Source] = []
    private var hasLoaded = false
    private let pageSize = 15
    private var currentPage = 1

    private let interactor: SourcesInteractorProtocol
    private let router: SourcesRouter

    var hasMore: Bool { visibleSources.count < filteredSources.count }

    init(category: NewsCategory, interactor: SourcesInteractorProtocol, router: SourcesRouter) {
        self.category = category
        self.interactor = interactor
        self.router = router
    }

    func onAppear() async {
        guard state == .idle else { return }   // jangan reload saat kembali dari layar Articles
        await load()
    }

    func load() async {
        state = .loading
        do {
            allSources = try await interactor.fetchSources(category: category)
            hasLoaded = true
            applyFilter()
        } catch is CancellationError {
            // diabaikan
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    func didChangeSearchText() {
        guard hasLoaded else { return }
        applyFilter()
    }

    func loadMoreIfNeeded(current source: Source) {
        guard source == visibleSources.last, hasMore else { return }
        currentPage += 1
        visibleSources = Array(filteredSources.prefix(currentPage * pageSize))
    }

    func destination(for source: Source) -> some View {
        router.makeArticlesView(for: source)
    }

    private func applyFilter() {
        let query = searchText.trimmingCharacters(in: .whitespaces)
        filteredSources = query.isEmpty
            ? allSources
            : allSources.filter {
                $0.name.localizedCaseInsensitiveContains(query) ||
                ($0.description ?? "").localizedCaseInsensitiveContains(query)
            }
        currentPage = 1
        visibleSources = Array(filteredSources.prefix(pageSize))
        state = filteredSources.isEmpty ? .empty : .loaded
    }
}