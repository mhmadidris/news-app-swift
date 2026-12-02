//
//  Source.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

struct SourcesResponse: Decodable {
    let sources: [Source]
}

struct Source: Decodable, Identifiable, Hashable {
    let id: String
    let name: String
    let description: String?
    let url: String?
    let category: String?
    let language: String?
    let country: String?
}