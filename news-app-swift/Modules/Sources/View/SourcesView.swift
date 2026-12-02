//
//  Source.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import SwiftUI

struct SourcesView: View {
    @State var presenter: SourcesPresenter

    var body: some View {
        content
            .navigationTitle(presenter.category.title)
            .searchable(text: $presenter.searchText, prompt: "Cari sumber berita")
            .onChange(of: presenter.searchText) { presenter.didChangeSearchText() }
            .task { await presenter.onAppear() }
            .navigationDestination(for: Source.self) { presenter.destination(for: $0) }
    }

    @ViewBuilder
    private var content: some View {
        switch presenter.state {
        case .idle, .loading:
            ProgressView("Memuat sumber berita...")
        case .empty:
            if presenter.searchText.isEmpty {
                ContentUnavailableView("Belum Ada Sumber", systemImage: "tray",
                                       description: Text("Tidak ada sumber untuk kategori ini."))
            } else {
                ContentUnavailableView.search(text: presenter.searchText)
            }
        case .error(let message):
            ErrorStateView(message: message) {
                Task { await presenter.load() }
            }
        case .loaded:
            List {
                ForEach(presenter.visibleSources) { source in
                    NavigationLink(value: source) {
                        SourceRow(source: source)
                    }
                    .onAppear { presenter.loadMoreIfNeeded(current: source) }
                }
                if presenter.hasMore {
                    ProgressView().frame(maxWidth: .infinity)
                }
            }
            .listStyle(.plain)
            .refreshable { await presenter.load() }
        }
    }
}