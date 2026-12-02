//
//  NewsEndpoint.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import Foundation

enum NewsEndpoint {
    case sources(category: String)
    case articles(sourceId: String, query: String?, page: Int, pageSize: Int)

    private var path: String {
        switch self {
        case .sources:  "/v2/top-headlines/sources"
        case .articles: "/v2/everything"
        }
    }

    private var queryItems: [URLQueryItem] {
        switch self {
        case .sources(let category):
            return [URLQueryItem(name: "category", value: category)]
        case let .articles(sourceId, query, page, pageSize):
            var items = [
                URLQueryItem(name: "sources", value: sourceId),
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "pageSize", value: "\(pageSize)"),
                URLQueryItem(name: "sortBy", value: "publishedAt")
            ]
            if let query, !query.isEmpty {
                items.append(URLQueryItem(name: "q", value: query))
            }
            return items
        }
    }

    var url: URL? {
        var components = URLComponents(string: "https://newsapi.org")
        components?.path = path
        components?.queryItems = queryItems
        return components?.url
    }
}
