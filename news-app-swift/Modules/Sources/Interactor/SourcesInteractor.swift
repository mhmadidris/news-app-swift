//
//  Source.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

protocol SourcesInteractorProtocol {
    func fetchSources(category: NewsCategory) async throws -> [Source]
}

final class SourcesInteractor: SourcesInteractorProtocol {
    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol = APIClient.shared) {
        self.apiClient = apiClient
    }

    func fetchSources(category: NewsCategory) async throws -> [Source] {
        let response: SourcesResponse = try await apiClient.request(.sources(category: category.rawValue))
        return response.sources
    }
}