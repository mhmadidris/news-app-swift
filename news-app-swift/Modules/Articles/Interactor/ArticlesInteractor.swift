//
//  Source.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

struct ArticlesPage {
    let articles: [Article]
    let totalResults: Int
}

protocol ArticlesInteractorProtocol {
    func fetchArticles(sourceId: String, query: String?, page: Int, pageSize: Int) async throws -> ArticlesPage
}

final class ArticlesInteractor: ArticlesInteractorProtocol {
    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol = APIClient.shared) {
        self.apiClient = apiClient
    }

    func fetchArticles(sourceId: String, query: String?, page: Int, pageSize: Int) async throws -> ArticlesPage {
        let response: ArticlesResponse = try await apiClient.request(
            .articles(sourceId: sourceId, query: query, page: page, pageSize: pageSize)
        )
        return ArticlesPage(articles: response.articles.filter(\.isValid),
                            totalResults: response.totalResults)
    }
}