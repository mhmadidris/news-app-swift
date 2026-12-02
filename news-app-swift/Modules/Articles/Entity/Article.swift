//
//  Source.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import Foundation

struct ArticlesResponse: Decodable {
    let totalResults: Int
    let articles: [Article]
}

struct Article: Decodable, Identifiable, Hashable {
    let source: ArticleSource
    let author: String?
    let title: String?
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: String?

    var id: String { url }

    var publishedDate: Date? {
        guard let publishedAt else { return nil }
        return try? Date(publishedAt, strategy: .iso8601)
    }

    /// NewsAPI kadang mengirim artikel yang sudah dihapus dengan judul "[Removed]"
    var isValid: Bool {
        guard let title, !title.isEmpty else { return false }
        return title != "[Removed]"
    }
}

struct ArticleSource: Decodable, Hashable {
    let id: String?
    let name: String
}