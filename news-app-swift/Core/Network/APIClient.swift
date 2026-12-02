//
//  APIClient.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import Foundation

protocol APIClientProtocol {
    func request<T: Decodable>(_ endpoint: NewsEndpoint) async throws -> T
}

final class APIClient: APIClientProtocol {
    static let shared = APIClient()

    private let session: URLSession
    private let apiKey: String
    private let decoder = JSONDecoder()

    init(session: URLSession = .shared, apiKey: String = AppConfig.newsAPIKey) {
        self.session = session
        self.apiKey = apiKey
    }

    func request<T: Decodable>(_ endpoint: NewsEndpoint) async throws -> T {
        guard let url = endpoint.url else { throw NetworkError.invalidURL }

        var request = URLRequest(url: url)
        request.setValue(apiKey, forHTTPHeaderField: "X-Api-Key")

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: request)
        } catch let error as URLError {
            switch error.code {
            case .cancelled:
                throw CancellationError()          // dibatalkan, bukan error
            case .notConnectedToInternet, .networkConnectionLost, .timedOut:
                throw NetworkError.noInternet
            default:
                throw NetworkError.server(error.localizedDescription)
            }
        }

        guard let http = response as? HTTPURLResponse else {
            throw NetworkError.server("Respons tidak valid.")
        }

        guard (200..<300).contains(http.statusCode) else {
            let apiError = try? decoder.decode(APIErrorResponse.self, from: data)
            throw NetworkError(statusCode: http.statusCode,
                               apiCode: apiError?.code,
                               message: apiError?.message)
        }

        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw NetworkError.decoding
        }
    }
}
